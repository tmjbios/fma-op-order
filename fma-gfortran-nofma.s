	.file	"fma.f90"
	.text
	.p2align 4
	.globl	__fma_test_MOD_do_accum4_128
	.type	__fma_test_MOD_do_accum4_128, @function
__fma_test_MOD_do_accum4_128:
.LFB0:
	.cfi_startproc
	subq	$72, %rsp
	.cfi_def_cfa_offset 80
	vmovdqa	(%rdi), %xmm2
	vmovdqa	(%rsi), %xmm3
	vmovdqa	(%rdx), %xmm4
	vmovdqa	(%rcx), %xmm5
	vmovdqa	%xmm3, %xmm1
	vmovdqa	%xmm2, %xmm0
	vmovdqa	%xmm4, 32(%rsp)
	vmovdqa	%xmm5, 48(%rsp)
	vmovdqa	%xmm3, 16(%rsp)
	vmovdqa	%xmm2, (%rsp)
	call	__multf3
	vmovdqa	32(%rsp), %xmm1
	call	__addtf3
	vmovdqa	48(%rsp), %xmm1
	call	__multf3
	vmovdqa	%xmm0, %xmm1
	vmovdqa	(%rsp), %xmm0
	call	__addtf3
	vmovdqa	16(%rsp), %xmm1
	call	__multf3
	vmovdqa	%xmm0, %xmm1
	vmovdqa	32(%rsp), %xmm0
	call	__addtf3
	vmovdqa	48(%rsp), %xmm1
	call	__multf3
	vmovdqa	%xmm0, %xmm1
	vmovdqa	(%rsp), %xmm0
	call	__addtf3
	vmovdqa	16(%rsp), %xmm1
	call	__multf3
	vmovdqa	%xmm0, %xmm1
	vmovdqa	32(%rsp), %xmm0
	call	__addtf3
	addq	$72, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE0:
	.size	__fma_test_MOD_do_accum4_128, .-__fma_test_MOD_do_accum4_128
	.p2align 4
	.globl	__fma_test_MOD_do_accum4
	.type	__fma_test_MOD_do_accum4, @function
__fma_test_MOD_do_accum4:
.LFB1:
	.cfi_startproc
	vmovsd	(%rdi), %xmm4
	vmovsd	(%rsi), %xmm0
	vmovsd	(%rdx), %xmm3
	vmovsd	(%rcx), %xmm2
	vmovapd	%xmm4, %xmm1
	vfmadd132sd	%xmm0, %xmm3, %xmm1
	vfmadd132sd	%xmm2, %xmm4, %xmm1
	vfmadd132sd	%xmm0, %xmm3, %xmm1
	vfmadd132sd	%xmm1, %xmm4, %xmm2
	vfmadd132sd	%xmm2, %xmm3, %xmm0
	ret
	.cfi_endproc
.LFE1:
	.size	__fma_test_MOD_do_accum4, .-__fma_test_MOD_do_accum4
	.p2align 4
	.globl	__fma_test_MOD_do_accum128
	.type	__fma_test_MOD_do_accum128, @function
__fma_test_MOD_do_accum128:
.LFB2:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rcx, %rbx
	subq	$48, %rsp
	.cfi_def_cfa_offset 64
	vmovdqa	(%rdi), %xmm3
	vmovdqa	(%rsi), %xmm2
	vmovdqa	(%rdx), %xmm4
	vmovdqa	%xmm2, %xmm1
	vmovdqa	%xmm3, %xmm0
	vmovdqa	%xmm4, (%rsp)
	vmovdqa	%xmm2, 32(%rsp)
	vmovdqa	%xmm3, 16(%rsp)
	call	__multf3
	vmovdqa	(%rsp), %xmm1
	call	__addtf3
	vmovdqa	(%rbx), %xmm1
	call	__multf3
	vmovdqa	%xmm0, %xmm1
	vmovdqa	16(%rsp), %xmm0
	call	__addtf3
	vmovdqa	32(%rsp), %xmm1
	call	__multf3
	vmovdqa	%xmm0, %xmm1
	vmovdqa	(%rsp), %xmm0
	call	__addtf3
	addq	$48, %rsp
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE2:
	.size	__fma_test_MOD_do_accum128, .-__fma_test_MOD_do_accum128
	.p2align 4
	.globl	__fma_test_MOD_do_poly
	.type	__fma_test_MOD_do_poly, @function
__fma_test_MOD_do_poly:
.LFB3:
	.cfi_startproc
	vmovsd	(%rcx), %xmm0
	vmulsd	(%rdx), %xmm0, %xmm2
	vmovsd	(%rsi), %xmm1
	vfmadd213sd	(%rdi), %xmm0, %xmm1
	vfmadd132sd	%xmm2, %xmm1, %xmm0
	ret
	.cfi_endproc
.LFE3:
	.size	__fma_test_MOD_do_poly, .-__fma_test_MOD_do_poly
	.p2align 4
	.globl	__fma_test_MOD_do_accum
	.type	__fma_test_MOD_do_accum, @function
__fma_test_MOD_do_accum:
.LFB4:
	.cfi_startproc
	vmovsd	(%rdi), %xmm3
	vmovsd	(%rsi), %xmm0
	vmovsd	(%rdx), %xmm2
	vmovapd	%xmm3, %xmm1
	vfmadd132sd	%xmm0, %xmm2, %xmm1
	vfmadd132sd	(%rcx), %xmm3, %xmm1
	vfmadd132sd	%xmm1, %xmm2, %xmm0
	ret
	.cfi_endproc
.LFE4:
	.size	__fma_test_MOD_do_accum, .-__fma_test_MOD_do_accum
	.p2align 4
	.globl	__fma_test_MOD_do_cross
	.type	__fma_test_MOD_do_cross, @function
__fma_test_MOD_do_cross:
.LFB5:
	.cfi_startproc
	vmovsd	(%rdi), %xmm1
	vmovsd	(%rsi), %xmm0
	vmovsd	(%rdx), %xmm4
	vmovsd	(%rcx), %xmm3
	vmulsd	%xmm0, %xmm1, %xmm2
	vmulsd	%xmm4, %xmm1, %xmm1
	vmulsd	%xmm3, %xmm4, %xmm5
	vfmadd231sd	%xmm5, %xmm2, %xmm1
	vfmadd132sd	%xmm3, %xmm1, %xmm0
	ret
	.cfi_endproc
.LFE5:
	.size	__fma_test_MOD_do_cross, .-__fma_test_MOD_do_cross
	.p2align 4
	.globl	__fma_test_MOD_do_ring
	.type	__fma_test_MOD_do_ring, @function
__fma_test_MOD_do_ring:
.LFB6:
	.cfi_startproc
	vmovsd	(%rsi), %xmm2
	vmovsd	(%rdx), %xmm1
	vmovsd	(%rdi), %xmm0
	vmovsd	(%rcx), %xmm3
	vmulsd	%xmm1, %xmm2, %xmm4
	vfmadd132sd	%xmm0, %xmm4, %xmm2
	vfmadd132sd	%xmm3, %xmm2, %xmm1
	vfmadd132sd	%xmm3, %xmm1, %xmm0
	ret
	.cfi_endproc
.LFE6:
	.size	__fma_test_MOD_do_ring, .-__fma_test_MOD_do_ring
	.p2align 4
	.globl	__fma_test_MOD_do_nested
	.type	__fma_test_MOD_do_nested, @function
__fma_test_MOD_do_nested:
.LFB7:
	.cfi_startproc
	vmovsd	(%rdi), %xmm1
	vmovsd	(%rsi), %xmm0
	vfmadd213sd	(%rdx), %xmm1, %xmm0
	vmulsd	(%rcx), %xmm0, %xmm0
	vaddsd	%xmm1, %xmm0, %xmm0
	ret
	.cfi_endproc
.LFE7:
	.size	__fma_test_MOD_do_nested, .-__fma_test_MOD_do_nested
	.p2align 4
	.globl	__fma_test_MOD_do_chain
	.type	__fma_test_MOD_do_chain, @function
__fma_test_MOD_do_chain:
.LFB8:
	.cfi_startproc
	vmovsd	(%rsi), %xmm1
	vmovsd	(%rdx), %xmm0
	vmulsd	%xmm0, %xmm1, %xmm2
	vfmadd132sd	(%rdi), %xmm2, %xmm1
	vfmadd132sd	(%rcx), %xmm1, %xmm0
	ret
	.cfi_endproc
.LFE8:
	.size	__fma_test_MOD_do_chain, .-__fma_test_MOD_do_chain
	.p2align 4
	.globl	__fma_test_MOD_do_prod4
	.type	__fma_test_MOD_do_prod4, @function
__fma_test_MOD_do_prod4:
.LFB9:
	.cfi_startproc
	vmovsd	(%rdi), %xmm0
	vmulsd	(%rsi), %xmm0, %xmm0
	vmovsd	(%rdx), %xmm1
	vfmadd231sd	(%rcx), %xmm1, %xmm0
	ret
	.cfi_endproc
.LFE9:
	.size	__fma_test_MOD_do_prod4, .-__fma_test_MOD_do_prod4
	.p2align 4
	.globl	__fma_test_MOD_do_prod3
	.type	__fma_test_MOD_do_prod3, @function
__fma_test_MOD_do_prod3:
.LFB10:
	.cfi_startproc
	vmovsd	(%rdx), %xmm0
	vmulsd	(%rcx), %xmm0, %xmm0
	vmovsd	(%rdi), %xmm1
	vfmadd231sd	(%rsi), %xmm1, %xmm0
	ret
	.cfi_endproc
.LFE10:
	.size	__fma_test_MOD_do_prod3, .-__fma_test_MOD_do_prod3
	.p2align 4
	.globl	__fma_test_MOD_do_prod2
	.type	__fma_test_MOD_do_prod2, @function
__fma_test_MOD_do_prod2:
.LFB11:
	.cfi_startproc
	vmovsd	(%rdi), %xmm0
	vmulsd	(%rsi), %xmm0, %xmm0
	vmovsd	(%rdx), %xmm1
	vmulsd	(%rcx), %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	ret
	.cfi_endproc
.LFE11:
	.size	__fma_test_MOD_do_prod2, .-__fma_test_MOD_do_prod2
	.p2align 4
	.globl	__fma_test_MOD_do_prod
	.type	__fma_test_MOD_do_prod, @function
__fma_test_MOD_do_prod:
.LFB12:
	.cfi_startproc
	vmovsd	(%rdx), %xmm0
	vmulsd	(%rcx), %xmm0, %xmm0
	vmovsd	(%rdi), %xmm1
	vfmadd231sd	(%rsi), %xmm1, %xmm0
	ret
	.cfi_endproc
.LFE12:
	.size	__fma_test_MOD_do_prod, .-__fma_test_MOD_do_prod
	.p2align 4
	.globl	__fma_test_MOD_do_fma
	.type	__fma_test_MOD_do_fma, @function
__fma_test_MOD_do_fma:
.LFB13:
	.cfi_startproc
	vmovsd	(%rsi), %xmm0
	vmovsd	(%rdi), %xmm1
	vfmadd132sd	(%rdx), %xmm1, %xmm0
	ret
	.cfi_endproc
.LFE13:
	.size	__fma_test_MOD_do_fma, .-__fma_test_MOD_do_fma
	.globl	__addtf3
	.globl	__multf3
	.ident	"GCC: (GNU) 15.2.1 20260123 (Red Hat 15.2.1-7)"
	.section	.note.GNU-stack,"",@progbits
