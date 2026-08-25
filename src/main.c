#include "stdint.h"
#include "stddef.h"
#include "stdbool.h"

#include "programs.h"
#include "stdout.h"
#include "slop.h"
#include "stdmem.h"
#include "signals.h"

size_t string_size(char* string){
    size_t i = 0;
    while(string[i] != '\0' && i < 256){
        i++;
    }
    return i;
}

void print(char* buffer){
    size_t size = string_size(buffer);
    write(STD_OUT_FD, buffer, size);
}

void print_bytes(size_t n){
    size_t kib = n / 0x400;
    size_t mib = n / 0x100000;
    size_t gib = n / 0x40000000;

    char num[20];

    if(gib){
        int_to_buffer(gib, num, 20);
        print(num);
        print(" GiB(s)\n");
    }else if(mib){
        int_to_buffer(mib, num, 20);
        print(num);
        print(" MiB(s)\n");
    }else if(kib){
        int_to_buffer(kib, num, 20);
        print(num);
        print(" KiB(s)\n");
    }else{
        int_to_buffer(n, num, 20);
        print(num);
        print(" Byte(s)\n");
    }
}

void help(){
    print("Basic Commands:\n");
    print("\techo - Prints the given string to the terminal\n");
    print("\t\tUsage example: echo \042Hello, World!\042\n");
    print("\texec - Runs the given directory as a child process and returns the exit code\n");
    print("\t\tUsage Example: exec bin/hello_world.elf\n");
    print("\tmem - Dumps the current system memory info including usage and how much memory the shell is using\n");
}

bool echo_relay = true;
bool return_relay = true;

volatile bool waiting = false; // new

int exit_code = 0;

void ChildExit(uint64_t code, uint64_t arg1, uint64_t arg2, uint64_t arg3){
    if(code == 0x00){
        waiting = false;
        exit_code = arg1;
    }

    sigret();
} // new

int main(int argc, char* argv[]){
    char* cli_init = "SHELL > ";

    for(int i = 0; i < argc; i++){
        print(argv[i]);
        print("\n");
    }

    int boot_msg_fd = open("etc/boot_msg.txt");
    char boot_msg[64];
    read(boot_msg_fd, boot_msg, 64);
    close(boot_msg_fd);

    write(STD_OUT_FD, boot_msg, 64);
    write(STD_OUT_FD, "\n", 1);

    sigreg(SIGCHD, (void*)ChildExit); // new

    bool exit_warning = false;

    while(1){
        write(STD_OUT_FD, cli_init, 8);
        
        char request_path[256];
        memset(request_path, 0, 256);
        read(STD_IN_FD, request_path, 256);

        struct BlockDesignator initating_index = GetBlock(request_path, 256, 0);
        write(STD_OUT_FD, "\n", 1);
        if(echo_relay){
            print("> ");
            print(request_path);
            print("\n");
        }

        if(CompareStrings("exec", 4, &request_path[initating_index.start], initating_index.size)){  
            // execute stuff
            struct BlockDesignator dir = GetBlock(request_path, 256, 1);
            if(dir.start != -1){
                volatile pid_t child = fork();
                
                if(child == 0){
                    char dir_str[256];
                    memcpy(dir_str, &request_path[dir.start], dir.size);
                    int dir_fd = open(dir_str);
                    
                    if(dir_fd == -1){
                        print("No such directory as \042");
                        print(dir_str);
                        print("\042\n");
                        return -1;
                    }
                    execve(dir_fd, &argv);
                    print("Execve Failed\n");
                    return -1;
                }
                exit_code = wait(child, CHILD_WAIT_EXIT);
                if(return_relay){
                    char exit[20];
                    int_to_buffer(exit_code, exit, 20);
                    print("Program exited with code ");
                    print(exit);
                    print("\n");
                }
            }else{
                write(STD_OUT_FD, "SYNTAX ERROR: Saw \042exec\042 but was given no directory.\n", 53);
            }
        }else if(CompareStrings("echo", 4, &request_path[initating_index.start], initating_index.size)){
            struct BlockDesignator string = GetBlock(request_path, 256, 1);
            if(string.string == true && string.start != -1){
                write(STD_OUT_FD, &request_path[string.start], string.size);
                write(STD_OUT_FD, "\n", 1);
            }else{
                print("ARGUMENT ERROR: Expected a string after \042echo\042");
            }
        }else if(CompareStrings("help", 4, &request_path[initating_index.start], initating_index.size)){
            help();
        }else if(CompareStrings("set", 3, &request_path[initating_index.start], initating_index.size)){
            struct BlockDesignator target = GetBlock(request_path, 256, 1);
            struct BlockDesignator value = GetBlock(request_path, 256, 2);
            bool value_bool = false;
            if(target.start != -1 && value.start != -1){
                if(CompareStrings("true", 4, &request_path[value.start], value.size) || CompareStrings("1", 1, &request_path[value.start], value.size)){ value_bool = true; }
                else if(CompareStrings("false", 5, &request_path[value.start], value.size) || CompareStrings("0", 1, &request_path[value.start], value.size)){ value_bool = false; }
                else { print("Unrecognized value \042"); write(STD_OUT_FD, &request_path[value.start], value.size); print("\042 expected false (0) or true (1)\n"); };

                if(CompareStrings("echo", 4, &request_path[target.start], target.size)){ echo_relay = value_bool; }
                else if(CompareStrings("codes", 5, &request_path[target.start], target.size)){ return_relay = value_bool; }
            }else{
                if(target.start == -1){ print("ARGUMENT ERROR: Command \042set\042 was given no target.\n"); }
                else if(value.start == -1){ print("ARGUMENT ERROR: Command \042set\042 was given no value. Usage: \042set <target> <value>\042\n"); }
            }
        }else if(CompareStrings("mem", 3, &request_path[initating_index.start], initating_index.size)){
            struct sysinfo info;
            get_sysinfo(&info);
            print("Total Memory: ");
            print_bytes(info.sys_mem_total);
            print("Available Memory: "); 
            print_bytes(info.sys_mem_avl);
            print("Used Memory: ");
            print_bytes(info.sys_mem_used);
            print("Shell Mem Size: ");
            print_bytes(info.your_mem_size);
        }else if(CompareStrings("exit", 4, &request_path[initating_index.start], initating_index.size)){
            if(exit_warning){
                print("Your shell has been killed, you no longer have access to the OS. Reboot.\n");
                return 0;
            }else{
                exit_warning = true;
                print("Warning! If you exit the shell, the OS will be disabled, and you will have no input. Type \042exit\042 again to confirm.\n");
            }
        }else if(CompareStrings("cls", 3, &request_path[initating_index.start], initating_index.size)){
            print("\f");
        }else if(CompareStrings("ls", 2, &request_path[initating_index.start], initating_index.size)){
            struct dent dents[64];
            struct BlockDesignator dir = GetBlock(request_path, 256, 1);
            char dir_str[dir.size];
            memcpy(dir_str, &request_path[dir.start], dir.size);

            fd_t ls_target = open(dir_str);
            if(ls_target != -1){
                getdents(dents, 64, ls_target);
                print(dents[0].Name);
            }else{
                print("Failed to open directory ");
                print(dir_str);
                print("\n");
            }
        }else{
            write(STD_OUT_FD, "ERROR: Couldn't find command \042", 30);
            write(STD_OUT_FD, &request_path[initating_index.start], initating_index.size);
            write(STD_OUT_FD, "\042. Run \042help\042 to see a list of available commands.\n", 51);
        }
    }
    
    return 0;
}