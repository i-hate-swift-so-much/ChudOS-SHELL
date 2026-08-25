#include "slop.h"
#include "stdout.h"

bool CompareStrings(char* string0, size_t size0, char* string1, size_t size1){
    if(size0 != size1){
        return false;
    }
    for(int i = 0; i < size0; i++){
        if(string0[i] != string1[i]){
            return false;
        }
    }
    return true;
}

struct BlockDesignator GetBlock(char* string, size_t str_len, int index){
    struct BlockDesignator ret;
    if(index == 0){
        ret.start = 0;
        for(int i = 1; i < str_len; i++){
            if(string[i] == ' ' || string[i] == '\0' || string[i] == str_len){
                ret.size = i;
                return ret;
            }
        }
    }
    int pos = 0;
    bool is_string = false;
    for(int i = 0; i < str_len; i++){
        if(string[i] == 34){
            is_string = !is_string;
        }
        if(string[i] == ' ' && !is_string){
            pos++;
            if(pos == index){
                i++;
                if(string[i] == 34){
                    is_string = true;
                    ret.string = true;
                    i++;
                }
                ret.start = i;
                for(int a = i; a < str_len; a++){
                    if(is_string && string[a] == 34){
                        ret.size = a - i;
                        return ret;
                    }
                    if((string[a] == ' ' || string[a] == '\0') && !is_string){
                        ret.size = a - i;
                        return ret;
                    }
                }
                write(STD_OUT_FD, "SYNTAX ERROR: Was given a string that never closed.\n", 52);
            }
        }
    }
    ret.string = false;
    ret.start = -1;
    ret.size = 0;
    return ret;
}