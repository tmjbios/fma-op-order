module fma_test

contains

function do_fma(a,b,c) result(f)
  real, intent(in) :: a, b, c
  real :: f

  f = a + b*c
end function do_fma

function do_prod(a,b,c,d) result(f)
  real, intent(in) :: a, b, c, d
  real :: f

  f = a*b + c*d
end function do_prod

function do_prod2(a,b,c,d) result(f)
  real, intent(in) :: a, b, c, d
  real :: f

  f = (a*b) + (c*d)
end function do_prod2

function do_prod3(a,b,c,d) result(f)
  real, intent(in) :: a, b, c, d
  real :: f

  f = a*b + (c*d)
end function do_prod3

function do_prod4(a,b,c,d) result(f)
  real, intent(in) :: a, b, c, d
  real :: f

  f = (a*b) + c*d
end function do_prod4

! Chained multiply-adds (tests sequential FMA opportunities)
function do_chain(a,b,c,d) result(f)
  real, intent(in) :: a, b, c, d
  real :: f
  
  ! a*b + b*c + c*d
  f = a*b + b*c + c*d
end function do_chain

! Nested FMA pattern (Horner-style)
function do_nested(a,b,c,d) result(f)
  real, intent(in) :: a, b, c, d
  real :: f
  
  ! ((a*b + c)*d + a)
  f = ((a*b + c)*d) + a
end function do_nested

! Ring sum (cyclic multiply-add)
function do_ring(a,b,c,d) result(f)
  real, intent(in) :: a, b, c, d
  real :: f
  
  ! a*b + b*c + c*d + d*a
  f = a*b + b*c + c*d + d*a
end function do_ring

! Cross products (tests multiple independent FMAs)
function do_cross(a,b,c,d) result(f)
  real, intent(in) :: a, b, c, d
  real :: f
  
  ! (a*b)*(c*d) + a*c + b*d
  f = (a*b)*(c*d) + a*c + b*d
end function do_cross

! Accumulation pattern (realistic HPC workload)
function do_accum(a,b,c,d) result(f)
  real, intent(in) :: a, b, c, d
  real :: f
  
  ! Simulates iterative accumulation
  f = a*b + c
  f = f*d + a
  f = f*b + c
end function do_accum

! Polynomial-like (nested multiply-add)
function do_poly(a,b,c,d) result(f)
  real, intent(in) :: a, b, c, d
  real :: f
  
  ! a + b*d + c*d*d (polynomial evaluation style)
  f = a + b*d + c*d*d
end function do_poly

function do_accum128(a,b,c,d) result(f)
  real(kind=16), intent(in) :: a, b, c, d
  real(kind=16)             :: f
  
  ! Simulates iterative accumulation
  f = a*b + c
  f = f*d + a
  f = f*b + c
end function do_accum128

function do_accum4(a,b,c,d) result(f)
  real, intent(in) :: a, b, c, d
  real :: f
  
  ! Extended iterative accumulation - 4 iterations
  f = a*b + c
  f = f*d + a
  f = f*b + c
  f = f*d + a
  f = f*b + c
end function do_accum4

function do_accum4_128(a,b,c,d) result(f)
  real(kind=16), intent(in) :: a, b, c, d
  real(kind=16) :: f
  
  ! Same pattern in 128-bit
  f = a*b + c
  f = f*d + a
  f = f*b + c
  f = f*d + a
  f = f*b + c
end function do_accum4_128

end module fma_test
