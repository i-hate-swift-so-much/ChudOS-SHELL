	.file	"main.c"
	.text
	.globl	string_size
	.type	string_size, @function
string_size:
.LFB0:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -24(%rbp)
	movq	$0, -8(%rbp)
	jmp	.L2
.L4:
	addq	$1, -8(%rbp)
.L2:
	movq	-24(%rbp), %rdx
	movq	-8(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %eax
	testb	%al, %al
	je	.L3
	cmpq	$255, -8(%rbp)
	jbe	.L4
.L3:
	movq	-8(%rbp), %rax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	string_size, .-string_size
	.globl	print
	.type	print, @function
print:
.LFB1:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	movq	%rdi, -24(%rbp)
	movq	-24(%rbp), %rax
	movq	%rax, %rdi
	call	string_size
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rdx
	movq	-24(%rbp), %rax
	movq	%rax, %rsi
	movl	$1, %edi
	call	write
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	print, .-print
	.section	.rodata
.LC0:
	.string	" GiB(s)\n"
.LC1:
	.string	" MiB(s)\n"
.LC2:
	.string	" KiB(s)\n"
.LC3:
	.string	" Byte(s)\n"
	.text
	.globl	print_bytes
	.type	print_bytes, @function
print_bytes:
.LFB2:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$64, %rsp
	movq	%rdi, -56(%rbp)
	movq	-56(%rbp), %rax
	shrq	$10, %rax
	movq	%rax, -8(%rbp)
	movq	-56(%rbp), %rax
	shrq	$20, %rax
	movq	%rax, -16(%rbp)
	movq	-56(%rbp), %rax
	shrq	$30, %rax
	movq	%rax, -24(%rbp)
	cmpq	$0, -24(%rbp)
	je	.L8
	movq	-24(%rbp), %rax
	movl	%eax, %ecx
	leaq	-48(%rbp), %rax
	movl	$20, %edx
	movq	%rax, %rsi
	movl	%ecx, %edi
	call	int_to_buffer
	leaq	-48(%rbp), %rax
	movq	%rax, %rdi
	call	print
	movl	$.LC0, %edi
	call	print
	jmp	.L12
.L8:
	cmpq	$0, -16(%rbp)
	je	.L10
	movq	-16(%rbp), %rax
	movl	%eax, %ecx
	leaq	-48(%rbp), %rax
	movl	$20, %edx
	movq	%rax, %rsi
	movl	%ecx, %edi
	call	int_to_buffer
	leaq	-48(%rbp), %rax
	movq	%rax, %rdi
	call	print
	movl	$.LC1, %edi
	call	print
	jmp	.L12
.L10:
	cmpq	$0, -8(%rbp)
	je	.L11
	movq	-8(%rbp), %rax
	movl	%eax, %ecx
	leaq	-48(%rbp), %rax
	movl	$20, %edx
	movq	%rax, %rsi
	movl	%ecx, %edi
	call	int_to_buffer
	leaq	-48(%rbp), %rax
	movq	%rax, %rdi
	call	print
	movl	$.LC2, %edi
	call	print
	jmp	.L12
.L11:
	movq	-56(%rbp), %rax
	movl	%eax, %ecx
	leaq	-48(%rbp), %rax
	movl	$20, %edx
	movq	%rax, %rsi
	movl	%ecx, %edi
	call	int_to_buffer
	leaq	-48(%rbp), %rax
	movq	%rax, %rdi
	call	print
	movl	$.LC3, %edi
	call	print
.L12:
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	print_bytes, .-print_bytes
	.section	.rodata
.LC4:
	.string	"Basic Commands:\n"
	.align 8
.LC5:
	.string	"\techo - Prints the given string to the terminal\n"
	.align 8
.LC6:
	.string	"\t\tUsage example: echo \"Hello, World!\"\n"
	.align 8
.LC7:
	.string	"\texec - Runs the given directory as a child process and returns the exit code\n"
	.align 8
.LC8:
	.string	"\t\tUsage Example: exec bin/hello_world.elf\n"
	.align 8
.LC9:
	.string	"\tmem - Dumps the current system memory info including usage and how much memory the shell is using\n"
	.text
	.globl	help
	.type	help, @function
help:
.LFB3:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	$.LC4, %edi
	call	print
	movl	$.LC5, %edi
	call	print
	movl	$.LC6, %edi
	call	print
	movl	$.LC7, %edi
	call	print
	movl	$.LC8, %edi
	call	print
	movl	$.LC9, %edi
	call	print
	nop
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	help, .-help
	.globl	echo_relay
	.data
	.type	echo_relay, @object
	.size	echo_relay, 1
echo_relay:
	.byte	1
	.globl	return_relay
	.type	return_relay, @object
	.size	return_relay, 1
return_relay:
	.byte	1
	.globl	waiting
	.section	.bss
	.type	waiting, @object
	.size	waiting, 1
waiting:
	.zero	1
	.globl	exit_code
	.align 4
	.type	exit_code, @object
	.size	exit_code, 4
exit_code:
	.zero	4
	.text
	.globl	ChildExit
	.type	ChildExit, @function
ChildExit:
.LFB4:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movq	%rdx, -24(%rbp)
	movq	%rcx, -32(%rbp)
	cmpq	$0, -8(%rbp)
	jne	.L15
	movb	$0, waiting(%rip)
	movq	-16(%rbp), %rax
	movl	%eax, exit_code(%rip)
.L15:
	call	sigret
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	ChildExit, .-ChildExit
	.section	.rodata
.LC10:
	.string	"SHELL > "
.LC11:
	.string	"\n"
.LC12:
	.string	"etc/boot_msg.txt"
.LC13:
	.string	"> "
.LC14:
	.string	"exec"
.LC15:
	.string	"yo im a child bro\n"
.LC16:
	.string	"yo open passed\n"
.LC17:
	.string	"No such directory as \""
.LC18:
	.string	"\"\n"
.LC19:
	.string	"Execve Failed\n"
.LC20:
	.string	"Program exited with code "
	.align 8
.LC21:
	.string	"SYNTAX ERROR: Saw \"exec\" but was given no directory.\n"
.LC22:
	.string	"echo"
	.align 8
.LC23:
	.string	"ARGUMENT ERROR: Expected a string after \"echo\""
.LC24:
	.string	"help"
.LC25:
	.string	"set"
.LC26:
	.string	"true"
.LC27:
	.string	"1"
.LC28:
	.string	"false"
.LC29:
	.string	"0"
.LC30:
	.string	"Unrecognized value \""
	.align 8
.LC31:
	.string	"\" expected false (0) or true (1)\n"
.LC32:
	.string	"codes"
	.align 8
.LC33:
	.string	"ARGUMENT ERROR: Command \"set\" was given no target.\n"
	.align 8
.LC34:
	.string	"ARGUMENT ERROR: Command \"set\" was given no value. Usage: \"set <target> <value>\"\n"
.LC35:
	.string	"mem"
.LC36:
	.string	"Total Memory: "
.LC37:
	.string	"Available Memory: "
.LC38:
	.string	"Used Memory: "
.LC39:
	.string	"Shell Mem Size: "
.LC40:
	.string	"exit"
	.align 8
.LC41:
	.string	"Your shell has been killed, you no longer have access to the OS. Reboot.\n"
	.align 8
.LC42:
	.string	"Warning! If you exit the shell, the OS will be disabled, and you will have no input. Type \"exit\" again to confirm.\n"
.LC43:
	.string	"cls"
.LC44:
	.string	"\f"
.LC45:
	.string	"ls"
.LC46:
	.string	"Failed to open directory "
	.align 8
.LC47:
	.string	"ERROR: Couldn't find command \""
	.align 8
.LC48:
	.string	"\". Run \"help\" to see a list of available commands.\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%rbx
	subq	$9832, %rsp
	.cfi_offset 3, -24
	movl	%edi, -9828(%rbp)
	movq	%rsi, -9840(%rbp)
	movq	$.LC10, -32(%rbp)
	movl	$0, -20(%rbp)
	jmp	.L17
.L18:
	movq	-9840(%rbp), %rax
	movl	-20(%rbp), %edx
	movslq	%edx, %rdx
	salq	$3, %rdx
	addq	%rdx, %rax
	movq	(%rax), %rax
	movq	%rax, %rdi
	call	print
	movl	$.LC11, %edi
	call	print
	addl	$1, -20(%rbp)
.L17:
	movl	-20(%rbp), %eax
	cmpl	-9828(%rbp), %eax
	jl	.L18
	movl	$.LC12, %edi
	call	open
	movl	%eax, -36(%rbp)
	movl	-36(%rbp), %eax
	cltq
	leaq	-128(%rbp), %rcx
	movl	$64, %edx
	movq	%rcx, %rsi
	movq	%rax, %rdi
	call	read
	movl	-36(%rbp), %eax
	movl	%eax, %edi
	call	close
	leaq	-128(%rbp), %rax
	movl	$64, %edx
	movq	%rax, %rsi
	movl	$1, %edi
	call	write
	movl	$1, %edx
	movl	$.LC11, %esi
	movl	$1, %edi
	call	write
	movl	$ChildExit, %esi
	movl	$0, %edi
	call	sigreg
	movb	$0, -21(%rbp)
.L52:
	movq	-32(%rbp), %rax
	movl	$8, %edx
	movq	%rax, %rsi
	movl	$1, %edi
	call	write
	leaq	-9824(%rbp), %rax
	movl	$256, %edx
	movl	$0, %esi
	movq	%rax, %rdi
	call	memset
	leaq	-9824(%rbp), %rax
	movl	$256, %edx
	movq	%rax, %rsi
	movl	$0, %edi
	call	read
	leaq	-160(%rbp), %rax
	leaq	-9824(%rbp), %rsi
	movl	$0, %ecx
	movl	$256, %edx
	movq	%rax, %rdi
	call	GetBlock
	movl	$1, %edx
	movl	$.LC11, %esi
	movl	$1, %edi
	call	write
	movzbl	echo_relay(%rip), %eax
	testb	%al, %al
	je	.L19
	movl	$.LC13, %edi
	call	print
	leaq	-9824(%rbp), %rax
	movq	%rax, %rdi
	call	print
	movl	$.LC11, %edi
	call	print
.L19:
	movq	-152(%rbp), %rax
	movl	-160(%rbp), %edx
	leaq	-9824(%rbp), %rcx
	movslq	%edx, %rdx
	addq	%rcx, %rdx
	movq	%rax, %rcx
	movl	$4, %esi
	movl	$.LC14, %edi
	call	CompareStrings
	testb	%al, %al
	je	.L20
	leaq	-192(%rbp), %rax
	leaq	-9824(%rbp), %rsi
	movl	$1, %ecx
	movl	$256, %edx
	movq	%rax, %rdi
	call	GetBlock
	movl	-192(%rbp), %eax
	cmpl	$-1, %eax
	je	.L21
	call	fork
	movq	%rax, -200(%rbp)
	movq	-200(%rbp), %rax
	testq	%rax, %rax
	jne	.L22
	movl	$.LC15, %edi
	call	print
	movq	-184(%rbp), %rdx
	movl	-192(%rbp), %eax
	leaq	-9824(%rbp), %rcx
	cltq
	addq	%rax, %rcx
	leaq	-9568(%rbp), %rax
	movq	%rcx, %rsi
	movq	%rax, %rdi
	call	memcpy
	leaq	-9568(%rbp), %rax
	movq	%rax, %rdi
	call	open
	movl	%eax, -64(%rbp)
	movl	$.LC16, %edi
	call	print
	cmpl	$-1, -64(%rbp)
	jne	.L23
	movl	$.LC17, %edi
	call	print
	leaq	-9568(%rbp), %rax
	movq	%rax, %rdi
	call	print
	movl	$.LC18, %edi
	call	print
	movl	$-1, %eax
	jmp	.L51
.L23:
	leaq	-9840(%rbp), %rdx
	movl	-64(%rbp), %eax
	movq	%rdx, %rsi
	movl	%eax, %edi
	call	execve
	movl	$.LC19, %edi
	call	print
	movl	$-1, %eax
	jmp	.L51
.L22:
	movq	-200(%rbp), %rax
	movl	$0, %esi
	movq	%rax, %rdi
	call	wait
	movl	%eax, exit_code(%rip)
	movzbl	return_relay(%rip), %eax
	testb	%al, %al
	je	.L52
	movl	exit_code(%rip), %eax
	leaq	-224(%rbp), %rcx
	movl	$20, %edx
	movq	%rcx, %rsi
	movl	%eax, %edi
	call	int_to_buffer
	movl	$.LC20, %edi
	call	print
	leaq	-224(%rbp), %rax
	movq	%rax, %rdi
	call	print
	movl	$.LC11, %edi
	call	print
	jmp	.L52
.L21:
	movl	$53, %edx
	movl	$.LC21, %esi
	movl	$1, %edi
	call	write
	jmp	.L52
.L20:
	movq	-152(%rbp), %rax
	movl	-160(%rbp), %edx
	leaq	-9824(%rbp), %rcx
	movslq	%edx, %rdx
	addq	%rcx, %rdx
	movq	%rax, %rcx
	movl	$4, %esi
	movl	$.LC22, %edi
	call	CompareStrings
	testb	%al, %al
	je	.L28
	leaq	-256(%rbp), %rax
	leaq	-9824(%rbp), %rsi
	movl	$1, %ecx
	movl	$256, %edx
	movq	%rax, %rdi
	call	GetBlock
	movzbl	-240(%rbp), %eax
	testb	%al, %al
	je	.L29
	movl	-256(%rbp), %eax
	cmpl	$-1, %eax
	je	.L29
	movq	-248(%rbp), %rax
	movl	-256(%rbp), %edx
	leaq	-9824(%rbp), %rcx
	movslq	%edx, %rdx
	addq	%rdx, %rcx
	movq	%rax, %rdx
	movq	%rcx, %rsi
	movl	$1, %edi
	call	write
	movl	$1, %edx
	movl	$.LC11, %esi
	movl	$1, %edi
	call	write
	jmp	.L50
.L29:
	movl	$.LC23, %edi
	call	print
	jmp	.L52
.L28:
	movq	-152(%rbp), %rax
	movl	-160(%rbp), %edx
	leaq	-9824(%rbp), %rcx
	movslq	%edx, %rdx
	addq	%rcx, %rdx
	movq	%rax, %rcx
	movl	$4, %esi
	movl	$.LC24, %edi
	call	CompareStrings
	testb	%al, %al
	je	.L31
	call	help
	jmp	.L52
.L31:
	movq	-152(%rbp), %rax
	movl	-160(%rbp), %edx
	leaq	-9824(%rbp), %rcx
	movslq	%edx, %rdx
	addq	%rcx, %rdx
	movq	%rax, %rcx
	movl	$3, %esi
	movl	$.LC25, %edi
	call	CompareStrings
	testb	%al, %al
	je	.L32
	leaq	-288(%rbp), %rax
	leaq	-9824(%rbp), %rsi
	movl	$1, %ecx
	movl	$256, %edx
	movq	%rax, %rdi
	call	GetBlock
	leaq	-320(%rbp), %rax
	leaq	-9824(%rbp), %rsi
	movl	$2, %ecx
	movl	$256, %edx
	movq	%rax, %rdi
	call	GetBlock
	movb	$0, -22(%rbp)
	movl	-288(%rbp), %eax
	cmpl	$-1, %eax
	je	.L33
	movl	-320(%rbp), %eax
	cmpl	$-1, %eax
	je	.L33
	movq	-312(%rbp), %rax
	movl	-320(%rbp), %edx
	leaq	-9824(%rbp), %rcx
	movslq	%edx, %rdx
	addq	%rcx, %rdx
	movq	%rax, %rcx
	movl	$4, %esi
	movl	$.LC26, %edi
	call	CompareStrings
	testb	%al, %al
	jne	.L34
	movq	-312(%rbp), %rax
	movl	-320(%rbp), %edx
	leaq	-9824(%rbp), %rcx
	movslq	%edx, %rdx
	addq	%rcx, %rdx
	movq	%rax, %rcx
	movl	$1, %esi
	movl	$.LC27, %edi
	call	CompareStrings
	testb	%al, %al
	je	.L35
.L34:
	movb	$1, -22(%rbp)
	jmp	.L36
.L35:
	movq	-312(%rbp), %rax
	movl	-320(%rbp), %edx
	leaq	-9824(%rbp), %rcx
	movslq	%edx, %rdx
	addq	%rcx, %rdx
	movq	%rax, %rcx
	movl	$5, %esi
	movl	$.LC28, %edi
	call	CompareStrings
	testb	%al, %al
	jne	.L37
	movq	-312(%rbp), %rax
	movl	-320(%rbp), %edx
	leaq	-9824(%rbp), %rcx
	movslq	%edx, %rdx
	addq	%rcx, %rdx
	movq	%rax, %rcx
	movl	$1, %esi
	movl	$.LC29, %edi
	call	CompareStrings
	testb	%al, %al
	je	.L38
.L37:
	movb	$0, -22(%rbp)
	jmp	.L36
.L38:
	movl	$.LC30, %edi
	call	print
	movq	-312(%rbp), %rax
	movl	-320(%rbp), %edx
	leaq	-9824(%rbp), %rcx
	movslq	%edx, %rdx
	addq	%rdx, %rcx
	movq	%rax, %rdx
	movq	%rcx, %rsi
	movl	$1, %edi
	call	write
	movl	$.LC31, %edi
	call	print
.L36:
	movq	-280(%rbp), %rax
	movl	-288(%rbp), %edx
	leaq	-9824(%rbp), %rcx
	movslq	%edx, %rdx
	addq	%rcx, %rdx
	movq	%rax, %rcx
	movl	$4, %esi
	movl	$.LC22, %edi
	call	CompareStrings
	testb	%al, %al
	je	.L39
	movzbl	-22(%rbp), %eax
	movb	%al, echo_relay(%rip)
	jmp	.L53
.L39:
	movq	-280(%rbp), %rax
	movl	-288(%rbp), %edx
	leaq	-9824(%rbp), %rcx
	movslq	%edx, %rdx
	addq	%rcx, %rdx
	movq	%rax, %rcx
	movl	$5, %esi
	movl	$.LC32, %edi
	call	CompareStrings
	testb	%al, %al
	je	.L53
	movzbl	-22(%rbp), %eax
	movb	%al, return_relay(%rip)
	jmp	.L53
.L33:
	movl	-288(%rbp), %eax
	cmpl	$-1, %eax
	jne	.L42
	movl	$.LC33, %edi
	call	print
	jmp	.L52
.L42:
	movl	-320(%rbp), %eax
	cmpl	$-1, %eax
	jne	.L52
	movl	$.LC34, %edi
	call	print
	jmp	.L52
.L32:
	movq	-152(%rbp), %rax
	movl	-160(%rbp), %edx
	leaq	-9824(%rbp), %rcx
	movslq	%edx, %rdx
	addq	%rcx, %rdx
	movq	%rax, %rcx
	movl	$3, %esi
	movl	$.LC35, %edi
	call	CompareStrings
	testb	%al, %al
	je	.L43
	leaq	-9568(%rbp), %rax
	movq	%rax, %rdi
	call	get_sysinfo
	movl	$.LC36, %edi
	call	print
	movq	-9568(%rbp), %rax
	movq	%rax, %rdi
	call	print_bytes
	movl	$.LC37, %edi
	call	print
	movq	-9560(%rbp), %rax
	movq	%rax, %rdi
	call	print_bytes
	movl	$.LC38, %edi
	call	print
	movq	-9552(%rbp), %rax
	movq	%rax, %rdi
	call	print_bytes
	movl	$.LC39, %edi
	call	print
	movq	-9544(%rbp), %rax
	movq	%rax, %rdi
	call	print_bytes
	jmp	.L52
.L43:
	movq	-152(%rbp), %rax
	movl	-160(%rbp), %edx
	leaq	-9824(%rbp), %rcx
	movslq	%edx, %rdx
	addq	%rcx, %rdx
	movq	%rax, %rcx
	movl	$4, %esi
	movl	$.LC40, %edi
	call	CompareStrings
	testb	%al, %al
	je	.L44
	cmpb	$0, -21(%rbp)
	je	.L45
	movl	$.LC41, %edi
	call	print
	movl	$0, %eax
	jmp	.L51
.L45:
	movb	$1, -21(%rbp)
	movl	$.LC42, %edi
	call	print
	jmp	.L52
.L44:
	movq	-152(%rbp), %rax
	movl	-160(%rbp), %edx
	leaq	-9824(%rbp), %rcx
	movslq	%edx, %rdx
	addq	%rcx, %rdx
	movq	%rax, %rcx
	movl	$3, %esi
	movl	$.LC43, %edi
	call	CompareStrings
	testb	%al, %al
	je	.L46
	movl	$.LC44, %edi
	call	print
	jmp	.L52
.L46:
	movq	-152(%rbp), %rax
	movl	-160(%rbp), %edx
	leaq	-9824(%rbp), %rcx
	movslq	%edx, %rdx
	addq	%rcx, %rdx
	movq	%rax, %rcx
	movl	$2, %esi
	movl	$.LC45, %edi
	call	CompareStrings
	testb	%al, %al
	je	.L47
	movq	%rsp, %rax
	movq	%rax, %rbx
	leaq	-352(%rbp), %rax
	leaq	-9824(%rbp), %rsi
	movl	$1, %ecx
	movl	$256, %edx
	movq	%rax, %rdi
	call	GetBlock
	movq	-344(%rbp), %rax
	movq	%rax, %rdx
	subq	$1, %rdx
	movq	%rdx, -48(%rbp)
	movl	$16, %edx
	subq	$1, %rdx
	addq	%rdx, %rax
	movl	$16, %esi
	movl	$0, %edx
	divq	%rsi
	imulq	$16, %rax, %rax
	subq	%rax, %rsp
	movq	%rsp, %rax
	movq	%rax, -56(%rbp)
	movq	-344(%rbp), %rdx
	movl	-352(%rbp), %eax
	leaq	-9824(%rbp), %rcx
	cltq
	addq	%rax, %rcx
	movq	-56(%rbp), %rax
	movq	%rcx, %rsi
	movq	%rax, %rdi
	call	memcpy
	movq	-56(%rbp), %rax
	movq	%rax, %rdi
	call	open
	movl	%eax, -60(%rbp)
	cmpl	$-1, -60(%rbp)
	je	.L48
	movl	-60(%rbp), %edx
	leaq	-9568(%rbp), %rax
	movl	$64, %esi
	movq	%rax, %rdi
	call	getdents
	leaq	-9568(%rbp), %rax
	movq	%rax, %rdi
	call	print
	jmp	.L49
.L48:
	movl	$.LC46, %edi
	call	print
	movq	-56(%rbp), %rax
	movq	%rax, %rdi
	call	print
	movl	$.LC11, %edi
	call	print
.L49:
	movq	%rbx, %rsp
	jmp	.L52
.L47:
	movl	$30, %edx
	movl	$.LC47, %esi
	movl	$1, %edi
	call	write
	movq	-152(%rbp), %rax
	movl	-160(%rbp), %edx
	leaq	-9824(%rbp), %rcx
	movslq	%edx, %rdx
	addq	%rdx, %rcx
	movq	%rax, %rdx
	movq	%rcx, %rsi
	movl	$1, %edi
	call	write
	movl	$51, %edx
	movl	$.LC48, %esi
	movl	$1, %edi
	call	write
	jmp	.L52
.L53:
	nop
.L50:
	jmp	.L52
.L51:
	movq	-8(%rbp), %rbx
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE5:
	.size	main, .-main
	.ident	"GCC: (GNU) 15.2.0"
