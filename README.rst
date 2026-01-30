======================================
Fused multiply-add Order of Operations
======================================

This is a small program which attempts to detect the order of operations in
expressions containing FMAs.


Summary
-------

This program is intended to demonstrate the ambiguous order of operations of
the following expression when FMAs are enabled::

   a*b + c*d

and the ways in which various compilers handle parentheses inside of such
expressions.

The GNU and Intel compilers appear to both respect parentheses and utilize FMAs
when the appropriate flags are provided.  Other compilers are being
investigated.


Example
-------

We compute the expression above using the following values::

   a = 1. + epsilon(a)
   b = 1. - epsilon(b)
   c = 1.
   d = -1.

When FMAs are disabled, the residual term in ``a*b`` is dropped.  When FMAs are
enabled, it persists into the final value.

Four functions are created to compute the following expressions::

    a * b  +  c * d

   (a * b) + (c * d)

    a * b  + (c * d)

   (a * b) +  c * d 

What we expect:

1. FMA, either ``a*b + (c*d)`` or ``(a*b) + c*d``

2. No FMA

3. FMA, only ``a*b + (c*d)``

4. FMA, only ``c*d + (a*b)``


Additional Test Functions
-------------------------

Beyond the basic product tests, several additional functions are provided to
test more complex FMA patterns:

``do_fma(a, b, c)``
   Basic FMA expression: ``a + b*c``

``do_chain(a, b, c, d)``
   Chained multiply-adds testing sequential FMA opportunities:
   ``a*b + b*c + c*d``

``do_nested(a, b, c, d)``
   Nested FMA pattern (Horner-style polynomial evaluation):
   ``((a*b + c)*d) + a``

``do_ring(a, b, c, d)``
   Ring sum with cyclic multiply-add pattern:
   ``a*b + b*c + c*d + d*a``

``do_cross(a, b, c, d)``
   Cross products testing multiple independent FMAs:
   ``(a*b)*(c*d) + a*c + b*d``

``do_accum(a, b, c, d)``
   Accumulation pattern simulating realistic HPC workloads::

      f = a*b + c
      f = f*d + a
      f = f*b + c

``do_poly(a, b, c, d)``
   Polynomial-like evaluation:
   ``a + b*d + c*d*d``

``do_accum128(a, b, c, d)``
   Same as ``do_accum`` but using 128-bit (quad) precision.

``do_accum4(a, b, c, d)``
   Extended iterative accumulation with 4 iterations::

      f = a*b + c
      f = f*d + a
      f = f*b + c
      f = f*d + a
      f = f*b + c

``do_accum4_128(a, b, c, d)``
   Same as ``do_accum4`` but using 128-bit (quad) precision.


Platforms
---------

The Makefile provides multiple build targets for each compiler, with different
FMA configurations. Note that the Cray targets require the loading of the
appropriate ``craype-X86`` module for the target CPU architecture.

**Cray FTN (Version 21.x) targets:**

================ ============================================================
Target           Flags
================ ============================================================
cray-default     ``-sdefault64``
cray-intolerant  ``-sdefault64 -hflex_mp=intolerant``
cray-tolerant    ``-sdefault64 -hflex_mp=tolerant``
cray-nofma       ``-sdefault64 -hflex_mp=tolerant -hnofma``
cray-fma         ``-sdefault64 -hflex_mp=tolerant -hfma``
================ ============================================================

**Flang (Version 23.0) targets:**

============== ==================================================================
Target         Flags
============== ==================================================================
flang-default  ``-march=native -fdefault-real-8 -fdefault-integer-8``
flang-fma      ``-march=native -fdefault-real-8 -fdefault-integer-8 -ffp-contract=fast``
flang-nofma    ``-march=native -fdefault-real-8 -fdefault-integer-8 -ffp-contract=off``
============== ==================================================================

**GFortran (Version 15.2.1) targets:**

================ =====================================================
Target           Flags
================ =====================================================
gfortran-default ``-march=native -fdefault-real-8``
gfortran-fma     ``-march=native -fdefault-real-8 -mfma``
gfortran-nofma   ``-march=native -fdefault-real-8 -mno-fma``
================ =====================================================

**Intel ifx (Version 2025.3.2) targets:**

=========== =========================================
Target      Flags
=========== =========================================
ifx-default ``-march=native -r8``
ifx-fma     ``-march=native -r8 -mfma``
ifx-nofma   ``-march=native -r8 -mno-fma``
=========== =========================================


Results
-------

GNU::

    a*b  +  c*d : -4.9303806576313238E-32 (B970000000000000)
    c*d  +  a*b :  0.0000000000000000E+00 (0000000000000000)
   (a*b) + (c*d):  0.0000000000000000E+00 (0000000000000000)
   (c*d) + (a*b):  0.0000000000000000E+00 (0000000000000000)
    a*b  + (c*d): -4.9303806576313238E-32 (B970000000000000)
    c*d  + (a*b):  0.0000000000000000E+00 (0000000000000000)
   (a*b) +  c*d :  0.0000000000000000E+00 (0000000000000000)
   (c*d) +  a*b : -4.9303806576313238E-32 (B970000000000000)


Intel::

    a*b  +  c*d : -4.9303806576313238E-32 (B970000000000000)
    c*d  +  a*b :  0.0000000000000000E+00 (0000000000000000)
   (a*b) + (c*d):  0.0000000000000000E+00 (0000000000000000)
   (c*d) + (a*b):  0.0000000000000000E+00 (0000000000000000)
    a*b  + (c*d): -4.9303806576313238E-32 (B970000000000000)
    c*d  + (a*b):  0.0000000000000000E+00 (0000000000000000)
   (a*b) +  c*d :  0.0000000000000000E+00 (0000000000000000)
   (c*d) +  a*b : -4.9303806576313238E-32 (B970000000000000)


Cray::

    a*b  +  c*d :  0.0000000000000000E+00 (0000000000000000)
    c*d  +  a*b :  0.0000000000000000E+00 (0000000000000000)
   (a*b) + (c*d):  0.0000000000000000E+00 (0000000000000000)
   (c*d) + (a*b):  0.0000000000000000E+00 (0000000000000000)
    a*b  + (c*d):  0.0000000000000000E+00 (0000000000000000)
    c*d  + (a*b):  0.0000000000000000E+00 (0000000000000000)
   (a*b) +  c*d :  0.0000000000000000E+00 (0000000000000000)
   (c*d) +  a*b :  0.0000000000000000E+00 (0000000000000000)
   

Flang::

    a*b  +  c*d : -4.9303806576313238E-32 (B970000000000000)
    c*d  +  a*b :  0.0000000000000000E+00 (0000000000000000)
   (a*b) + (c*d): -4.9303806576313238E-32 (B970000000000000)
   (c*d) + (a*b):  0.0000000000000000E+00 (0000000000000000)
    a*b  + (c*d): -4.9303806576313238E-32 (B970000000000000)
    c*d  + (a*b):  0.0000000000000000E+00 (0000000000000000)
   (a*b) +  c*d : -4.9303806576313238E-32 (B970000000000000)
   (c*d) +  a*b :  0.0000000000000000E+00 (0000000000000000)


Discussion
----------

Fused multiply-add operations (FMAs) combine the addition and multiplication of
an expression like ``a*b + c`` into a single instruction.  If the calculation
is sufficiently pipelined, they can be computed in a single CPU cycle.  Like
most numerical operations, FMAs can be vectorized, computing multiple values
per cycle.  In many devices, the FMA is used as the unit of computation when
measuring peak numerical performance.

FMAs present challenges for numerical models which require floating point
operations to be bit-reproducible.  Floating point operations are well-known to
be non-associative; for example, the computation of ``s`` ::

   s = a + b + c

is understood to be ambiguous, and could represent either ::

   t = a + b
   s = t + c

or ::

   t = b + c
   s = a + t

The values of ``s`` are equivalent in algebraic arithmetic, but not necessarily
in floating point arithmetic, where an increase in the magnitude of the sum may
cause trailing bits to be lost, if not ignored entirely.

As in algebraic arithmetic, the order of operations in many programming
languages is typically imposed by requiring the integrity of parentheses.  For
example::

   s = (a + b) + c

requires that ``a + b`` be computed before adding the value of ``c``.  For
summation, this eliminates any ambiguity in the result.

Mixed-operator expressions typically introduce an order of operations.  In the
following expression::

   s = a*b + c*d

multiplication is understood to precede addition, and the expression is
evaluated as::

   t1 = a * b
   t2 = c * d
   s = t1 + t2

The order of operations is not ambiguous with floating point addition and
multiplication.  But this is not the case with FMAs, which present two
solutions::

   t = a * b
   s = t + c * d

::

   t = c * d
   s = a * b + t

Each solution follows different rules, and produces different results.

In principle, this could be resolved with parentheses; that is,::

   s = a*b + (c*d)

should unambiguously compute ``c*d`` before applying the FMA.  However, this is
not the case in some of the tested compilers, which appear to aggressively
apply FMAs where possible.

This is still under investigation, and produces different results with different
compilers.


Contact
-------

Marshall Ward <marshall.ward@noaa.gov>
