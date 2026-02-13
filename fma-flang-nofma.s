	.att_syntax
	.file	"FIRModule"
	.text
	.globl	_QMfma_testPdo_fma
	.p2align	4
	.type	_QMfma_testPdo_fma,@function
_QMfma_testPdo_fma:
	vmovsd	(%rsi), %xmm0
	vmulsd	(%rdx), %xmm0, %xmm0
	vaddsd	(%rdi), %xmm0, %xmm0
	retq
.Lfunc_end0:
	.size	_QMfma_testPdo_fma, .Lfunc_end0-_QMfma_testPdo_fma

	.globl	_QMfma_testPdo_prod
	.p2align	4
	.type	_QMfma_testPdo_prod,@function
_QMfma_testPdo_prod:
	vmovsd	(%rdi), %xmm0
	vmovsd	(%rdx), %xmm1
	vmulsd	(%rsi), %xmm0, %xmm0
	vmulsd	(%rcx), %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	retq
.Lfunc_end1:
	.size	_QMfma_testPdo_prod, .Lfunc_end1-_QMfma_testPdo_prod

	.globl	_QMfma_testPdo_prod2
	.p2align	4
	.type	_QMfma_testPdo_prod2,@function
_QMfma_testPdo_prod2:
	vmovsd	(%rdi), %xmm0
	vmovsd	(%rdx), %xmm1
	vmulsd	(%rsi), %xmm0, %xmm0
	vmulsd	(%rcx), %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	retq
.Lfunc_end2:
	.size	_QMfma_testPdo_prod2, .Lfunc_end2-_QMfma_testPdo_prod2

	.globl	_QMfma_testPdo_prod3
	.p2align	4
	.type	_QMfma_testPdo_prod3,@function
_QMfma_testPdo_prod3:
	vmovsd	(%rdi), %xmm0
	vmovsd	(%rdx), %xmm1
	vmulsd	(%rsi), %xmm0, %xmm0
	vmulsd	(%rcx), %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	retq
.Lfunc_end3:
	.size	_QMfma_testPdo_prod3, .Lfunc_end3-_QMfma_testPdo_prod3

	.globl	_QMfma_testPdo_prod4
	.p2align	4
	.type	_QMfma_testPdo_prod4,@function
_QMfma_testPdo_prod4:
	vmovsd	(%rdi), %xmm0
	vmovsd	(%rdx), %xmm1
	vmulsd	(%rsi), %xmm0, %xmm0
	vmulsd	(%rcx), %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	retq
.Lfunc_end4:
	.size	_QMfma_testPdo_prod4, .Lfunc_end4-_QMfma_testPdo_prod4

	.globl	_QMfma_testPdo_chain
	.p2align	4
	.type	_QMfma_testPdo_chain,@function
_QMfma_testPdo_chain:
	vmovsd	(%rsi), %xmm0
	vmovsd	(%rdx), %xmm2
	vmulsd	(%rdi), %xmm0, %xmm1
	vmulsd	%xmm2, %xmm0, %xmm0
	vmulsd	(%rcx), %xmm2, %xmm2
	vaddsd	%xmm0, %xmm1, %xmm0
	vaddsd	%xmm2, %xmm0, %xmm0
	retq
.Lfunc_end5:
	.size	_QMfma_testPdo_chain, .Lfunc_end5-_QMfma_testPdo_chain

	.globl	_QMfma_testPdo_nested
	.p2align	4
	.type	_QMfma_testPdo_nested,@function
_QMfma_testPdo_nested:
	vmovsd	(%rdi), %xmm0
	vmulsd	(%rsi), %xmm0, %xmm1
	vaddsd	(%rdx), %xmm1, %xmm1
	vmulsd	(%rcx), %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	retq
.Lfunc_end6:
	.size	_QMfma_testPdo_nested, .Lfunc_end6-_QMfma_testPdo_nested

	.globl	_QMfma_testPdo_ring
	.p2align	4
	.type	_QMfma_testPdo_ring,@function
_QMfma_testPdo_ring:
	vmovsd	(%rdi), %xmm0
	vmovsd	(%rsi), %xmm1
	vmovsd	(%rdx), %xmm3
	vmovsd	(%rcx), %xmm4
	vmulsd	%xmm1, %xmm0, %xmm2
	vmulsd	%xmm3, %xmm1, %xmm1
	vmulsd	%xmm4, %xmm3, %xmm3
	vmulsd	%xmm4, %xmm0, %xmm0
	vaddsd	%xmm1, %xmm2, %xmm1
	vaddsd	%xmm3, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	retq
.Lfunc_end7:
	.size	_QMfma_testPdo_ring, .Lfunc_end7-_QMfma_testPdo_ring

	.globl	_QMfma_testPdo_cross
	.p2align	4
	.type	_QMfma_testPdo_cross,@function
_QMfma_testPdo_cross:
	vmovsd	(%rdi), %xmm0
	vmovsd	(%rsi), %xmm1
	vmovsd	(%rdx), %xmm3
	vmovsd	(%rcx), %xmm4
	vmulsd	%xmm1, %xmm0, %xmm2
	vmulsd	%xmm4, %xmm3, %xmm5
	vmulsd	%xmm3, %xmm0, %xmm0
	vmulsd	%xmm4, %xmm1, %xmm1
	vmulsd	%xmm5, %xmm2, %xmm2
	vaddsd	%xmm2, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm1, %xmm0
	retq
.Lfunc_end8:
	.size	_QMfma_testPdo_cross, .Lfunc_end8-_QMfma_testPdo_cross

	.globl	_QMfma_testPdo_accum
	.p2align	4
	.type	_QMfma_testPdo_accum,@function
_QMfma_testPdo_accum:
	vmovsd	(%rdi), %xmm0
	vmovsd	(%rsi), %xmm1
	vmovsd	(%rdx), %xmm3
	vmulsd	%xmm1, %xmm0, %xmm2
	vaddsd	%xmm3, %xmm2, %xmm2
	vmulsd	(%rcx), %xmm2, %xmm2
	vaddsd	%xmm2, %xmm0, %xmm0
	vmulsd	%xmm0, %xmm1, %xmm0
	vaddsd	%xmm0, %xmm3, %xmm0
	retq
.Lfunc_end9:
	.size	_QMfma_testPdo_accum, .Lfunc_end9-_QMfma_testPdo_accum

	.globl	_QMfma_testPdo_poly
	.p2align	4
	.type	_QMfma_testPdo_poly,@function
_QMfma_testPdo_poly:
	vmovsd	(%rcx), %xmm0
	vmulsd	(%rsi), %xmm0, %xmm1
	vmulsd	(%rdx), %xmm0, %xmm2
	vaddsd	(%rdi), %xmm1, %xmm1
	vmulsd	%xmm2, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm1, %xmm0
	retq
.Lfunc_end10:
	.size	_QMfma_testPdo_poly, .Lfunc_end10-_QMfma_testPdo_poly

	.globl	_QMfma_testPdo_accum128
	.p2align	4
	.type	_QMfma_testPdo_accum128,@function
_QMfma_testPdo_accum128:
	pushq	%r14
	pushq	%rbx
	subq	$56, %rsp
	vmovaps	(%rdi), %xmm0
	vmovaps	(%rsi), %xmm1
	movq	%rcx, %rbx
	movq	%rdx, %r14
	vmovaps	%xmm0, (%rsp)
	vmovaps	%xmm1, 32(%rsp)
	callq	__multf3@PLT
	vmovaps	(%r14), %xmm1
	vmovaps	%xmm1, 16(%rsp)
	callq	__addtf3@PLT
	vmovaps	(%rbx), %xmm1
	callq	__multf3@PLT
	vmovaps	%xmm0, %xmm1
	vmovaps	(%rsp), %xmm0
	callq	__addtf3@PLT
	vmovaps	%xmm0, %xmm1
	vmovaps	32(%rsp), %xmm0
	callq	__multf3@PLT
	vmovaps	%xmm0, %xmm1
	vmovaps	16(%rsp), %xmm0
	addq	$56, %rsp
	popq	%rbx
	popq	%r14
	jmp	__addtf3@PLT
.Lfunc_end11:
	.size	_QMfma_testPdo_accum128, .Lfunc_end11-_QMfma_testPdo_accum128

	.globl	_QMfma_testPdo_accum4
	.p2align	4
	.type	_QMfma_testPdo_accum4,@function
_QMfma_testPdo_accum4:
	vmovsd	(%rdi), %xmm0
	vmovsd	(%rsi), %xmm1
	vmovsd	(%rdx), %xmm3
	vmovsd	(%rcx), %xmm4
	vmulsd	%xmm1, %xmm0, %xmm2
	vaddsd	%xmm3, %xmm2, %xmm2
	vmulsd	%xmm4, %xmm2, %xmm2
	vaddsd	%xmm2, %xmm0, %xmm2
	vmulsd	%xmm2, %xmm1, %xmm2
	vaddsd	%xmm2, %xmm3, %xmm2
	vmulsd	%xmm2, %xmm4, %xmm2
	vaddsd	%xmm2, %xmm0, %xmm0
	vmulsd	%xmm0, %xmm1, %xmm0
	vaddsd	%xmm0, %xmm3, %xmm0
	retq
.Lfunc_end12:
	.size	_QMfma_testPdo_accum4, .Lfunc_end12-_QMfma_testPdo_accum4

	.globl	_QMfma_testPdo_accum4_128
	.p2align	4
	.type	_QMfma_testPdo_accum4_128,@function
_QMfma_testPdo_accum4_128:
	pushq	%r14
	pushq	%rbx
	subq	$72, %rsp
	vmovaps	(%rdi), %xmm0
	vmovaps	(%rsi), %xmm1
	movq	%rcx, %rbx
	movq	%rdx, %r14
	vmovaps	%xmm0, (%rsp)
	vmovaps	%xmm1, 32(%rsp)
	callq	__multf3@PLT
	vmovaps	(%r14), %xmm1
	vmovaps	%xmm1, 16(%rsp)
	callq	__addtf3@PLT
	vmovaps	(%rbx), %xmm1
	vmovaps	%xmm1, 48(%rsp)
	callq	__multf3@PLT
	vmovaps	%xmm0, %xmm1
	vmovaps	(%rsp), %xmm0
	callq	__addtf3@PLT
	vmovaps	%xmm0, %xmm1
	vmovaps	32(%rsp), %xmm0
	callq	__multf3@PLT
	vmovaps	%xmm0, %xmm1
	vmovaps	16(%rsp), %xmm0
	callq	__addtf3@PLT
	vmovaps	%xmm0, %xmm1
	vmovaps	48(%rsp), %xmm0
	callq	__multf3@PLT
	vmovaps	%xmm0, %xmm1
	vmovaps	(%rsp), %xmm0
	callq	__addtf3@PLT
	vmovaps	%xmm0, %xmm1
	vmovaps	32(%rsp), %xmm0
	callq	__multf3@PLT
	vmovaps	%xmm0, %xmm1
	vmovaps	16(%rsp), %xmm0
	addq	$72, %rsp
	popq	%rbx
	popq	%r14
	jmp	__addtf3@PLT
.Lfunc_end13:
	.size	_QMfma_testPdo_accum4_128, .Lfunc_end13-_QMfma_testPdo_accum4_128

	.ident	"flang version 23.0.0 (git@github.com:tmjbios/llvm-project.git 4dc4abc09453fa8ea2a3d38783261f50f0be8c40)"
	.section	".note.GNU-stack","",@progbits
