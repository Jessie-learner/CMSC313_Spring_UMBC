	.file	"hexDump.c"
	.text
	.section	.rodata
.LC0:
	.string	"rb"
.LC1:
	.string	"binary.out"
.LC2:
	.string	"%08x  "
.LC3:
	.string	"%02x "
.LC4:
	.string	"   "
.LC5:
	.string	" |"
.LC6:
	.string	"|"
	.text
	.globl	main
	.type	main, @function
main:
.LFB0:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$64, %rsp
	movl	$.LC0, %esi
	movl	$.LC1, %edi
	call	fopen
	movq	%rax, -32(%rbp)
	cmpq	$0, -32(%rbp)
	jne	.L2
	movl	$1, %eax
	jmp	.L14
.L2:
	movl	$0, -4(%rbp)
	jmp	.L4
.L13:
	movl	-4(%rbp), %eax
	movl	%eax, %esi
	movl	$.LC2, %edi
	movl	$0, %eax
	call	printf
	movq	$0, -16(%rbp)
	jmp	.L5
.L8:
	movq	-16(%rbp), %rax
	cmpq	-40(%rbp), %rax
	jnb	.L6
	leaq	-64(%rbp), %rdx
	movq	-16(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %eax
	movzbl	%al, %eax
	movl	%eax, %esi
	movl	$.LC3, %edi
	movl	$0, %eax
	call	printf
	jmp	.L7
.L6:
	movl	$.LC4, %edi
	movl	$0, %eax
	call	printf
.L7:
	addq	$1, -16(%rbp)
.L5:
	cmpq	$15, -16(%rbp)
	jbe	.L8
	movl	$.LC5, %edi
	movl	$0, %eax
	call	printf
	movq	$0, -24(%rbp)
	jmp	.L9
.L12:
	leaq	-64(%rbp), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %eax
	movb	%al, -41(%rbp)
	cmpb	$31, -41(%rbp)
	jbe	.L10
	cmpb	$126, -41(%rbp)
	ja	.L10
	movzbl	-41(%rbp), %eax
	movl	%eax, %edi
	call	putchar
	jmp	.L11
.L10:
	movl	$46, %edi
	call	putchar
.L11:
	addq	$1, -24(%rbp)
.L9:
	movq	-24(%rbp), %rax
	cmpq	-40(%rbp), %rax
	jb	.L12
	movl	$.LC6, %edi
	call	puts
	movq	-40(%rbp), %rax
	addl	%eax, -4(%rbp)
.L4:
	movq	-32(%rbp), %rdx
	leaq	-64(%rbp), %rax
	movq	%rdx, %rcx
	movl	$16, %edx
	movl	$1, %esi
	movq	%rax, %rdi
	call	fread
	movq	%rax, -40(%rbp)
	cmpq	$0, -40(%rbp)
	jne	.L13
	movq	-32(%rbp), %rax
	movq	%rax, %rdi
	call	fclose
	movl	$0, %eax
.L14:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (GNU) 11.5.0 20240719 (Red Hat 11.5.0-5)"
	.section	.note.GNU-stack,"",@progbits
