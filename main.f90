use, intrinsic :: iso_fortran_env, only : real32
use, intrinsic :: iso_fortran_env, only : real64

use fma_test, only : do_fma
use fma_test, only : do_prod
use fma_test, only : do_prod2
use fma_test, only : do_prod3
use fma_test, only : do_prod4
use fma_test, only : do_chain
use fma_test, only : do_nested
use fma_test, only : do_ring
use fma_test, only : do_cross
use fma_test, only : do_accum
use fma_test, only : do_poly
use fma_test, only : do_accum128
use fma_test, only : do_accum4
use fma_test, only : do_accum4_128

character(:), allocatable :: fmt_flt
real(kind=16) :: a16, b16, c16, d16, f128
    ! Value component of format string

! From the Nvidia CUDA documentation (x**2 - 1)
!   Noncommutative in both single and double precision
! NOTE: Example in docs round to 4 digits; we use SP float rounding (~1.2e-7)
!a = 1.0008
!b = a
!c = 1.
!d = -1.

! An extreme but more illustrative example
a = 1. + epsilon(a)
b = 1. - epsilon(a)
c = 1.
d = -1.

! TODO: run/compile time selection
if (kind(1.0) == real32) then
  fmt_flt = 'es14.7, " (", z8.8, ")"'
else
  fmt_flt = 'es23.16, " (", z16.16, ")"'
endif


! NOTE: output assumes single precision
f = do_prod(a,b,c,d)
print '(" a*b  +  c*d : ", ' // fmt_flt // ')', f, f

f = do_prod(c,d,a,b)
print '(" c*d  +  a*b : ", ' // fmt_flt // ')', f, f

f = do_prod2(a,b,c,d)
print '("(a*b) + (c*d): ", ' // fmt_flt // ')', f, f

f = do_prod2(c,d,a,b)
print '("(c*d) + (a*b): ", ' // fmt_flt // ')', f, f

f = do_prod3(a,b,c,d)
print '(" a*b  + (c*d): ", ' // fmt_flt // ')', f, f

f = do_prod3(c,d,a,b)
print '(" c*d  + (a*b): ", ' // fmt_flt // ')', f, f

f = do_prod4(a,b,c,d)
print '("(a*b) +  c*d : ", ' // fmt_flt // ')', f, f

f = do_prod4(c,d,a,b)
print '("(c*d) +  a*b : ", ' // fmt_flt // ')', f, f

! Chain test
f = do_chain(a,b,c,d)
print '(" chain(abcd) : ", ' // fmt_flt // ')', f, f

f = do_chain(c,d,a,b)
print '(" chain(cdab) : ", ' // fmt_flt // ')', f, f

! Nested test
f = do_nested(a,b,c,d)
print '(" nested(abcd): ", ' // fmt_flt // ')', f, f

f = do_nested(c,d,a,b)
print '(" nested(cdab): ", ' // fmt_flt // ')', f, f

! Ring test
f = do_ring(a,b,c,d)
print '(" ring(abcd)  : ", ' // fmt_flt // ')', f, f

f = do_ring(c,d,a,b)
print '(" ring(cdab)  : ", ' // fmt_flt // ')', f, f

! Cross test
f = do_cross(a,b,c,d)
print '(" cross(abcd) : ", ' // fmt_flt // ')', f, f

f = do_cross(c,d,a,b)
print '(" cross(cdab) : ", ' // fmt_flt // ')', f, f

! Accum test
f = do_accum(a,b,c,d)
print '(" accum(abcd) : ", ' // fmt_flt // ')', f, f

f = do_accum(c,d,a,b)
print '(" accum(cdab) : ", ' // fmt_flt // ')', f, f

! Poly test
f = do_poly(a,b,c,d)
print '(" poly(abcd)  : ", ' // fmt_flt // ')', f, f

f = do_poly(c,d,a,b)
print '(" poly(cdab)  : ", ' // fmt_flt // ')', f, f

! Promote 64-bit inputs to 128-bit (exact)
a16 = real(a, kind=16)
b16 = real(b, kind=16)
c16 = real(c, kind=16)
d16 = real(d, kind=16)

! Compute 128-bit reference
f128 = do_accum128(a16, b16, c16, d16)

! Compute 64-bit results
f = do_accum(a,b,c,d)
print '(" accum(abcd) : ", ' // fmt_flt // ')', f, f
print '("  [128b ref] : ", es23.16, " (diff: ", es9.2, ")")', real(f128, kind(f)), abs(f - real(f128, kind(f)))

f = do_accum(c,d,a,b)
f128 = do_accum128(c16, d16, a16, b16)
print '(" accum(cdab) : ", ' // fmt_flt // ')', f, f
print '("  [128b ref] : ", es23.16, " (diff: ", es9.2, ")")', real(f128, kind(f)), abs(f - real(f128, kind(f)))

f128 = do_accum4_128(a16, b16, c16, d16)
f = do_accum4(a,b,c,d)
print '(" accum4(abcd): ", ' // fmt_flt // ')', f, f
print '("  [128b ref] : ", es23.16, " (diff: ", es9.2, ")")', real(f128, kind(f)), abs(f - real(f128, kind(f)))

f128 = do_accum4_128(c16, d16, a16, b16)
f = do_accum4(c,d,a,b)
print '(" accum4(cdab): ", ' // fmt_flt // ')', f, f
print '("  [128b ref] : ", es23.16, " (diff: ", es9.2, ")")', real(f128, kind(f)), abs(f - real(f128, kind(f)))
end
