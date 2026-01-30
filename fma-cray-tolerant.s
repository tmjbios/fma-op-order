	.file	"The Cpu Module"
	.text
	.globl	do_fma$fma_test_                # -- Begin function do_fma$fma_test_
	.p2align	4
	.type	do_fma$fma_test_,@function
do_fma$fma_test_:                       # @"do_fma$fma_test_"
	.cfi_startproc
# %bb.0:                                # %", bb1"
	vmovsd	(%rsi), %xmm1                   #  fma.f90:10
                                        # xmm1 = mem[0],zero
	vmovsd	(%rdx), %xmm0                   #  fma.f90:10
                                        # xmm0 = mem[0],zero
	vfmadd213sd	(%rdi), %xmm1, %xmm0    #  fma.f90:10
                                        # xmm0 = (xmm1 * xmm0) + mem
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
	vmovsd	(%rdi), %xmm0                   #  fma.f90:17
                                        # xmm0 = mem[0],zero
	vmovsd	(%rdx), %xmm1                   #  fma.f90:17
                                        # xmm1 = mem[0],zero
	vmulsd	(%rsi), %xmm0, %xmm0            #  fma.f90:17
	vfmadd231sd	(%rcx), %xmm1, %xmm0    #  fma.f90:17
                                        # xmm0 = (xmm1 * mem) + xmm0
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
	vmovsd	(%rdi), %xmm0                   #  fma.f90:24
                                        # xmm0 = mem[0],zero
	vmovsd	(%rdx), %xmm1                   #  fma.f90:24
                                        # xmm1 = mem[0],zero
	vmulsd	(%rsi), %xmm0, %xmm0            #  fma.f90:24
	vfmadd231sd	(%rcx), %xmm1, %xmm0    #  fma.f90:24
                                        # xmm0 = (xmm1 * mem) + xmm0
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
	vmovsd	(%rdi), %xmm0                   #  fma.f90:31
                                        # xmm0 = mem[0],zero
	vmovsd	(%rdx), %xmm1                   #  fma.f90:31
                                        # xmm1 = mem[0],zero
	vmulsd	(%rsi), %xmm0, %xmm0            #  fma.f90:31
	vfmadd231sd	(%rcx), %xmm1, %xmm0    #  fma.f90:31
                                        # xmm0 = (xmm1 * mem) + xmm0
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
	vmovsd	(%rdi), %xmm0                   #  fma.f90:38
                                        # xmm0 = mem[0],zero
	vmovsd	(%rdx), %xmm1                   #  fma.f90:38
                                        # xmm1 = mem[0],zero
	vmulsd	(%rsi), %xmm0, %xmm0            #  fma.f90:38
	vfmadd231sd	(%rcx), %xmm1, %xmm0    #  fma.f90:38
                                        # xmm0 = (xmm1 * mem) + xmm0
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
	vmovsd	(%rsi), %xmm1                   #  fma.f90:47
                                        # xmm1 = mem[0],zero
	vaddsd	(%rcx), %xmm1, %xmm0            #  fma.f90:47
	vmulsd	(%rdx), %xmm0, %xmm0            #  fma.f90:47
	vfmadd231sd	(%rdi), %xmm1, %xmm0    #  fma.f90:47
                                        # xmm0 = (xmm1 * mem) + xmm0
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
	vmovsd	(%rdi), %xmm1                   #  fma.f90:56
                                        # xmm1 = mem[0],zero
	vmovsd	(%rsi), %xmm0                   #  fma.f90:56
                                        # xmm0 = mem[0],zero
	vfmadd213sd	(%rdx), %xmm1, %xmm0    #  fma.f90:56
                                        # xmm0 = (xmm1 * xmm0) + mem
	vfmadd132sd	(%rcx), %xmm1, %xmm0    #  fma.f90:56
                                        # xmm0 = (xmm0 * mem) + xmm1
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
	vmovsd	(%rdi), %xmm0                   #  fma.f90:65
                                        # xmm0 = mem[0],zero
	vmovsd	(%rcx), %xmm1                   #  fma.f90:65
                                        # xmm1 = mem[0],zero
	vaddsd	(%rdx), %xmm0, %xmm0            #  fma.f90:65
	vaddsd	(%rsi), %xmm1, %xmm1            #  fma.f90:65
	vmulsd	%xmm1, %xmm0, %xmm0             #  fma.f90:65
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
	vmovsd	(%rdx), %xmm1                   #  fma.f90:74
                                        # xmm1 = mem[0],zero
	vmovsd	(%rcx), %xmm0                   #  fma.f90:74
                                        # xmm0 = mem[0],zero
	vmovsd	(%rsi), %xmm3                   #  fma.f90:74
                                        # xmm3 = mem[0],zero
	vmovsd	(%rdi), %xmm2                   #  fma.f90:74
                                        # xmm2 = mem[0],zero
	vmulsd	%xmm0, %xmm1, %xmm5             #  fma.f90:74
	vmulsd	%xmm3, %xmm0, %xmm0             #  fma.f90:74
	vmulsd	%xmm3, %xmm2, %xmm4             #  fma.f90:74
	vfmadd231sd	%xmm1, %xmm2, %xmm0     #  fma.f90:74
                                        # xmm0 = (xmm2 * xmm1) + xmm0
	vfmadd231sd	%xmm5, %xmm4, %xmm0     #  fma.f90:74
                                        # xmm0 = (xmm4 * xmm5) + xmm0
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
	vmovsd	(%rsi), %xmm2                   #  fma.f90:85
                                        # xmm2 = mem[0],zero
	vmovsd	(%rdx), %xmm1                   #  fma.f90:85
                                        # xmm1 = mem[0],zero
	vmovsd	(%rdi), %xmm3                   #  fma.f90:85
                                        # xmm3 = mem[0],zero
	vmovapd	%xmm2, %xmm0                    #  fma.f90:85
	vfmadd213sd	%xmm1, %xmm3, %xmm0     #  fma.f90:85
                                        # xmm0 = (xmm3 * xmm0) + xmm1
	vfmadd132sd	(%rcx), %xmm3, %xmm0    #  fma.f90:85
                                        # xmm0 = (xmm0 * mem) + xmm3
	vfmadd213sd	%xmm1, %xmm2, %xmm0     #  fma.f90:85
                                        # xmm0 = (xmm2 * xmm0) + xmm1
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
	vmovsd	(%rcx), %xmm1                   #  fma.f90:94
                                        # xmm1 = mem[0],zero
	vmovsd	(%rdx), %xmm0                   #  fma.f90:94
                                        # xmm0 = mem[0],zero
	vfmadd213sd	(%rsi), %xmm1, %xmm0    #  fma.f90:94
                                        # xmm0 = (xmm1 * xmm0) + mem
	vfmadd213sd	(%rdi), %xmm1, %xmm0    #  fma.f90:94
                                        # xmm0 = (xmm1 * xmm0) + mem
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
	vmovups	(%rdx), %xmm0                   #  fma.f90:104
	vmovups	(%rsi), %xmm1                   #  fma.f90:104
	movq	%rcx, %rbx
	vmovaps	%xmm0, 32(%rsp)                 # 16-byte Spill
	vmovups	(%rdi), %xmm0                   #  fma.f90:104
	vmovaps	%xmm1, 16(%rsp)                 # 16-byte Spill
	vmovaps	%xmm0, (%rsp)                   # 16-byte Spill
	callq	__craymath_qmul@PLT             #  fma.f90:104
	vmovaps	32(%rsp), %xmm1                 # 16-byte Reload
	callq	__craymath_qadd@PLT             #  fma.f90:104
	vmovups	(%rbx), %xmm1                   #  fma.f90:104
	callq	__craymath_qmul@PLT             #  fma.f90:104
	vmovaps	(%rsp), %xmm1                   # 16-byte Reload
	callq	__craymath_qadd@PLT             #  fma.f90:104
	vmovaps	16(%rsp), %xmm1                 # 16-byte Reload
	callq	__craymath_qmul@PLT             #  fma.f90:104
	vmovaps	32(%rsp), %xmm1                 # 16-byte Reload
	addq	$48, %rsp                       #  fma.f90:104
	.cfi_def_cfa_offset 16                  #  fma.f90:104
	popq	%rbx                            #  fma.f90:104
	.cfi_def_cfa_offset 8                   #  fma.f90:104
	jmp	__craymath_qadd@PLT             #  fma.f90:104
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
	vmovsd	(%rsi), %xmm3                   #  fma.f90:116
                                        # xmm3 = mem[0],zero
	vmovsd	(%rdx), %xmm2                   #  fma.f90:116
                                        # xmm2 = mem[0],zero
	vmovsd	(%rdi), %xmm4                   #  fma.f90:116
                                        # xmm4 = mem[0],zero
	vmovsd	(%rcx), %xmm1                   #  fma.f90:116
                                        # xmm1 = mem[0],zero
	vmovapd	%xmm3, %xmm0                    #  fma.f90:116
	vfmadd213sd	%xmm2, %xmm4, %xmm0     #  fma.f90:116
                                        # xmm0 = (xmm4 * xmm0) + xmm2
	vfmadd213sd	%xmm4, %xmm1, %xmm0     #  fma.f90:116
                                        # xmm0 = (xmm1 * xmm0) + xmm4
	vfmadd213sd	%xmm2, %xmm3, %xmm0     #  fma.f90:116
                                        # xmm0 = (xmm3 * xmm0) + xmm2
	vfmadd213sd	%xmm4, %xmm1, %xmm0     #  fma.f90:116
                                        # xmm0 = (xmm1 * xmm0) + xmm4
	vfmadd213sd	%xmm2, %xmm3, %xmm0     #  fma.f90:116
                                        # xmm0 = (xmm3 * xmm0) + xmm2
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
	subq	$72, %rsp
	.cfi_def_cfa_offset 80
	vmovups	(%rcx), %xmm0                   #  fma.f90:128
	vmovups	(%rsi), %xmm1                   #  fma.f90:128
	vmovaps	%xmm0, (%rsp)                   # 16-byte Spill
	vmovups	(%rdx), %xmm0                   #  fma.f90:128
	vmovaps	%xmm0, 48(%rsp)                 # 16-byte Spill
	vmovups	(%rdi), %xmm0                   #  fma.f90:128
	vmovaps	%xmm1, 32(%rsp)                 # 16-byte Spill
	vmovaps	%xmm0, 16(%rsp)                 # 16-byte Spill
	callq	__craymath_qmul@PLT             #  fma.f90:128
	vmovaps	48(%rsp), %xmm1                 # 16-byte Reload
	callq	__craymath_qadd@PLT             #  fma.f90:128
	vmovaps	(%rsp), %xmm1                   # 16-byte Reload
	callq	__craymath_qmul@PLT             #  fma.f90:128
	vmovaps	16(%rsp), %xmm1                 # 16-byte Reload
	callq	__craymath_qadd@PLT             #  fma.f90:128
	vmovaps	32(%rsp), %xmm1                 # 16-byte Reload
	callq	__craymath_qmul@PLT             #  fma.f90:128
	vmovaps	48(%rsp), %xmm1                 # 16-byte Reload
	callq	__craymath_qadd@PLT             #  fma.f90:128
	vmovaps	(%rsp), %xmm1                   # 16-byte Reload
	callq	__craymath_qmul@PLT             #  fma.f90:128
	vmovaps	16(%rsp), %xmm1                 # 16-byte Reload
	callq	__craymath_qadd@PLT             #  fma.f90:128
	vmovaps	32(%rsp), %xmm1                 # 16-byte Reload
	callq	__craymath_qmul@PLT             #  fma.f90:128
	vmovaps	48(%rsp), %xmm1                 # 16-byte Reload
	addq	$72, %rsp                       #  fma.f90:128
	.cfi_def_cfa_offset 8                   #  fma.f90:128
	jmp	__craymath_qadd@PLT             #  fma.f90:128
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
