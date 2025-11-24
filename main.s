	.file	"main.c"
	.comm	_fp, 4, 2
	.comm	_allAccounts, 96000, 5
	.comm	_currentAccount, 96, 5
	.section .rdata,"dr"
	.align 4
LC0:
	.ascii "C:\\Work\\Programming\\C\\Banking System\\data.db\0"
	.text
	.globl	_openFile
	.def	_openFile;	.scl	2;	.type	32;	.endef
_openFile:
LFB17:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	subl	$24, %esp
	movl	8(%ebp), %eax
	movl	%eax, 4(%esp)
	movl	$LC0, (%esp)
	call	_fopen
	movl	%eax, _fp
	movl	_fp, %eax
	testl	%eax, %eax
	je	L2
	movl	$1, %eax
	jmp	L3
L2:
	movl	$0, %eax
L3:
	leave
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE17:
	.section .rdata,"dr"
LC1:
	.ascii "File couldn't be closed!\0"
	.text
	.globl	_closeFile
	.def	_closeFile;	.scl	2;	.type	32;	.endef
_closeFile:
LFB18:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	subl	$24, %esp
	movl	_fp, %eax
	testl	%eax, %eax
	je	L5
	movl	_fp, %eax
	movl	%eax, (%esp)
	call	_fflush
	movl	_fp, %eax
	movl	%eax, (%esp)
	call	_fclose
	movl	$1, %eax
	jmp	L6
L5:
	movl	$LC1, (%esp)
	call	_puts
	movl	$0, %eax
L6:
	leave
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE18:
	.section .rdata,"dr"
LC2:
	.ascii "\12File failed to delete!\0"
	.text
	.globl	_deleteFile
	.def	_deleteFile;	.scl	2;	.type	32;	.endef
_deleteFile:
LFB19:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	subl	$24, %esp
	call	_closeFile
	movl	$LC0, (%esp)
	call	_remove
	testl	%eax, %eax
	jne	L8
	movl	$1, %eax
	jmp	L9
L8:
	movl	$LC2, (%esp)
	call	_puts
	movl	$0, %eax
L9:
	leave
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE19:
	.section .rdata,"dr"
	.align 4
LC3:
	.ascii "Name: %s, %s\12Balance: %.2lf\12Account Number: %s\12\0"
	.text
	.globl	_printAccountInfo
	.def	_printAccountInfo;	.scl	2;	.type	32;	.endef
_printAccountInfo:
LFB20:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	pushl	%edi
	pushl	%esi
	pushl	%ebx
	subl	$140, %esp
	.cfi_offset 7, -12
	.cfi_offset 6, -16
	.cfi_offset 3, -20
	leal	-120(%ebp), %eax
	leal	8(%ebp), %ebx
	movl	$24, %edx
	movl	%eax, %edi
	movl	%ebx, %esi
	movl	%edx, %ecx
	rep movsl
	fldl	-32(%ebp)
	leal	-120(%ebp), %eax
	addl	$70, %eax
	movl	%eax, 20(%esp)
	fstpl	12(%esp)
	leal	-120(%ebp), %eax
	addl	$30, %eax
	movl	%eax, 8(%esp)
	leal	-120(%ebp), %eax
	movl	%eax, 4(%esp)
	movl	$LC3, (%esp)
	call	_printf
	nop
	addl	$140, %esp
	popl	%ebx
	.cfi_restore 3
	popl	%esi
	.cfi_restore 6
	popl	%edi
	.cfi_restore 7
	popl	%ebp
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE20:
	.section .rdata,"dr"
LC5:
	.ascii "\0"
LC8:
	.ascii "%d\0"
	.text
	.globl	_createID
	.def	_createID;	.scl	2;	.type	32;	.endef
_createID:
LFB21:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	subl	$72, %esp
	movb	$48, -25(%ebp)
	movl	$0, -12(%ebp)
	movzbl	LC5, %eax
	movb	%al, _ID.3099
	movl	_fp, %eax
	testl	%eax, %eax
	je	L12
	movl	_fp, %eax
	movl	$2, 8(%esp)
	movl	$0, 4(%esp)
	movl	%eax, (%esp)
	call	_fseek
	movl	_fp, %eax
	movl	%eax, (%esp)
	call	_ftell
	movl	%eax, -24(%ebp)
	cmpl	$0, -24(%ebp)
	jne	L13
	movl	$808464432, _ID.3099
	movb	$0, _ID.3099+4
	jmp	L12
L13:
	movl	$0, -12(%ebp)
	call	_readDataToMemory
	jmp	L14
L15:
	addl	$1, -12(%ebp)
L14:
	movl	-12(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$_allAccounts+70, %eax
	movzbl	(%eax), %eax
	testb	%al, %al
	jne	L15
	movl	$0, -16(%ebp)
	jmp	L16
L17:
	movl	$1, 8(%esp)
	leal	-25(%ebp), %eax
	movl	%eax, 4(%esp)
	movl	$_ID.3099, (%esp)
	call	_strncat
	addl	$1, -16(%ebp)
L16:
	fildl	-16(%ebp)
	fstpl	-48(%ebp)
	fildl	-12(%ebp)
	fstpl	(%esp)
	call	_log10
	fstpl	(%esp)
	call	_floor
	fld1
	faddp	%st, %st(1)
	fldl	LC7
	fsubp	%st, %st(1)
	fldl	-48(%ebp)
	fxch	%st(1)
	fucompp
	fnstsw	%ax
	sahf
	ja	L17
	movl	-12(%ebp), %eax
	movl	%eax, 8(%esp)
	movl	$LC8, 4(%esp)
	leal	-29(%ebp), %eax
	movl	%eax, (%esp)
	call	_sprintf
	movl	$0, -20(%ebp)
	jmp	L18
L19:
	leal	-29(%ebp), %edx
	movl	-20(%ebp), %eax
	addl	%edx, %eax
	movl	$1, 8(%esp)
	movl	%eax, 4(%esp)
	movl	$_ID.3099, (%esp)
	call	_strncat
	addl	$1, -20(%ebp)
L18:
	leal	-29(%ebp), %eax
	movl	%eax, (%esp)
	call	_strlen
	movl	%eax, %edx
	movl	-20(%ebp), %eax
	cmpl	%eax, %edx
	ja	L19
L12:
	movl	$_ID.3099, %eax
	leave
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE21:
	.section .rdata,"dr"
LC9:
	.ascii "Please input first name: \0"
LC10:
	.ascii "%s\0"
LC11:
	.ascii "Please input last name: \0"
	.align 4
LC12:
	.ascii "Please input initial deposit: \0"
LC13:
	.ascii "%lf\0"
	.text
	.globl	_createNewAccount
	.def	_createNewAccount;	.scl	2;	.type	32;	.endef
_createNewAccount:
LFB22:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	pushl	%edi
	pushl	%esi
	pushl	%ebx
	subl	$124, %esp
	.cfi_offset 7, -12
	.cfi_offset 6, -16
	.cfi_offset 3, -20
	movl	$LC9, (%esp)
	call	_printf
	leal	-120(%ebp), %eax
	movl	%eax, 4(%esp)
	movl	$LC10, (%esp)
	call	_scanf
	movl	$LC11, (%esp)
	call	_printf
	leal	-120(%ebp), %eax
	addl	$30, %eax
	movl	%eax, 4(%esp)
	movl	$LC10, (%esp)
	call	_scanf
	movl	$LC12, (%esp)
	call	_printf
	leal	-120(%ebp), %eax
	addl	$88, %eax
	movl	%eax, 4(%esp)
	movl	$LC13, (%esp)
	call	_scanf
	call	_createID
	movl	%eax, 4(%esp)
	leal	-120(%ebp), %eax
	addl	$70, %eax
	movl	%eax, (%esp)
	call	_strcpy
	movl	8(%ebp), %eax
	movl	%eax, %ebx
	leal	-120(%ebp), %eax
	movl	$24, %edx
	movl	%ebx, %edi
	movl	%eax, %esi
	movl	%edx, %ecx
	rep movsl
	movl	8(%ebp), %eax
	addl	$124, %esp
	popl	%ebx
	.cfi_restore 3
	popl	%esi
	.cfi_restore 6
	popl	%edi
	.cfi_restore 7
	popl	%ebp
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE22:
	.section .rdata,"dr"
LC14:
	.ascii "%s,%s,%s,%.2lf\0"
LC15:
	.ascii "\12%s,%s,%s,%.2lf\0"
	.text
	.globl	_writeDataToFile
	.def	_writeDataToFile;	.scl	2;	.type	32;	.endef
_writeDataToFile:
LFB23:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	pushl	%edi
	pushl	%esi
	pushl	%ebx
	subl	$156, %esp
	.cfi_offset 7, -12
	.cfi_offset 6, -16
	.cfi_offset 3, -20
	leal	-136(%ebp), %eax
	leal	8(%ebp), %ebx
	movl	$24, %edx
	movl	%eax, %edi
	movl	%ebx, %esi
	movl	%edx, %ecx
	rep movsl
	movl	_fp, %eax
	testl	%eax, %eax
	je	L24
	movl	_fp, %eax
	movl	$2, 8(%esp)
	movl	$0, 4(%esp)
	movl	%eax, (%esp)
	call	_fseek
	movl	_fp, %eax
	movl	%eax, (%esp)
	call	_ftell
	movl	%eax, -28(%ebp)
	cmpl	$0, -28(%ebp)
	jne	L24
	fldl	-48(%ebp)
	movl	_fp, %eax
	fstpl	20(%esp)
	leal	-136(%ebp), %edx
	addl	$70, %edx
	movl	%edx, 16(%esp)
	leal	-136(%ebp), %edx
	addl	$30, %edx
	movl	%edx, 12(%esp)
	leal	-136(%ebp), %edx
	movl	%edx, 8(%esp)
	movl	$LC14, 4(%esp)
	movl	%eax, (%esp)
	call	_fprintf
	movl	$1, %eax
	jmp	L25
L24:
	fldl	-48(%ebp)
	movl	_fp, %eax
	fstpl	20(%esp)
	leal	-136(%ebp), %edx
	addl	$70, %edx
	movl	%edx, 16(%esp)
	leal	-136(%ebp), %edx
	addl	$30, %edx
	movl	%edx, 12(%esp)
	leal	-136(%ebp), %edx
	movl	%edx, 8(%esp)
	movl	$LC15, 4(%esp)
	movl	%eax, (%esp)
	call	_fprintf
	movl	$1, %eax
L25:
	addl	$156, %esp
	popl	%ebx
	.cfi_restore 3
	popl	%esi
	.cfi_restore 6
	popl	%edi
	.cfi_restore 7
	popl	%ebp
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE23:
	.section .rdata,"dr"
LC16:
	.ascii "r\0"
LC18:
	.ascii "a+\0"
	.text
	.globl	_readDataToMemory
	.def	_readDataToMemory;	.scl	2;	.type	32;	.endef
_readDataToMemory:
LFB24:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	pushl	%ebx
	subl	$1092, %esp
	.cfi_offset 3, -12
	movl	_fp, %eax
	testl	%eax, %eax
	je	L27
	movl	_fp, %eax
	movl	%eax, (%esp)
	call	_closeFile
L27:
	movl	$LC16, (%esp)
	call	_openFile
	movl	$0, -16(%ebp)
	movl	$1, -24(%ebp)
	jmp	L28
L44:
	movl	_fp, %eax
	leal	-1032(%ebp), %edx
	movl	%edx, 8(%esp)
	movl	$LC10, 4(%esp)
	movl	%eax, (%esp)
	call	_fscanf
	movl	$0, -20(%ebp)
	movl	$1, -28(%ebp)
	movl	$0, -12(%ebp)
	leal	-1032(%ebp), %eax
	movl	%eax, (%esp)
	call	_strlen
	movl	%eax, -32(%ebp)
	jmp	L29
L43:
	movl	-28(%ebp), %eax
	cmpl	$2, %eax
	je	L31
	cmpl	$2, %eax
	jg	L32
	cmpl	$1, %eax
	je	L33
	jmp	L38
L32:
	cmpl	$3, %eax
	je	L34
	cmpl	$4, %eax
	je	L35
	jmp	L38
L33:
	leal	-1032(%ebp), %edx
	movl	-12(%ebp), %eax
	addl	%edx, %eax
	movzbl	(%eax), %eax
	cmpb	$44, %al
	je	L36
	movl	-20(%ebp), %edx
	leal	1(%edx), %eax
	movl	%eax, -20(%ebp)
	leal	-1032(%ebp), %ecx
	movl	-12(%ebp), %eax
	addl	%ecx, %eax
	movzbl	(%eax), %ebx
	movl	-16(%ebp), %ecx
	movl	%ecx, %eax
	addl	%eax, %eax
	addl	%ecx, %eax
	sall	$5, %eax
	addl	%edx, %eax
	addl	$_allAccounts, %eax
	movb	%bl, (%eax)
	jmp	L38
L36:
	movl	-16(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	movl	-20(%ebp), %edx
	addl	%edx, %eax
	addl	$_allAccounts, %eax
	movb	$0, (%eax)
	addl	$1, -28(%ebp)
	movl	$0, -20(%ebp)
	jmp	L38
L31:
	leal	-1032(%ebp), %edx
	movl	-12(%ebp), %eax
	addl	%edx, %eax
	movzbl	(%eax), %eax
	cmpb	$44, %al
	je	L39
	movl	-20(%ebp), %edx
	leal	1(%edx), %eax
	movl	%eax, -20(%ebp)
	leal	-1032(%ebp), %ecx
	movl	-12(%ebp), %eax
	addl	%ecx, %eax
	movzbl	(%eax), %ebx
	movl	-16(%ebp), %ecx
	movl	%ecx, %eax
	addl	%eax, %eax
	addl	%ecx, %eax
	sall	$5, %eax
	addl	%edx, %eax
	addl	$_allAccounts+30, %eax
	movb	%bl, (%eax)
	jmp	L38
L39:
	movl	-16(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	movl	-20(%ebp), %edx
	addl	%edx, %eax
	addl	$_allAccounts+30, %eax
	movb	$0, (%eax)
	addl	$1, -28(%ebp)
	movl	$0, -20(%ebp)
	jmp	L38
L34:
	leal	-1032(%ebp), %edx
	movl	-12(%ebp), %eax
	addl	%edx, %eax
	movzbl	(%eax), %eax
	cmpb	$44, %al
	je	L41
	movl	-20(%ebp), %edx
	leal	1(%edx), %eax
	movl	%eax, -20(%ebp)
	leal	-1032(%ebp), %ecx
	movl	-12(%ebp), %eax
	addl	%ecx, %eax
	movzbl	(%eax), %ebx
	movl	-16(%ebp), %ecx
	movl	%ecx, %eax
	addl	%eax, %eax
	addl	%ecx, %eax
	sall	$5, %eax
	addl	%edx, %eax
	addl	$_allAccounts+70, %eax
	movb	%bl, (%eax)
	jmp	L38
L41:
	movl	-16(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	movl	-20(%ebp), %edx
	addl	%edx, %eax
	addl	$_allAccounts+70, %eax
	movb	$0, (%eax)
	addl	$1, -28(%ebp)
	movl	$0, -20(%ebp)
	jmp	L38
L35:
	leal	-1032(%ebp), %edx
	movl	-12(%ebp), %eax
	addl	%edx, %eax
	movl	%eax, 4(%esp)
	leal	-1072(%ebp), %eax
	movl	%eax, (%esp)
	call	_strcpy
	movl	-32(%ebp), %eax
	subl	-12(%ebp), %eax
	addl	$1, %eax
	movb	$0, -1072(%ebp,%eax)
	leal	-1072(%ebp), %eax
	movl	%eax, (%esp)
	call	_atof
	movl	-16(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$_allAccounts+88, %eax
	fstpl	(%eax)
	addl	$1, -28(%ebp)
	movl	-32(%ebp), %eax
	movl	%eax, -12(%ebp)
	nop
L38:
	addl	$1, -12(%ebp)
L29:
	leal	-1032(%ebp), %edx
	movl	-12(%ebp), %eax
	addl	%edx, %eax
	movzbl	(%eax), %eax
	testb	%al, %al
	jne	L43
	addl	$1, -16(%ebp)
	addl	$1, -24(%ebp)
L28:
	movl	_fp, %eax
	movl	12(%eax), %eax
	andl	$16, %eax
	testl	%eax, %eax
	je	L44
	movl	-16(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$_allAccounts, %eax
	movb	$0, (%eax)
	movl	-16(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$_allAccounts+30, %eax
	movb	$0, (%eax)
	movl	-16(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$_allAccounts+70, %eax
	movb	$0, (%eax)
	movl	-16(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$_allAccounts+88, %eax
	fldz
	fstpl	(%eax)
	call	_closeFile
	movl	$LC18, (%esp)
	call	_openFile
	movl	$1, %eax
	addl	$1092, %esp
	popl	%ebx
	.cfi_restore 3
	popl	%ebp
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE24:
	.section .rdata,"dr"
	.align 4
LC19:
	.ascii "\12Enter ID of Account you wish to delete: \0"
	.text
	.globl	_deleteAccount
	.def	_deleteAccount;	.scl	2;	.type	32;	.endef
_deleteAccount:
LFB25:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	pushl	%edi
	pushl	%esi
	pushl	%ebx
	subl	$140, %esp
	.cfi_offset 7, -12
	.cfi_offset 6, -16
	.cfi_offset 3, -20
	call	_readDataToMemory
	call	_deleteFile
	testl	%eax, %eax
	jne	L47
	movl	$0, %eax
	jmp	L57
L47:
	movl	$LC19, (%esp)
	call	_printf
	leal	-53(%ebp), %eax
	movl	%eax, 4(%esp)
	movl	$LC10, (%esp)
	call	_scanf
	movl	$0, -28(%ebp)
	movl	$0, -36(%ebp)
	movl	$0, -32(%ebp)
	jmp	L49
L51:
	movl	-28(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$64, %eax
	addl	$_allAccounts, %eax
	addl	$6, %eax
	movl	%eax, 4(%esp)
	leal	-53(%ebp), %eax
	movl	%eax, (%esp)
	call	_strcmp
	testl	%eax, %eax
	jne	L50
	movl	-28(%ebp), %eax
	movl	%eax, -32(%ebp)
L50:
	addl	$1, -28(%ebp)
	addl	$1, -36(%ebp)
L49:
	movl	-28(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$_allAccounts+70, %eax
	movzbl	(%eax), %eax
	testb	%al, %al
	jne	L51
	movl	$LC18, (%esp)
	call	_openFile
	testl	%eax, %eax
	jne	L52
	movl	$0, %eax
	jmp	L57
L52:
	movl	$0, -28(%ebp)
	jmp	L53
L56:
	movl	-32(%ebp), %eax
	cmpl	-28(%ebp), %eax
	je	L58
	movl	-28(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$_allAccounts, %eax
	movl	%esp, %edx
	movl	%eax, %ebx
	movl	$24, %eax
	movl	%edx, %edi
	movl	%ebx, %esi
	movl	%eax, %ecx
	rep movsl
	call	_writeDataToFile
	jmp	L55
L58:
	nop
L55:
	addl	$1, -28(%ebp)
L53:
	movl	-28(%ebp), %eax
	cmpl	-36(%ebp), %eax
	jl	L56
	movl	_fp, %eax
	movl	%eax, (%esp)
	call	_fflush
	movl	$1, %eax
L57:
	addl	$140, %esp
	popl	%ebx
	.cfi_restore 3
	popl	%esi
	.cfi_restore 6
	popl	%edi
	.cfi_restore 7
	popl	%ebp
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE25:
	.section .rdata,"dr"
	.align 4
LC21:
	.ascii "\12Enter ID of Account you wish to add money to: \0"
	.align 4
LC22:
	.ascii "\12Enter the amount you wish to add: \0"
LC23:
	.ascii "%f\0"
	.text
	.globl	_addMoney
	.def	_addMoney;	.scl	2;	.type	32;	.endef
_addMoney:
LFB26:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	pushl	%edi
	pushl	%esi
	pushl	%ebx
	subl	$156, %esp
	.cfi_offset 7, -12
	.cfi_offset 6, -16
	.cfi_offset 3, -20
	fldz
	fstps	-60(%ebp)
	call	_readDataToMemory
	call	_deleteFile
	testl	%eax, %eax
	jne	L60
	movl	$0, %eax
	jmp	L68
L60:
	movl	$LC21, (%esp)
	call	_printf
	leal	-53(%ebp), %eax
	movl	%eax, 4(%esp)
	movl	$LC10, (%esp)
	call	_scanf
	movl	$0, -28(%ebp)
	movl	$0, -36(%ebp)
	movl	$0, -32(%ebp)
	jmp	L62
L64:
	movl	-28(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$64, %eax
	addl	$_allAccounts, %eax
	addl	$6, %eax
	movl	%eax, 4(%esp)
	leal	-53(%ebp), %eax
	movl	%eax, (%esp)
	call	_strcmp
	testl	%eax, %eax
	jne	L63
	movl	-28(%ebp), %eax
	movl	%eax, -32(%ebp)
L63:
	addl	$1, -28(%ebp)
	addl	$1, -36(%ebp)
L62:
	movl	-28(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$_allAccounts+70, %eax
	movzbl	(%eax), %eax
	testb	%al, %al
	jne	L64
	movl	$LC22, (%esp)
	call	_printf
	leal	-60(%ebp), %eax
	movl	%eax, 4(%esp)
	movl	$LC23, (%esp)
	call	_scanf
	flds	-60(%ebp)
	movl	-32(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$_allAccounts+88, %eax
	fldl	(%eax)
	faddp	%st, %st(1)
	movl	-32(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$_allAccounts+88, %eax
	fstpl	(%eax)
	movl	$LC18, (%esp)
	call	_openFile
	testl	%eax, %eax
	jne	L65
	movl	$0, %eax
	jmp	L68
L65:
	movl	$0, -28(%ebp)
	jmp	L66
L67:
	movl	-28(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$_allAccounts, %eax
	movl	%esp, %edx
	movl	%eax, %ebx
	movl	$24, %eax
	movl	%edx, %edi
	movl	%ebx, %esi
	movl	%eax, %ecx
	rep movsl
	call	_writeDataToFile
	addl	$1, -28(%ebp)
L66:
	movl	-28(%ebp), %eax
	cmpl	-36(%ebp), %eax
	jl	L67
	movl	_fp, %eax
	movl	%eax, (%esp)
	call	_fflush
	movl	$1, %eax
L68:
	addl	$156, %esp
	popl	%ebx
	.cfi_restore 3
	popl	%esi
	.cfi_restore 6
	popl	%edi
	.cfi_restore 7
	popl	%ebp
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE26:
	.section .rdata,"dr"
	.align 4
LC24:
	.ascii "\12Enter ID of Account you wish to remove money from: \0"
	.align 4
LC25:
	.ascii "\12Enter the amount you wish to remove: \0"
LC26:
	.ascii "\12Amount to great to deduct!\12\0"
LC27:
	.ascii "Exiting...\0"
	.text
	.globl	_removeMoney
	.def	_removeMoney;	.scl	2;	.type	32;	.endef
_removeMoney:
LFB27:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	pushl	%edi
	pushl	%esi
	pushl	%ebx
	subl	$156, %esp
	.cfi_offset 7, -12
	.cfi_offset 6, -16
	.cfi_offset 3, -20
	fldz
	fstps	-60(%ebp)
	call	_readDataToMemory
	call	_deleteFile
	testl	%eax, %eax
	jne	L70
	movl	$0, %eax
	jmp	L83
L70:
	movl	$LC24, (%esp)
	call	_printf
	leal	-53(%ebp), %eax
	movl	%eax, 4(%esp)
	movl	$LC10, (%esp)
	call	_scanf
	movl	$0, -28(%ebp)
	movl	$0, -36(%ebp)
	movl	$0, -32(%ebp)
	jmp	L72
L74:
	movl	-28(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$64, %eax
	addl	$_allAccounts, %eax
	addl	$6, %eax
	movl	%eax, 4(%esp)
	leal	-53(%ebp), %eax
	movl	%eax, (%esp)
	call	_strcmp
	testl	%eax, %eax
	jne	L73
	movl	-28(%ebp), %eax
	movl	%eax, -32(%ebp)
L73:
	addl	$1, -28(%ebp)
	addl	$1, -36(%ebp)
L72:
	movl	-28(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$_allAccounts+70, %eax
	movzbl	(%eax), %eax
	testb	%al, %al
	jne	L74
	movl	$LC25, (%esp)
	call	_printf
	leal	-60(%ebp), %eax
	movl	%eax, 4(%esp)
	movl	$LC23, (%esp)
	call	_scanf
	movl	-32(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$_allAccounts+88, %eax
	fldl	(%eax)
	flds	-60(%ebp)
	fsubrp	%st, %st(1)
	fldz
	fucompp
	fnstsw	%ax
	sahf
	jbe	L85
	movl	$LC26, (%esp)
	call	_puts
	movl	$LC18, (%esp)
	call	_openFile
	testl	%eax, %eax
	jne	L77
	movl	$0, %eax
	jmp	L83
L77:
	movl	$0, -28(%ebp)
	jmp	L78
L79:
	movl	-28(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$_allAccounts, %eax
	movl	%esp, %edx
	movl	%eax, %ebx
	movl	$24, %eax
	movl	%edx, %edi
	movl	%ebx, %esi
	movl	%eax, %ecx
	rep movsl
	call	_writeDataToFile
	addl	$1, -28(%ebp)
L78:
	movl	-28(%ebp), %eax
	cmpl	-36(%ebp), %eax
	jl	L79
	movl	$LC27, (%esp)
	call	_puts
	movl	_fp, %eax
	movl	%eax, (%esp)
	call	_fflush
	movl	$0, %eax
	jmp	L83
L85:
	movl	-32(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$_allAccounts+88, %eax
	fldl	(%eax)
	flds	-60(%ebp)
	fsubrp	%st, %st(1)
	movl	-32(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$_allAccounts+88, %eax
	fstpl	(%eax)
	movl	$LC18, (%esp)
	call	_openFile
	testl	%eax, %eax
	jne	L80
	movl	$0, %eax
	jmp	L83
L80:
	movl	$0, -28(%ebp)
	jmp	L81
L82:
	movl	-28(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$_allAccounts, %eax
	movl	%esp, %edx
	movl	%eax, %ebx
	movl	$24, %eax
	movl	%edx, %edi
	movl	%ebx, %esi
	movl	%eax, %ecx
	rep movsl
	call	_writeDataToFile
	addl	$1, -28(%ebp)
L81:
	movl	-28(%ebp), %eax
	cmpl	-36(%ebp), %eax
	jl	L82
	movl	_fp, %eax
	movl	%eax, (%esp)
	call	_fflush
	movl	$1, %eax
L83:
	addl	$156, %esp
	popl	%ebx
	.cfi_restore 3
	popl	%esi
	.cfi_restore 6
	popl	%edi
	.cfi_restore 7
	popl	%ebp
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE27:
	.section .rdata,"dr"
	.align 4
LC28:
	.ascii "\12\12(1)\11Would you like to add\12(2)\11or remove money?\12\0"
LC29:
	.ascii "exiting...\0"
	.text
	.globl	_addOrRemoveMoney
	.def	_addOrRemoveMoney;	.scl	2;	.type	32;	.endef
_addOrRemoveMoney:
LFB28:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	subl	$40, %esp
	movl	$0, -12(%ebp)
	movl	$LC28, (%esp)
	call	_puts
	leal	-12(%ebp), %eax
	movl	%eax, 4(%esp)
	movl	$LC8, (%esp)
	call	_scanf
	movl	-12(%ebp), %eax
	cmpl	$1, %eax
	je	L88
	cmpl	$2, %eax
	je	L89
	jmp	L91
L88:
	call	_addMoney
	jmp	L90
L89:
	call	_removeMoney
	jmp	L90
L91:
	movl	$LC29, (%esp)
	call	_puts
	call	_menu
	nop
L90:
	nop
	leave
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE28:
	.section .rdata,"dr"
	.align 4
LC30:
	.ascii "\12\12\12\12\12\12\12\11\11-----------WELCOME TO THE ADMIN PANEL-----------\11\11\0"
LC31:
	.ascii "\12\12What would you like to do?\0"
	.align 4
LC32:
	.ascii "Create Account (1)\12Delete Account (2)\12Add or Withdraw Money (3)\12Edit Account Info (4)\12See All Accounts (5)\12Manually Read Data to Memory (6)\12Exit (9)\0"
LC33:
	.ascii "\12Option: \0"
LC34:
	.ascii "\12WIP\0"
	.align 4
LC35:
	.ascii "\12\12-----------All Account Info-----------\12\0"
	.align 4
LC36:
	.ascii "\12\12---------------------------------------\12\0"
LC37:
	.ascii "Exiting\0"
	.text
	.globl	_adminMenu
	.def	_adminMenu;	.scl	2;	.type	32;	.endef
_adminMenu:
LFB29:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	pushl	%edi
	pushl	%esi
	pushl	%ebx
	subl	$220, %esp
	.cfi_offset 7, -12
	.cfi_offset 6, -16
	.cfi_offset 3, -20
	movl	$100, -32(%ebp)
	movl	$0, -28(%ebp)
	movl	$LC30, (%esp)
	call	_puts
	movl	$LC31, (%esp)
	call	_puts
	jmp	L93
L105:
	movl	$LC32, (%esp)
	call	_printf
	movl	$LC33, (%esp)
	call	_printf
	leal	-32(%ebp), %eax
	movl	%eax, 4(%esp)
	movl	$LC8, (%esp)
	call	_scanf
	movl	-32(%ebp), %eax
	cmpl	$6, %eax
	ja	L94
	movl	L96(,%eax,4), %eax
	jmp	*%eax
	.section .rdata,"dr"
	.align 4
L96:
	.long	L94
	.long	L95
	.long	L97
	.long	L98
	.long	L99
	.long	L100
	.long	L101
	.text
L95:
	leal	-136(%ebp), %eax
	movl	%eax, (%esp)
	call	_createNewAccount
	movl	$_currentAccount, %ebx
	leal	-136(%ebp), %eax
	movl	$24, %edx
	movl	%ebx, %edi
	movl	%eax, %esi
	movl	%edx, %ecx
	rep movsl
	movl	%esp, %edx
	movl	$_currentAccount, %ebx
	movl	$24, %eax
	movl	%edx, %edi
	movl	%ebx, %esi
	movl	%eax, %ecx
	rep movsl
	call	_writeDataToFile
	jmp	L93
L97:
	call	_deleteAccount
	jmp	L93
L98:
	call	_addOrRemoveMoney
	jmp	L93
L99:
	movl	$LC34, (%esp)
	call	_puts
	jmp	L93
L100:
	movl	$0, -28(%ebp)
	movl	$LC35, (%esp)
	call	_puts
	jmp	L102
L103:
	movl	-28(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$_allAccounts, %eax
	movl	%esp, %edx
	movl	%eax, %ebx
	movl	$24, %eax
	movl	%edx, %edi
	movl	%ebx, %esi
	movl	%eax, %ecx
	rep movsl
	call	_printAccountInfo
	addl	$1, -28(%ebp)
L102:
	movl	-28(%ebp), %edx
	movl	%edx, %eax
	addl	%eax, %eax
	addl	%edx, %eax
	sall	$5, %eax
	addl	$_allAccounts, %eax
	movzbl	(%eax), %eax
	testb	%al, %al
	jne	L103
	movl	$LC36, (%esp)
	call	_puts
	jmp	L93
L101:
	call	_readDataToMemory
	jmp	L93
L94:
	movl	$LC37, (%esp)
	call	_puts
	movl	$99, -32(%ebp)
	nop
L93:
	movl	-32(%ebp), %eax
	cmpl	$5, %eax
	jg	L104
	movl	-32(%ebp), %eax
	testl	%eax, %eax
	jg	L105
L104:
	movl	-32(%ebp), %eax
	cmpl	$100, %eax
	je	L105
	nop
	addl	$220, %esp
	popl	%ebx
	.cfi_restore 3
	popl	%esi
	.cfi_restore 6
	popl	%edi
	.cfi_restore 7
	popl	%ebp
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE29:
	.section .rdata,"dr"
	.align 4
LC38:
	.ascii "\12\12\12\12\12\12\12\11\11-----------WELCOME TO THE STACKY'S BANK-----------\11\11\0"
	.align 4
LC39:
	.ascii "Create Account (1)\12Delete Account (2)\12Add or Withdraw Money (3)\12Edit Account Info (4)\12Admin (5)\12Exit (9)\0"
	.text
	.globl	_menu
	.def	_menu;	.scl	2;	.type	32;	.endef
_menu:
LFB30:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	pushl	%edi
	pushl	%esi
	pushl	%ebx
	subl	$220, %esp
	.cfi_offset 7, -12
	.cfi_offset 6, -16
	.cfi_offset 3, -20
	movl	$100, -28(%ebp)
	movl	$LC38, (%esp)
	call	_puts
	movl	$LC31, (%esp)
	call	_puts
	call	_readDataToMemory
	jmp	L107
L116:
	movl	$LC39, (%esp)
	call	_printf
	movl	$LC33, (%esp)
	call	_printf
	leal	-28(%ebp), %eax
	movl	%eax, 4(%esp)
	movl	$LC8, (%esp)
	call	_scanf
	movl	-28(%ebp), %eax
	cmpl	$5, %eax
	ja	L108
	movl	L110(,%eax,4), %eax
	jmp	*%eax
	.section .rdata,"dr"
	.align 4
L110:
	.long	L108
	.long	L109
	.long	L111
	.long	L112
	.long	L113
	.long	L114
	.text
L109:
	leal	-136(%ebp), %eax
	movl	%eax, (%esp)
	call	_createNewAccount
	movl	$_currentAccount, %ebx
	leal	-136(%ebp), %eax
	movl	$24, %edx
	movl	%ebx, %edi
	movl	%eax, %esi
	movl	%edx, %ecx
	rep movsl
	movl	%esp, %edx
	movl	$_currentAccount, %ebx
	movl	$24, %eax
	movl	%edx, %edi
	movl	%ebx, %esi
	movl	%eax, %ecx
	rep movsl
	call	_writeDataToFile
	call	_readDataToMemory
	jmp	L107
L111:
	call	_deleteAccount
	jmp	L107
L112:
	call	_addOrRemoveMoney
	jmp	L107
L113:
	movl	$LC34, (%esp)
	call	_puts
	jmp	L107
L114:
	call	_adminMenu
	jmp	L107
L108:
	movl	$LC37, (%esp)
	call	_puts
	movl	$99, -28(%ebp)
	nop
L107:
	movl	-28(%ebp), %eax
	cmpl	$5, %eax
	jg	L115
	movl	-28(%ebp), %eax
	testl	%eax, %eax
	jg	L116
L115:
	movl	-28(%ebp), %eax
	cmpl	$100, %eax
	je	L116
	nop
	addl	$220, %esp
	popl	%ebx
	.cfi_restore 3
	popl	%esi
	.cfi_restore 6
	popl	%edi
	.cfi_restore 7
	popl	%ebp
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE30:
	.def	___main;	.scl	2;	.type	32;	.endef
	.section .rdata,"dr"
LC40:
	.ascii "ERROR OPENING FILE!\0"
	.text
	.globl	_main
	.def	_main;	.scl	2;	.type	32;	.endef
_main:
LFB31:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	andl	$-16, %esp
	subl	$16, %esp
	call	___main
	movl	$LC18, (%esp)
	call	_openFile
	testl	%eax, %eax
	jne	L118
	movl	$LC40, (%esp)
	call	_puts
	movl	$0, (%esp)
	call	_exit
L118:
	call	_menu
	call	_closeFile
	nop
	leave
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE31:
.lcomm _ID.3099,17,4
	.section .rdata,"dr"
	.align 8
LC7:
	.long	0
	.long	1074790400
	.ident	"GCC: (MinGW.org GCC-6.3.0-1) 6.3.0"
	.def	_fopen;	.scl	2;	.type	32;	.endef
	.def	_fflush;	.scl	2;	.type	32;	.endef
	.def	_fclose;	.scl	2;	.type	32;	.endef
	.def	_puts;	.scl	2;	.type	32;	.endef
	.def	_remove;	.scl	2;	.type	32;	.endef
	.def	_printf;	.scl	2;	.type	32;	.endef
	.def	_fseek;	.scl	2;	.type	32;	.endef
	.def	_ftell;	.scl	2;	.type	32;	.endef
	.def	_strncat;	.scl	2;	.type	32;	.endef
	.def	_log10;	.scl	2;	.type	32;	.endef
	.def	_floor;	.scl	2;	.type	32;	.endef
	.def	_sprintf;	.scl	2;	.type	32;	.endef
	.def	_strlen;	.scl	2;	.type	32;	.endef
	.def	_scanf;	.scl	2;	.type	32;	.endef
	.def	_strcpy;	.scl	2;	.type	32;	.endef
	.def	_fprintf;	.scl	2;	.type	32;	.endef
	.def	_fscanf;	.scl	2;	.type	32;	.endef
	.def	_atof;	.scl	2;	.type	32;	.endef
	.def	_strcmp;	.scl	2;	.type	32;	.endef
	.def	_exit;	.scl	2;	.type	32;	.endef
