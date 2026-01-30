	.file	"The Cpu Module"
	.text
	.globl	do_fma$fma_test_                # -- Begin function do_fma$fma_test_
	.p2align	4
	.type	do_fma$fma_test_,@function
do_fma$fma_test_:                       # @"do_fma$fma_test_"
	.cfi_startproc
# %bb.0:                                # %", bb1"
	vmovsd	(%rsi), %xmm0                   #  fma.f90:9
                                        # xmm0 = mem[0],zero
	vmulsd	(%rdx), %xmm0, %xmm0            #  fma.f90:9
	vaddsd	(%rdi), %xmm0, %xmm0            #  fma.f90:9
	retq                                    #  fma.f90:10
.Lfunc_end0:
	.size	do_fma$fma_test_, .Lfunc_end0-do_fma$fma_test_
	.cfi_endproc
                                        # -- End function
	.globl	do_prod$fma_test_               # -- Begin function do_prod$fma_test_
	.p2align	4
	.type	do_prod$fma_test_,@function
do_prod$fma_test_:                      # @"do_prod$fma_test_"
	.cfi_startproc
# %bb.0:                                # %", bb1"
	vmovsd	(%rdi), %xmm0                   #  fma.f90:16
                                        # xmm0 = mem[0],zero
	vmovsd	(%rdx), %xmm1                   #  fma.f90:16
                                        # xmm1 = mem[0],zero
	vmulsd	(%rsi), %xmm0, %xmm0            #  fma.f90:16
	vmulsd	(%rcx), %xmm1, %xmm1            #  fma.f90:16
	vaddsd	%xmm1, %xmm0, %xmm0             #  fma.f90:16
	retq                                    #  fma.f90:17
.Lfunc_end1:
	.size	do_prod$fma_test_, .Lfunc_end1-do_prod$fma_test_
	.cfi_endproc
                                        # -- End function
	.globl	do_prod2$fma_test_              # -- Begin function do_prod2$fma_test_
	.p2align	4
	.type	do_prod2$fma_test_,@function
do_prod2$fma_test_:                     # @"do_prod2$fma_test_"
	.cfi_startproc
# %bb.0:                                # %", bb1"
	vmovsd	(%rdi), %xmm0                   #  fma.f90:23
                                        # xmm0 = mem[0],zero
	vmovsd	(%rdx), %xmm1                   #  fma.f90:23
                                        # xmm1 = mem[0],zero
	vmulsd	(%rsi), %xmm0, %xmm0            #  fma.f90:23
	vmulsd	(%rcx), %xmm1, %xmm1            #  fma.f90:23
	vaddsd	%xmm1, %xmm0, %xmm0             #  fma.f90:23
	retq                                    #  fma.f90:24
.Lfunc_end2:
	.size	do_prod2$fma_test_, .Lfunc_end2-do_prod2$fma_test_
	.cfi_endproc
                                        # -- End function
	.globl	do_prod3$fma_test_              # -- Begin function do_prod3$fma_test_
	.p2align	4
	.type	do_prod3$fma_test_,@function
do_prod3$fma_test_:                     # @"do_prod3$fma_test_"
	.cfi_startproc
# %bb.0:                                # %", bb1"
	vmovsd	(%rdi), %xmm0                   #  fma.f90:30
                                        # xmm0 = mem[0],zero
	vmovsd	(%rdx), %xmm1                   #  fma.f90:30
                                        # xmm1 = mem[0],zero
	vmulsd	(%rsi), %xmm0, %xmm0            #  fma.f90:30
	vmulsd	(%rcx), %xmm1, %xmm1            #  fma.f90:30
	vaddsd	%xmm1, %xmm0, %xmm0             #  fma.f90:30
	retq                                    #  fma.f90:31
.Lfunc_end3:
	.size	do_prod3$fma_test_, .Lfunc_end3-do_prod3$fma_test_
	.cfi_endproc
                                        # -- End function
	.globl	do_prod4$fma_test_              # -- Begin function do_prod4$fma_test_
	.p2align	4
	.type	do_prod4$fma_test_,@function
do_prod4$fma_test_:                     # @"do_prod4$fma_test_"
	.cfi_startproc
# %bb.0:                                # %", bb1"
	vmovsd	(%rdi), %xmm0                   #  fma.f90:37
                                        # xmm0 = mem[0],zero
	vmovsd	(%rdx), %xmm1                   #  fma.f90:37
                                        # xmm1 = mem[0],zero
	vmulsd	(%rsi), %xmm0, %xmm0            #  fma.f90:37
	vmulsd	(%rcx), %xmm1, %xmm1            #  fma.f90:37
	vaddsd	%xmm1, %xmm0, %xmm0             #  fma.f90:37
	retq                                    #  fma.f90:38
.Lfunc_end4:
	.size	do_prod4$fma_test_, .Lfunc_end4-do_prod4$fma_test_
	.cfi_endproc
                                        # -- End function
	.globl	do_chain$fma_test_              # -- Begin function do_chain$fma_test_
	.p2align	4
	.type	do_chain$fma_test_,@function
do_chain$fma_test_:                     # @"do_chain$fma_test_"
	.cfi_startproc
# %bb.0:                                # %", bb1"
	vmovsd	(%rsi), %xmm1                   #  fma.f90:46
                                        # xmm1 = mem[0],zero
	vmovsd	(%rdx), %xmm0                   #  fma.f90:46
                                        # xmm0 = mem[0],zero
	vmulsd	(%rdi), %xmm1, %xmm2            #  fma.f90:46
	vmulsd	%xmm1, %xmm0, %xmm1             #  fma.f90:46
	vmulsd	(%rcx), %xmm0, %xmm0            #  fma.f90:46
	vaddsd	%xmm2, %xmm1, %xmm1             #  fma.f90:46
	vaddsd	%xmm0, %xmm1, %xmm0             #  fma.f90:46
	retq                                    #  fma.f90:47
.Lfunc_end5:
	.size	do_chain$fma_test_, .Lfunc_end5-do_chain$fma_test_
	.cfi_endproc
                                        # -- End function
	.globl	do_nested$fma_test_             # -- Begin function do_nested$fma_test_
	.p2align	4
	.type	do_nested$fma_test_,@function
do_nested$fma_test_:                    # @"do_nested$fma_test_"
	.cfi_startproc
# %bb.0:                                # %", bb1"
	vmovsd	(%rdi), %xmm0                   #  fma.f90:55
                                        # xmm0 = mem[0],zero
	vmulsd	(%rsi), %xmm0, %xmm1            #  fma.f90:55
	vaddsd	(%rdx), %xmm1, %xmm1            #  fma.f90:55
	vmulsd	(%rcx), %xmm1, %xmm1            #  fma.f90:55
	vaddsd	%xmm1, %xmm0, %xmm0             #  fma.f90:55
	retq                                    #  fma.f90:56
.Lfunc_end6:
	.size	do_nested$fma_test_, .Lfunc_end6-do_nested$fma_test_
	.cfi_endproc
                                        # -- End function
	.globl	do_ring$fma_test_               # -- Begin function do_ring$fma_test_
	.p2align	4
	.type	do_ring$fma_test_,@function
do_ring$fma_test_:                      # @"do_ring$fma_test_"
	.cfi_startproc
# %bb.0:                                # %", bb1"
	vmovsd	(%rdx), %xmm1                   #  fma.f90:64
                                        # xmm1 = mem[0],zero
	vmovsd	(%rsi), %xmm2                   #  fma.f90:64
                                        # xmm2 = mem[0],zero
	vmovsd	(%rdi), %xmm3                   #  fma.f90:64
                                        # xmm3 = mem[0],zero
	vmovsd	(%rcx), %xmm0                   #  fma.f90:64
                                        # xmm0 = mem[0],zero
	vmulsd	%xmm3, %xmm2, %xmm4             #  fma.f90:64
	vmulsd	%xmm2, %xmm1, %xmm2             #  fma.f90:64
	vmulsd	%xmm1, %xmm0, %xmm1             #  fma.f90:64
	vmulsd	%xmm3, %xmm0, %xmm0             #  fma.f90:64
	vaddsd	%xmm4, %xmm2, %xmm2             #  fma.f90:64
	vaddsd	%xmm2, %xmm1, %xmm1             #  fma.f90:64
	vaddsd	%xmm1, %xmm0, %xmm0             #  fma.f90:64
	retq                                    #  fma.f90:65
.Lfunc_end7:
	.size	do_ring$fma_test_, .Lfunc_end7-do_ring$fma_test_
	.cfi_endproc
                                        # -- End function
	.globl	do_cross$fma_test_              # -- Begin function do_cross$fma_test_
	.p2align	4
	.type	do_cross$fma_test_,@function
do_cross$fma_test_:                     # @"do_cross$fma_test_"
	.cfi_startproc
# %bb.0:                                # %", bb1"
	vmovsd	(%rcx), %xmm0                   #  fma.f90:73
                                        # xmm0 = mem[0],zero
	vmovsd	(%rdx), %xmm1                   #  fma.f90:73
                                        # xmm1 = mem[0],zero
	vmovsd	(%rsi), %xmm2                   #  fma.f90:73
                                        # xmm2 = mem[0],zero
	vmovsd	(%rdi), %xmm3                   #  fma.f90:73
                                        # xmm3 = mem[0],zero
	vmulsd	%xmm1, %xmm0, %xmm5             #  fma.f90:73
	vmulsd	%xmm3, %xmm2, %xmm4             #  fma.f90:73
	vmulsd	%xmm3, %xmm1, %xmm1             #  fma.f90:73
	vmulsd	%xmm2, %xmm0, %xmm0             #  fma.f90:73
	vmulsd	%xmm4, %xmm5, %xmm4             #  fma.f90:73
	vaddsd	%xmm4, %xmm1, %xmm1             #  fma.f90:73
	vaddsd	%xmm1, %xmm0, %xmm0             #  fma.f90:73
	retq                                    #  fma.f90:74
.Lfunc_end8:
	.size	do_cross$fma_test_, .Lfunc_end8-do_cross$fma_test_
	.cfi_endproc
                                        # -- End function
	.globl	do_accum$fma_test_              # -- Begin function do_accum$fma_test_
	.p2align	4
	.type	do_accum$fma_test_,@function
do_accum$fma_test_:                     # @"do_accum$fma_test_"
	.cfi_startproc
# %bb.0:                                # %", bb1"
	vmovsd	(%rsi), %xmm1                   #  fma.f90:82
                                        # xmm1 = mem[0],zero
	vmovsd	(%rdi), %xmm2                   #  fma.f90:82
                                        # xmm2 = mem[0],zero
	vmovsd	(%rdx), %xmm0                   #  fma.f90:82
                                        # xmm0 = mem[0],zero
	vmulsd	%xmm2, %xmm1, %xmm3             #  fma.f90:82
	vaddsd	%xmm3, %xmm0, %xmm3             #  fma.f90:82
	vmulsd	(%rcx), %xmm3, %xmm3            #  fma.f90:83
	vaddsd	%xmm3, %xmm2, %xmm2             #  fma.f90:83
	vmulsd	%xmm2, %xmm1, %xmm1             #  fma.f90:84
	vaddsd	%xmm1, %xmm0, %xmm0             #  fma.f90:84
	retq                                    #  fma.f90:85
.Lfunc_end9:
	.size	do_accum$fma_test_, .Lfunc_end9-do_accum$fma_test_
	.cfi_endproc
                                        # -- End function
	.globl	do_poly$fma_test_               # -- Begin function do_poly$fma_test_
	.p2align	4
	.type	do_poly$fma_test_,@function
do_poly$fma_test_:                      # @"do_poly$fma_test_"
	.cfi_startproc
# %bb.0:                                # %", bb1"
	vmovsd	(%rcx), %xmm0                   #  fma.f90:93
                                        # xmm0 = mem[0],zero
	vmulsd	(%rsi), %xmm0, %xmm1            #  fma.f90:93
	vmulsd	(%rdx), %xmm0, %xmm2            #  fma.f90:93
	vaddsd	(%rdi), %xmm1, %xmm1            #  fma.f90:93
	vmulsd	%xmm2, %xmm0, %xmm0             #  fma.f90:93
	vaddsd	%xmm0, %xmm1, %xmm0             #  fma.f90:93
	retq                                    #  fma.f90:94
.Lfunc_end10:
	.size	do_poly$fma_test_, .Lfunc_end10-do_poly$fma_test_
	.cfi_endproc
                                        # -- End function
	.globl	do_accum128$fma_test_           # -- Begin function do_accum128$fma_test_
	.p2align	4
	.type	do_accum128$fma_test_,@function
do_accum128$fma_test_:                  # @"do_accum128$fma_test_"
	.cfi_startproc
# %bb.0:                                # %", bb1"
	pushq	%rbx
	.cfi_def_cfa_offset 16
	subq	$48, %rsp
	.cfi_def_cfa_offset 64
	.cfi_offset %rbx, -16
	vmovups	(%rdx), %xmm0                   #  fma.f90:101
	vmovups	(%rsi), %xmm1                   #  fma.f90:101
	movq	%rcx, %rbx
	vmovaps	%xmm0, 32(%rsp)                 # 16-byte Spill
	vmovups	(%rdi), %xmm0                   #  fma.f90:101
	vmovaps	%xmm1, 16(%rsp)                 # 16-byte Spill
	vmovaps	%xmm0, (%rsp)                   # 16-byte Spill
	callq	__craymath_qmul@PLT             #  fma.f90:101
	vmovaps	32(%rsp), %xmm1                 # 16-byte Reload
	callq	__craymath_qadd@PLT             #  fma.f90:101
	vmovups	(%rbx), %xmm1                   #  fma.f90:102
	callq	__craymath_qmul@PLT             #  fma.f90:102
	vmovaps	(%rsp), %xmm1                   # 16-byte Reload
	callq	__craymath_qadd@PLT             #  fma.f90:102
	vmovaps	16(%rsp), %xmm1                 # 16-byte Reload
	callq	__craymath_qmul@PLT             #  fma.f90:103
	vmovaps	32(%rsp), %xmm1                 # 16-byte Reload
	addq	$48, %rsp                       #  fma.f90:103
	.cfi_def_cfa_offset 16                  #  fma.f90:103
	popq	%rbx                            #  fma.f90:103
	.cfi_def_cfa_offset 8                   #  fma.f90:103
	jmp	__craymath_qadd@PLT             #  fma.f90:103
                                        # TAILCALL
.Lfunc_end11:
	.size	do_accum128$fma_test_, .Lfunc_end11-do_accum128$fma_test_
	.cfi_endproc
                                        # -- End function
	.globl	do_accum4$fma_test_             # -- Begin function do_accum4$fma_test_
	.p2align	4
	.type	do_accum4$fma_test_,@function
do_accum4$fma_test_:                    # @"do_accum4$fma_test_"
	.cfi_startproc
# %bb.0:                                # %", bb1"
	vmovsd	(%rsi), %xmm1                   #  fma.f90:111
                                        # xmm1 = mem[0],zero
	vmovsd	(%rdi), %xmm2                   #  fma.f90:111
                                        # xmm2 = mem[0],zero
	vmovsd	(%rdx), %xmm0                   #  fma.f90:111
                                        # xmm0 = mem[0],zero
	vmovsd	(%rcx), %xmm4                   #  fma.f90:112
                                        # xmm4 = mem[0],zero
	vmulsd	%xmm2, %xmm1, %xmm3             #  fma.f90:111
	vaddsd	%xmm3, %xmm0, %xmm3             #  fma.f90:111
	vmulsd	%xmm3, %xmm4, %xmm3             #  fma.f90:112
	vaddsd	%xmm3, %xmm2, %xmm3             #  fma.f90:112
	vmulsd	%xmm3, %xmm1, %xmm3             #  fma.f90:113
	vaddsd	%xmm3, %xmm0, %xmm3             #  fma.f90:113
	vmulsd	%xmm3, %xmm4, %xmm3             #  fma.f90:114
	vaddsd	%xmm3, %xmm2, %xmm2             #  fma.f90:114
	vmulsd	%xmm2, %xmm1, %xmm1             #  fma.f90:115
	vaddsd	%xmm1, %xmm0, %xmm0             #  fma.f90:115
	retq                                    #  fma.f90:116
.Lfunc_end12:
	.size	do_accum4$fma_test_, .Lfunc_end12-do_accum4$fma_test_
	.cfi_endproc
                                        # -- End function
	.globl	do_accum4_128$fma_test_         # -- Begin function do_accum4_128$fma_test_
	.p2align	4
	.type	do_accum4_128$fma_test_,@function
do_accum4_128$fma_test_:                # @"do_accum4_128$fma_test_"
	.cfi_startproc
# %bb.0:                                # %", bb1"
	pushq	%rbx
	.cfi_def_cfa_offset 16
	subq	$64, %rsp
	.cfi_def_cfa_offset 80
	.cfi_offset %rbx, -16
	vmovups	(%rdx), %xmm0                   #  fma.f90:123
	vmovups	(%rsi), %xmm1                   #  fma.f90:123
	movq	%rcx, %rbx
	vmovaps	%xmm0, 48(%rsp)                 # 16-byte Spill
	vmovups	(%rdi), %xmm0                   #  fma.f90:123
	vmovaps	%xmm1, 32(%rsp)                 # 16-byte Spill
	vmovaps	%xmm0, 16(%rsp)                 # 16-byte Spill
	callq	__craymath_qmul@PLT             #  fma.f90:123
	vmovaps	48(%rsp), %xmm1                 # 16-byte Reload
	callq	__craymath_qadd@PLT             #  fma.f90:123
	vmovups	(%rbx), %xmm1                   #  fma.f90:124
	vmovaps	%xmm1, (%rsp)                   # 16-byte Spill
	callq	__craymath_qmul@PLT             #  fma.f90:124
	vmovaps	16(%rsp), %xmm1                 # 16-byte Reload
	callq	__craymath_qadd@PLT             #  fma.f90:124
	vmovaps	32(%rsp), %xmm1                 # 16-byte Reload
	callq	__craymath_qmul@PLT             #  fma.f90:125
	vmovaps	48(%rsp), %xmm1                 # 16-byte Reload
	callq	__craymath_qadd@PLT             #  fma.f90:125
	vmovaps	(%rsp), %xmm1                   # 16-byte Reload
	callq	__craymath_qmul@PLT             #  fma.f90:126
	vmovaps	16(%rsp), %xmm1                 # 16-byte Reload
	callq	__craymath_qadd@PLT             #  fma.f90:126
	vmovaps	32(%rsp), %xmm1                 # 16-byte Reload
	callq	__craymath_qmul@PLT             #  fma.f90:127
	vmovaps	48(%rsp), %xmm1                 # 16-byte Reload
	addq	$64, %rsp                       #  fma.f90:127
	.cfi_def_cfa_offset 16                  #  fma.f90:127
	popq	%rbx                            #  fma.f90:127
	.cfi_def_cfa_offset 8                   #  fma.f90:127
	jmp	__craymath_qadd@PLT             #  fma.f90:127
                                        # TAILCALL
.Lfunc_end13:
	.size	do_accum4_128$fma_test_, .Lfunc_end13-do_accum4_128$fma_test_
	.cfi_endproc
                                        # -- End function
	.globl	fma_test_                       # -- Begin function fma_test_
	.p2align	4
	.type	fma_test_,@function
fma_test_:                              # @fma_test_
	.cfi_startproc
# %bb.0:                                # %", bb1"
	retq                                    #  fma.f90:130
.Lfunc_end14:
	.size	fma_test_, .Lfunc_end14-fma_test_
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
