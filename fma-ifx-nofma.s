	.file	"fma.f90"
	.text
	.globl	fma_test._
	.p2align	4
	.type	fma_test._,@function
fma_test._:
	.cfi_startproc
	retq
.Lfunc_end0:
	.size	fma_test._, .Lfunc_end0-fma_test._
	.cfi_endproc

	.globl	fma_test_mp_do_fma_
	.p2align	4
	.type	fma_test_mp_do_fma_,@function
fma_test_mp_do_fma_:
	.cfi_startproc
	vmovsd	(%rdx), %xmm0
	vmulsd	(%rsi), %xmm0, %xmm0
	vaddsd	(%rdi), %xmm0, %xmm0
	retq
.Lfunc_end1:
	.size	fma_test_mp_do_fma_, .Lfunc_end1-fma_test_mp_do_fma_
	.cfi_endproc

	.globl	fma_test_mp_do_prod_
	.p2align	4
	.type	fma_test_mp_do_prod_,@function
fma_test_mp_do_prod_:
	.cfi_startproc
	vmovsd	(%rsi), %xmm0
	vmulsd	(%rdi), %xmm0, %xmm0
	vmovsd	(%rcx), %xmm1
	vmulsd	(%rdx), %xmm1, %xmm1
	vaddsd	%xmm0, %xmm1, %xmm0
	retq
.Lfunc_end2:
	.size	fma_test_mp_do_prod_, .Lfunc_end2-fma_test_mp_do_prod_
	.cfi_endproc

	.globl	fma_test_mp_do_prod2_
	.p2align	4
	.type	fma_test_mp_do_prod2_,@function
fma_test_mp_do_prod2_:
	.cfi_startproc
	vmovsd	(%rsi), %xmm0
	vmulsd	(%rdi), %xmm0, %xmm0
	vmovsd	(%rcx), %xmm1
	vmulsd	(%rdx), %xmm1, %xmm1
	vaddsd	%xmm0, %xmm1, %xmm0
	retq
.Lfunc_end3:
	.size	fma_test_mp_do_prod2_, .Lfunc_end3-fma_test_mp_do_prod2_
	.cfi_endproc

	.globl	fma_test_mp_do_prod3_
	.p2align	4
	.type	fma_test_mp_do_prod3_,@function
fma_test_mp_do_prod3_:
	.cfi_startproc
	vmovsd	(%rsi), %xmm0
	vmulsd	(%rdi), %xmm0, %xmm0
	vmovsd	(%rcx), %xmm1
	vmulsd	(%rdx), %xmm1, %xmm1
	vaddsd	%xmm0, %xmm1, %xmm0
	retq
.Lfunc_end4:
	.size	fma_test_mp_do_prod3_, .Lfunc_end4-fma_test_mp_do_prod3_
	.cfi_endproc

	.globl	fma_test_mp_do_prod4_
	.p2align	4
	.type	fma_test_mp_do_prod4_,@function
fma_test_mp_do_prod4_:
	.cfi_startproc
	vmovsd	(%rsi), %xmm0
	vmulsd	(%rdi), %xmm0, %xmm0
	vmovsd	(%rcx), %xmm1
	vmulsd	(%rdx), %xmm1, %xmm1
	vaddsd	%xmm0, %xmm1, %xmm0
	retq
.Lfunc_end5:
	.size	fma_test_mp_do_prod4_, .Lfunc_end5-fma_test_mp_do_prod4_
	.cfi_endproc

	.globl	fma_test_mp_do_chain_
	.p2align	4
	.type	fma_test_mp_do_chain_,@function
fma_test_mp_do_chain_:
	.cfi_startproc
	vmovsd	(%rdx), %xmm0
	vaddsd	(%rdi), %xmm0, %xmm1
	vmulsd	(%rsi), %xmm1, %xmm1
	vmulsd	(%rcx), %xmm0, %xmm0
	vaddsd	%xmm0, %xmm1, %xmm0
	retq
.Lfunc_end6:
	.size	fma_test_mp_do_chain_, .Lfunc_end6-fma_test_mp_do_chain_
	.cfi_endproc

	.globl	fma_test_mp_do_nested_
	.p2align	4
	.type	fma_test_mp_do_nested_,@function
fma_test_mp_do_nested_:
	.cfi_startproc
	vmovsd	(%rdi), %xmm0
	vmulsd	(%rsi), %xmm0, %xmm1
	vaddsd	(%rdx), %xmm1, %xmm1
	vmulsd	(%rcx), %xmm1, %xmm1
	vaddsd	%xmm0, %xmm1, %xmm0
	retq
.Lfunc_end7:
	.size	fma_test_mp_do_nested_, .Lfunc_end7-fma_test_mp_do_nested_
	.cfi_endproc

	.globl	fma_test_mp_do_ring_
	.p2align	4
	.type	fma_test_mp_do_ring_,@function
fma_test_mp_do_ring_:
	.cfi_startproc
	vmovsd	(%rdx), %xmm0
	vaddsd	(%rdi), %xmm0, %xmm0
	vmovsd	(%rcx), %xmm1
	vaddsd	(%rsi), %xmm1, %xmm1
	vmulsd	%xmm0, %xmm1, %xmm0
	retq
.Lfunc_end8:
	.size	fma_test_mp_do_ring_, .Lfunc_end8-fma_test_mp_do_ring_
	.cfi_endproc

	.globl	fma_test_mp_do_cross_
	.p2align	4
	.type	fma_test_mp_do_cross_,@function
fma_test_mp_do_cross_:
	.cfi_startproc
	vmovsd	(%rdx), %xmm0
	vmulsd	(%rdi), %xmm0, %xmm0
	vmovsd	(%rsi), %xmm1
	vmulsd	%xmm1, %xmm0, %xmm2
	vaddsd	%xmm1, %xmm2, %xmm1
	vmulsd	(%rcx), %xmm1, %xmm1
	vaddsd	%xmm0, %xmm1, %xmm0
	retq
.Lfunc_end9:
	.size	fma_test_mp_do_cross_, .Lfunc_end9-fma_test_mp_do_cross_
	.cfi_endproc

	.globl	fma_test_mp_do_accum_
	.p2align	4
	.type	fma_test_mp_do_accum_,@function
fma_test_mp_do_accum_:
	.cfi_startproc
	vmovsd	(%rdi), %xmm0
	vmovsd	(%rsi), %xmm1
	vmulsd	%xmm0, %xmm1, %xmm2
	vmovsd	(%rdx), %xmm3
	vaddsd	%xmm3, %xmm2, %xmm2
	vmulsd	(%rcx), %xmm2, %xmm2
	vaddsd	%xmm0, %xmm2, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vaddsd	%xmm3, %xmm0, %xmm0
	retq
.Lfunc_end10:
	.size	fma_test_mp_do_accum_, .Lfunc_end10-fma_test_mp_do_accum_
	.cfi_endproc

	.globl	fma_test_mp_do_poly_
	.p2align	4
	.type	fma_test_mp_do_poly_,@function
fma_test_mp_do_poly_:
	.cfi_startproc
	vmovsd	(%rcx), %xmm0
	vmulsd	(%rdx), %xmm0, %xmm1
	vaddsd	(%rsi), %xmm1, %xmm1
	vmulsd	%xmm0, %xmm1, %xmm0
	vaddsd	(%rdi), %xmm0, %xmm0
	retq
.Lfunc_end11:
	.size	fma_test_mp_do_poly_, .Lfunc_end11-fma_test_mp_do_poly_
	.cfi_endproc

	.globl	fma_test_mp_do_accum128_
	.p2align	4
	.type	fma_test_mp_do_accum128_,@function
fma_test_mp_do_accum128_:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	pushq	%r14
	.cfi_def_cfa_offset 24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	subq	$336, %rsp
	.cfi_def_cfa_offset 368
	.cfi_offset %rbx, -32
	.cfi_offset %r14, -24
	.cfi_offset %r15, -16
	movq	%r8, %r14
	movq	%rcx, %r15
	movq	%rdi, %rbx
	vmovups	(%rsi), %xmm1
	vmovaps	%xmm1, (%rsp)
	vmovups	(%rdx), %xmm0
	vmovaps	%xmm0, 32(%rsp)
	vmovaps	%xmm1, 304(%rsp)
	vmovaps	%xmm0, 288(%rsp)
	leaq	320(%rsp), %rdi
	leaq	304(%rsp), %rsi
	leaq	288(%rsp), %rdx
	callq	__mulq@PLT
	vmovaps	320(%rsp), %xmm0
	vmovups	(%r15), %xmm1
	vmovaps	%xmm1, 16(%rsp)
	vmovaps	%xmm0, 256(%rsp)
	vmovaps	%xmm1, 240(%rsp)
	leaq	272(%rsp), %rdi
	leaq	256(%rsp), %rsi
	leaq	240(%rsp), %rdx
	callq	__addq@PLT
	vmovaps	272(%rsp), %xmm0
	vmovups	(%r14), %xmm1
	vmovaps	%xmm0, 208(%rsp)
	vmovaps	%xmm1, 192(%rsp)
	leaq	224(%rsp), %rdi
	leaq	208(%rsp), %rsi
	leaq	192(%rsp), %rdx
	callq	__mulq@PLT
	vmovaps	224(%rsp), %xmm0
	vmovaps	%xmm0, 160(%rsp)
	vmovaps	(%rsp), %xmm0
	vmovaps	%xmm0, 144(%rsp)
	leaq	176(%rsp), %rdi
	leaq	160(%rsp), %rsi
	leaq	144(%rsp), %rdx
	callq	__addq@PLT
	vmovaps	176(%rsp), %xmm0
	vmovaps	%xmm0, 112(%rsp)
	vmovaps	32(%rsp), %xmm0
	vmovaps	%xmm0, 96(%rsp)
	leaq	128(%rsp), %rdi
	leaq	112(%rsp), %rsi
	leaq	96(%rsp), %rdx
	callq	__mulq@PLT
	vmovaps	128(%rsp), %xmm0
	vmovaps	%xmm0, 64(%rsp)
	vmovaps	16(%rsp), %xmm0
	vmovaps	%xmm0, 48(%rsp)
	leaq	80(%rsp), %rdi
	leaq	64(%rsp), %rsi
	leaq	48(%rsp), %rdx
	callq	__addq@PLT
	vmovaps	80(%rsp), %xmm0
	vmovups	%xmm0, (%rbx)
	addq	$336, %rsp
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end12:
	.size	fma_test_mp_do_accum128_, .Lfunc_end12-fma_test_mp_do_accum128_
	.cfi_endproc

	.globl	fma_test_mp_do_accum4_
	.p2align	4
	.type	fma_test_mp_do_accum4_,@function
fma_test_mp_do_accum4_:
	.cfi_startproc
	vmovsd	(%rdi), %xmm0
	vmovsd	(%rsi), %xmm1
	vmulsd	%xmm0, %xmm1, %xmm2
	vmovsd	(%rdx), %xmm3
	vaddsd	%xmm3, %xmm2, %xmm2
	vmovsd	(%rcx), %xmm4
	vmulsd	%xmm4, %xmm2, %xmm2
	vaddsd	%xmm0, %xmm2, %xmm2
	vmulsd	%xmm1, %xmm2, %xmm2
	vaddsd	%xmm3, %xmm2, %xmm2
	vmulsd	%xmm4, %xmm2, %xmm2
	vaddsd	%xmm0, %xmm2, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vaddsd	%xmm3, %xmm0, %xmm0
	retq
.Lfunc_end13:
	.size	fma_test_mp_do_accum4_, .Lfunc_end13-fma_test_mp_do_accum4_
	.cfi_endproc

	.globl	fma_test_mp_do_accum4_128_
	.p2align	4
	.type	fma_test_mp_do_accum4_128_,@function
fma_test_mp_do_accum4_128_:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	pushq	%r14
	.cfi_def_cfa_offset 24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	subq	$544, %rsp
	.cfi_def_cfa_offset 576
	.cfi_offset %rbx, -32
	.cfi_offset %r14, -24
	.cfi_offset %r15, -16
	movq	%r8, %r14
	movq	%rcx, %r15
	movq	%rdi, %rbx
	vmovups	(%rsi), %xmm1
	vmovaps	%xmm1, (%rsp)
	vmovups	(%rdx), %xmm0
	vmovaps	%xmm0, 32(%rsp)
	vmovaps	%xmm1, 512(%rsp)
	vmovaps	%xmm0, 496(%rsp)
	leaq	528(%rsp), %rdi
	leaq	512(%rsp), %rsi
	leaq	496(%rsp), %rdx
	callq	__mulq@PLT
	vmovaps	528(%rsp), %xmm0
	vmovups	(%r15), %xmm1
	vmovaps	%xmm1, 16(%rsp)
	vmovaps	%xmm0, 464(%rsp)
	vmovaps	%xmm1, 448(%rsp)
	leaq	480(%rsp), %rdi
	leaq	464(%rsp), %rsi
	leaq	448(%rsp), %rdx
	callq	__addq@PLT
	vmovaps	480(%rsp), %xmm0
	vmovups	(%r14), %xmm1
	vmovaps	%xmm1, 48(%rsp)
	vmovaps	%xmm0, 416(%rsp)
	vmovaps	%xmm1, 400(%rsp)
	leaq	432(%rsp), %rdi
	leaq	416(%rsp), %rsi
	leaq	400(%rsp), %rdx
	callq	__mulq@PLT
	vmovaps	432(%rsp), %xmm0
	vmovaps	%xmm0, 368(%rsp)
	vmovaps	(%rsp), %xmm0
	vmovaps	%xmm0, 352(%rsp)
	leaq	384(%rsp), %rdi
	leaq	368(%rsp), %rsi
	leaq	352(%rsp), %rdx
	callq	__addq@PLT
	vmovaps	384(%rsp), %xmm0
	vmovaps	%xmm0, 320(%rsp)
	vmovaps	32(%rsp), %xmm0
	vmovaps	%xmm0, 304(%rsp)
	leaq	336(%rsp), %rdi
	leaq	320(%rsp), %rsi
	leaq	304(%rsp), %rdx
	callq	__mulq@PLT
	vmovaps	336(%rsp), %xmm0
	vmovaps	%xmm0, 272(%rsp)
	vmovaps	16(%rsp), %xmm0
	vmovaps	%xmm0, 256(%rsp)
	leaq	288(%rsp), %rdi
	leaq	272(%rsp), %rsi
	leaq	256(%rsp), %rdx
	callq	__addq@PLT
	vmovaps	288(%rsp), %xmm0
	vmovaps	%xmm0, 224(%rsp)
	vmovaps	48(%rsp), %xmm0
	vmovaps	%xmm0, 208(%rsp)
	leaq	240(%rsp), %rdi
	leaq	224(%rsp), %rsi
	leaq	208(%rsp), %rdx
	callq	__mulq@PLT
	vmovaps	240(%rsp), %xmm0
	vmovaps	%xmm0, 176(%rsp)
	vmovaps	(%rsp), %xmm0
	vmovaps	%xmm0, 160(%rsp)
	leaq	192(%rsp), %rdi
	leaq	176(%rsp), %rsi
	leaq	160(%rsp), %rdx
	callq	__addq@PLT
	vmovaps	192(%rsp), %xmm0
	vmovaps	%xmm0, 128(%rsp)
	vmovaps	32(%rsp), %xmm0
	vmovaps	%xmm0, 112(%rsp)
	leaq	144(%rsp), %rdi
	leaq	128(%rsp), %rsi
	leaq	112(%rsp), %rdx
	callq	__mulq@PLT
	vmovaps	144(%rsp), %xmm0
	vmovaps	%xmm0, 80(%rsp)
	vmovaps	16(%rsp), %xmm0
	vmovaps	%xmm0, 64(%rsp)
	leaq	96(%rsp), %rdi
	leaq	80(%rsp), %rsi
	leaq	64(%rsp), %rdx
	callq	__addq@PLT
	vmovaps	96(%rsp), %xmm0
	vmovups	%xmm0, (%rbx)
	addq	$544, %rsp
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end14:
	.size	fma_test_mp_do_accum4_128_, .Lfunc_end14-fma_test_mp_do_accum4_128_
	.cfi_endproc

	.section	".note.GNU-stack","",@progbits
