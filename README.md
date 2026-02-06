# Fused multiply-add Order of Operations

This is a small reopo which attempts to detect the order of operations in expressions containing FMAs. Note that this update is currently under development, and therefore the results, outputs, comments, and discussion may be incomplete and/or inaccurate.


## Summary

This repo is intended to demonstrate the ambiguous order of operations of
the following expression (or similar) when FMAs are enabled::

```
   a*b + c*d
```

and the ways in which various compilers handle parentheses inside of such
expressions. In addition to examiniation of the resulting output, we attach the assembly output from certain compilations in order to examime choices made by various optimizations.


## Example

We compute the expression above using the following values::

```
   a = 1. + epsilon(a)
   b = 1. - epsilon(b)
   c = 1.
   d = -1.
```

When FMAs are disabled, the residual term in ``a*b`` is dropped.  When FMAs are enabled, it persists into the final value.

Four primary functions are created to compute the following expressions:

```
    a * b  +  c * d
   (a * b) + (c * d)
    a * b  + (c * d)
   (a * b) +  c * d 
```

### What we expect

   1. FMA, either ``a*b + (c*d)`` or ``(a*b) + c*d``
   2. No FMA
   3. FMA, only ``a*b + (c*d)``
   4. FMA, only ``c*d + (a*b)``


## Additional Test Functions

Beyond the basic product tests, several additional functions are provided to test more complex FMA patterns:

`do_fma(a, b, c)`
   Basic FMA expression:
```
    a + b*c
```


`do_chain(a, b, c, d)`
   Chained multiply-adds testing sequential FMA opportunities:
```
    a*b + b*c + c*d
```


`do_nested(a, b, c, d)`
   Nested FMA pattern (Horner-style polynomial evaluation):
```
    ((a*b + c)*d) + a
```


`do_ring(a, b, c, d)`
   Ring sum with cyclic multiply-add pattern:
```
    a*b + b*c + c*d + d*a
```


`do_cross(a, b, c, d)`
   Cross products testing multiple independent FMAs:
```
    (a*b)*(c*d) + a*c + b*d
```


`do_accum(a, b, c, d)`
   Accumulation pattern simulating realistic HPC workloads::
```
    f = a*b + c
    f = f*d + a
    f = f*b + c
```


`do_poly(a, b, c, d)`
   Polynomial-like evaluation:
```
    a + b*d + c*d*d
```


`do_accum128(a, b, c, d)`
   Same as `do_accum()` but using 128-bit (quad) precision.


`do_accum4(a, b, c, d)`
   Extended iterative accumulation with 4 iterations::
```
    f = a*b + c
    f = f*d + a
    f = f*b + c
    f = f*d + a
    f = f*b + c
```

`do_accum4_128(a, b, c, d)`
   Same as `do_accum4()` but using 128-bit (quad) precision.


## Platforms

The Makefile provides multiple build targets for each listed compiler, with different FMA configurations.


### Cray FTN (Version 20.x) targets:
Note that the Cray targets require the loading of the appropriate `craype-X86` module for the target CPU architecture.
```
================ ============================================================
Target           Flags
================ ============================================================
cray-default     ``-sdefault64``
cray-intolerant  ``-sdefault64 -hflex_mp=intolerant``
cray-tolerant    ``-sdefault64 -hflex_mp=tolerant``
cray-nofma       ``-sdefault64 -hflex_mp=tolerant -hnofma``
cray-fma         ``-sdefault64 -hflex_mp=tolerant -hfma``
================ ============================================================
```

### Flang (Version 23.0) targets:

```
============== ========================================================================
Target         Flags
============== ========================================================================
flang-default  `-march=native -fdefault-real-8 -fdefault-integer-8`
flang-fma      `-march=native -fdefault-real-8 -fdefault-integer-8 -ffp-contract=fast`
flang-nofma    `-march=native -fdefault-real-8 -fdefault-integer-8 -ffp-contract=off`
============== ========================================================================
```

### GFortran (Version 15.2.1) targets:
```
================ =====================================================
Target           Flags
================ =====================================================
gfortran-default `-march=native -fdefault-real-8`
gfortran-fma     `-march=native -fdefault-real-8 -mfma`
gfortran-nofma   `-march=native -fdefault-real-8 -mno-fma`
================ =====================================================
```

### Intel ifx (Version 2025.3.2) targets:
```
=========== =========================================
Target      Flags
=========== =========================================
ifx-default `-march=native -r8`
ifx-fma     `-march=native -r8 -mfma`
ifx-nofma   `-march=native -r8 -mno-fma`
=========== =========================================
```

## Results


### GNU default
```
     a*b  +  c*d : -4.9303806576313238E-32 (B970000000000000)
     c*d  +  a*b :  0.0000000000000000E+00 (0000000000000000)
    (a*b) + (c*d):  0.0000000000000000E+00 (0000000000000000)
    (c*d) + (a*b):  0.0000000000000000E+00 (0000000000000000)
     a*b  + (c*d): -4.9303806576313238E-32 (B970000000000000)
     c*d  + (a*b):  0.0000000000000000E+00 (0000000000000000)
    (a*b) +  c*d :  0.0000000000000000E+00 (0000000000000000)
    (c*d) +  a*b : -4.9303806576313238E-32 (B970000000000000)
     chain(abcd) :  9.9999999999999978E-01 (3FEFFFFFFFFFFFFE)
     chain(cdab) : -1.0000000000000000E+00 (BFF0000000000000)
     nested(abcd): -9.9999999999999978E-01 (BFEFFFFFFFFFFFFE)
     nested(cdab):  1.0000000000000002E+00 (3FF0000000000001)
     ring(abcd)  : -4.4408920985006262E-16 (BCC0000000000000)
     ring(cdab)  : -2.2204460492503131E-16 (BCB0000000000000)
     cross(abcd) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
     cross(cdab) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
     accum(abcd) :  4.4408920985006257E-16 (3CBFFFFFFFFFFFFF)
     accum(cdab) :  0.0000000000000000E+00 (0000000000000000)
     poly(abcd)  :  1.0000000000000004E+00 (3FF0000000000002)
     poly(cdab)  :  1.0000000000000000E+00 (3FF0000000000000)
     accum(abcd) :  4.4408920985006257E-16 (3CBFFFFFFFFFFFFF)
      [128b ref] :  4.4408920985006262E-16 (diff:  4.93E-32)
     accum(cdab) :  0.0000000000000000E+00 (0000000000000000)
      [128b ref] :  4.9303806576313238E-32 (diff:  4.93E-32)
     accum4(abcd):  1.9999999999999996E+00 (3FFFFFFFFFFFFFFE)
      [128b ref] :  1.9999999999999996E+00 (diff:  0.00E+00)
     accum4(cdab):  2.2204460492503131E-16 (3CB0000000000000)
      [128b ref] :  2.2204460492503126E-16 (diff:  4.93E-32)
```

### GNU + FMA
```
    a*b  +  c*d : -4.9303806576313238E-32 (B970000000000000)
    c*d  +  a*b :  0.0000000000000000E+00 (0000000000000000)
   (a*b) + (c*d):  0.0000000000000000E+00 (0000000000000000)
   (c*d) + (a*b):  0.0000000000000000E+00 (0000000000000000)
    a*b  + (c*d): -4.9303806576313238E-32 (B970000000000000)
    c*d  + (a*b):  0.0000000000000000E+00 (0000000000000000)
   (a*b) +  c*d :  0.0000000000000000E+00 (0000000000000000)
   (c*d) +  a*b : -4.9303806576313238E-32 (B970000000000000)
    chain(abcd) :  9.9999999999999978E-01 (3FEFFFFFFFFFFFFE)
    chain(cdab) : -1.0000000000000000E+00 (BFF0000000000000)
    nested(abcd): -9.9999999999999978E-01 (BFEFFFFFFFFFFFFE)
    nested(cdab):  1.0000000000000002E+00 (3FF0000000000001)
    ring(abcd)  : -4.4408920985006262E-16 (BCC0000000000000)
    ring(cdab)  : -2.2204460492503131E-16 (BCB0000000000000)
    cross(abcd) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    cross(cdab) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    accum(abcd) :  4.4408920985006257E-16 (3CBFFFFFFFFFFFFF)
    accum(cdab) :  0.0000000000000000E+00 (0000000000000000)
    poly(abcd)  :  1.0000000000000004E+00 (3FF0000000000002)
    poly(cdab)  :  1.0000000000000000E+00 (3FF0000000000000)
    accum(abcd) :  4.4408920985006257E-16 (3CBFFFFFFFFFFFFF)
     [128b ref] :  4.4408920985006262E-16 (diff:  4.93E-32)
    accum(cdab) :  0.0000000000000000E+00 (0000000000000000)
     [128b ref] :  4.9303806576313238E-32 (diff:  4.93E-32)
    accum4(abcd):  1.9999999999999996E+00 (3FFFFFFFFFFFFFFE)
     [128b ref] :  1.9999999999999996E+00 (diff:  0.00E+00)
    accum4(cdab):  2.2204460492503131E-16 (3CB0000000000000)
     [128b ref] :  2.2204460492503126E-16 (diff:  4.93E-32)
```

### GNU + no FMA::
```
    a*b  +  c*d : -4.9303806576313238E-32 (B970000000000000)
    c*d  +  a*b :  0.0000000000000000E+00 (0000000000000000)
   (a*b) + (c*d):  0.0000000000000000E+00 (0000000000000000)
   (c*d) + (a*b):  0.0000000000000000E+00 (0000000000000000)
    a*b  + (c*d): -4.9303806576313238E-32 (B970000000000000)
    c*d  + (a*b):  0.0000000000000000E+00 (0000000000000000)
   (a*b) +  c*d :  0.0000000000000000E+00 (0000000000000000)
   (c*d) +  a*b : -4.9303806576313238E-32 (B970000000000000)
    chain(abcd) :  9.9999999999999978E-01 (3FEFFFFFFFFFFFFE)
    chain(cdab) : -1.0000000000000000E+00 (BFF0000000000000)
    nested(abcd): -9.9999999999999978E-01 (BFEFFFFFFFFFFFFE)
    nested(cdab):  1.0000000000000002E+00 (3FF0000000000001)
    ring(abcd)  : -4.4408920985006262E-16 (BCC0000000000000)
    ring(cdab)  : -2.2204460492503131E-16 (BCB0000000000000)
    cross(abcd) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    cross(cdab) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    accum(abcd) :  4.4408920985006257E-16 (3CBFFFFFFFFFFFFF)
    accum(cdab) :  0.0000000000000000E+00 (0000000000000000)
    poly(abcd)  :  1.0000000000000004E+00 (3FF0000000000002)
    poly(cdab)  :  1.0000000000000000E+00 (3FF0000000000000)
    accum(abcd) :  4.4408920985006257E-16 (3CBFFFFFFFFFFFFF)
     [128b ref] :  4.4408920985006262E-16 (diff:  4.93E-32)
    accum(cdab) :  0.0000000000000000E+00 (0000000000000000)
     [128b ref] :  4.9303806576313238E-32 (diff:  4.93E-32)
    accum4(abcd):  1.9999999999999996E+00 (3FFFFFFFFFFFFFFE)
     [128b ref] :  1.9999999999999996E+00 (diff:  0.00E+00)
    accum4(cdab):  2.2204460492503131E-16 (3CB0000000000000)
     [128b ref] :  2.2204460492503126E-16 (diff:  4.93E-32)
```

### Flang default
```
    a*b  +  c*d : -4.9303806576313238E-32 (B970000000000000)
    c*d  +  a*b :  0.0000000000000000E+00 (0000000000000000)
   (a*b) + (c*d): -4.9303806576313238E-32 (B970000000000000)
   (c*d) + (a*b):  0.0000000000000000E+00 (0000000000000000)
    a*b  + (c*d): -4.9303806576313238E-32 (B970000000000000)
    c*d  + (a*b):  0.0000000000000000E+00 (0000000000000000)
   (a*b) +  c*d : -4.9303806576313238E-32 (B970000000000000)
   (c*d) +  a*b :  0.0000000000000000E+00 (0000000000000000)
    chain(abcd) :  9.9999999999999978E-01 (3FEFFFFFFFFFFFFE)
    chain(cdab) : -1.0000000000000000E+00 (BFF0000000000000)
    nested(abcd): -9.9999999999999978E-01 (BFEFFFFFFFFFFFFE)
    nested(cdab):  1.0000000000000002E+00 (3FF0000000000001)
    ring(abcd)  : -4.4408920985006262E-16 (BCC0000000000000)
    ring(cdab)  : -2.2204460492503131E-16 (BCB0000000000000)
    cross(abcd) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    cross(cdab) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    accum(abcd) :  4.4408920985006257E-16 (3CBFFFFFFFFFFFFF)
    accum(cdab) :  0.0000000000000000E+00 (0000000000000000)
    poly(abcd)  :  1.0000000000000004E+00 (3FF0000000000002)
    poly(cdab)  :  1.0000000000000000E+00 (3FF0000000000000)
    accum(abcd) :  4.4408920985006257E-16 (3CBFFFFFFFFFFFFF)
     [128b ref] :  4.4408920985006262E-16 (diff:  4.93E-32)
    accum(cdab) :  0.0000000000000000E+00 (0000000000000000)
     [128b ref] :  4.9303806576313238E-32 (diff:  4.93E-32)
    accum4(abcd):  1.9999999999999996E+00 (3FFFFFFFFFFFFFFE)
     [128b ref] :  1.9999999999999996E+00 (diff:  0.00E+00)
    accum4(cdab):  2.2204460492503131E-16 (3CB0000000000000)
     [128b ref] :  2.2204460492503126E-16 (diff:  4.93E-32)
```

### Flang + FMA
```
    a*b  +  c*d : -4.9303806576313238E-32 (B970000000000000)
    c*d  +  a*b :  0.0000000000000000E+00 (0000000000000000)
   (a*b) + (c*d): -4.9303806576313238E-32 (B970000000000000)
   (c*d) + (a*b):  0.0000000000000000E+00 (0000000000000000)
    a*b  + (c*d): -4.9303806576313238E-32 (B970000000000000)
    c*d  + (a*b):  0.0000000000000000E+00 (0000000000000000)
   (a*b) +  c*d : -4.9303806576313238E-32 (B970000000000000)
   (c*d) +  a*b :  0.0000000000000000E+00 (0000000000000000)
    chain(abcd) :  9.9999999999999978E-01 (3FEFFFFFFFFFFFFE)
    chain(cdab) : -1.0000000000000000E+00 (BFF0000000000000)
    nested(abcd): -9.9999999999999978E-01 (BFEFFFFFFFFFFFFE)
    nested(cdab):  1.0000000000000002E+00 (3FF0000000000001)
    ring(abcd)  : -4.4408920985006262E-16 (BCC0000000000000)
    ring(cdab)  : -2.2204460492503131E-16 (BCB0000000000000)
    cross(abcd) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    cross(cdab) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    accum(abcd) :  4.4408920985006257E-16 (3CBFFFFFFFFFFFFF)
    accum(cdab) :  0.0000000000000000E+00 (0000000000000000)
    poly(abcd)  :  1.0000000000000004E+00 (3FF0000000000002)
    poly(cdab)  :  1.0000000000000000E+00 (3FF0000000000000)
    accum(abcd) :  4.4408920985006257E-16 (3CBFFFFFFFFFFFFF)
     [128b ref] :  4.4408920985006262E-16 (diff:  4.93E-32)
    accum(cdab) :  0.0000000000000000E+00 (0000000000000000)
     [128b ref] :  4.9303806576313238E-32 (diff:  4.93E-32)
    accum4(abcd):  1.9999999999999996E+00 (3FFFFFFFFFFFFFFE)
     [128b ref] :  1.9999999999999996E+00 (diff:  0.00E+00)
    accum4(cdab):  2.2204460492503131E-16 (3CB0000000000000)
     [128b ref] :  2.2204460492503126E-16 (diff:  4.93E-32)
```

### Flang + no FMA
```
    a*b  +  c*d :  0.0000000000000000E+00 (0000000000000000)
    c*d  +  a*b :  0.0000000000000000E+00 (0000000000000000)
   (a*b) + (c*d):  0.0000000000000000E+00 (0000000000000000)
   (c*d) + (a*b):  0.0000000000000000E+00 (0000000000000000)
    a*b  + (c*d):  0.0000000000000000E+00 (0000000000000000)
    c*d  + (a*b):  0.0000000000000000E+00 (0000000000000000)
   (a*b) +  c*d :  0.0000000000000000E+00 (0000000000000000)
   (c*d) +  a*b :  0.0000000000000000E+00 (0000000000000000)
    chain(abcd) :  9.9999999999999978E-01 (3FEFFFFFFFFFFFFE)
    chain(cdab) : -1.0000000000000000E+00 (BFF0000000000000)
    nested(abcd): -9.9999999999999978E-01 (BFEFFFFFFFFFFFFE)
    nested(cdab):  1.0000000000000002E+00 (3FF0000000000001)
    ring(abcd)  : -4.4408920985006262E-16 (BCC0000000000000)
    ring(cdab)  : -2.2204460492503131E-16 (BCB0000000000000)
    cross(abcd) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    cross(cdab) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    accum(abcd) :  4.4408920985006262E-16 (3CC0000000000000)
    accum(cdab) :  0.0000000000000000E+00 (0000000000000000)
    poly(abcd)  :  1.0000000000000004E+00 (3FF0000000000002)
    poly(cdab)  :  1.0000000000000000E+00 (3FF0000000000000)
    accum(abcd) :  4.4408920985006262E-16 (3CC0000000000000)
     [128b ref] :  4.4408920985006262E-16 (diff:  0.00E+00)
    accum(cdab) :  0.0000000000000000E+00 (0000000000000000)
     [128b ref] :  4.9303806576313238E-32 (diff:  4.93E-32)
    accum4(abcd):  1.9999999999999996E+00 (3FFFFFFFFFFFFFFE)
     [128b ref] :  1.9999999999999996E+00 (diff:  0.00E+00)
    accum4(cdab):  2.2204460492503131E-16 (3CB0000000000000)
     [128b ref] :  2.2204460492503126E-16 (diff:  4.93E-32)
```

### ifx default
```
    a*b  +  c*d :  0.0000000000000000E+00 (0000000000000000)
    c*d  +  a*b : -4.9303806576313238E-32 (B970000000000000)
   (a*b) + (c*d):  0.0000000000000000E+00 (0000000000000000)
   (c*d) + (a*b): -4.9303806576313238E-32 (B970000000000000)
    a*b  + (c*d):  0.0000000000000000E+00 (0000000000000000)
    c*d  + (a*b): -4.9303806576313238E-32 (B970000000000000)
   (a*b) +  c*d :  0.0000000000000000E+00 (0000000000000000)
   (c*d) +  a*b : -4.9303806576313238E-32 (B970000000000000)
    chain(abcd) :  9.9999999999999956E-01 (3FEFFFFFFFFFFFFC)
    chain(cdab) : -1.0000000000000000E+00 (BFF0000000000000)
    nested(abcd): -9.9999999999999978E-01 (BFEFFFFFFFFFFFFE)
    nested(cdab):  1.0000000000000002E+00 (3FF0000000000001)
    ring(abcd)  : -4.4408920985006262E-16 (BCC0000000000000)
    ring(cdab)  : -4.4408920985006262E-16 (BCC0000000000000)
    cross(abcd) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    cross(cdab) : -9.9999999999999933E-01 (BFEFFFFFFFFFFFFA)
    accum(abcd) :  4.4408920985006257E-16 (3CBFFFFFFFFFFFFF)
    accum(cdab) :  0.0000000000000000E+00 (0000000000000000)
    poly(abcd)  :  1.0000000000000004E+00 (3FF0000000000002)
    poly(cdab)  :  1.0000000000000000E+00 (3FF0000000000000)
    accum(abcd) :  4.4408920985006257E-16 (3CBFFFFFFFFFFFFF)
     [128b ref] :  4.4408920985006262E-16 (diff:  4.93E-32)
    accum(cdab) :  0.0000000000000000E+00 (0000000000000000)
     [128b ref] :  4.9303806576313238E-32 (diff:  4.93E-32)
    accum4(abcd):  1.9999999999999996E+00 (3FFFFFFFFFFFFFFE)
     [128b ref] :  1.9999999999999996E+00 (diff:  0.00E+00)
    accum4(cdab):  2.2204460492503131E-16 (3CB0000000000000)
     [128b ref] :  2.2204460492503126E-16 (diff:  4.93E-32)
```

### ifx + FMA
```
    a*b  +  c*d :  0.0000000000000000E+00 (0000000000000000)
    c*d  +  a*b : -4.9303806576313238E-32 (B970000000000000)
   (a*b) + (c*d):  0.0000000000000000E+00 (0000000000000000)
   (c*d) + (a*b): -4.9303806576313238E-32 (B970000000000000)
    a*b  + (c*d):  0.0000000000000000E+00 (0000000000000000)
    c*d  + (a*b): -4.9303806576313238E-32 (B970000000000000)
   (a*b) +  c*d :  0.0000000000000000E+00 (0000000000000000)
   (c*d) +  a*b : -4.9303806576313238E-32 (B970000000000000)
    chain(abcd) :  9.9999999999999956E-01 (3FEFFFFFFFFFFFFC)
    chain(cdab) : -1.0000000000000000E+00 (BFF0000000000000)
    nested(abcd): -9.9999999999999978E-01 (BFEFFFFFFFFFFFFE)
    nested(cdab):  1.0000000000000002E+00 (3FF0000000000001)
    ring(abcd)  : -4.4408920985006262E-16 (BCC0000000000000)
    ring(cdab)  : -4.4408920985006262E-16 (BCC0000000000000)
    cross(abcd) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    cross(cdab) : -9.9999999999999933E-01 (BFEFFFFFFFFFFFFA)
    accum(abcd) :  4.4408920985006257E-16 (3CBFFFFFFFFFFFFF)
    accum(cdab) :  0.0000000000000000E+00 (0000000000000000)
    poly(abcd)  :  1.0000000000000004E+00 (3FF0000000000002)
    poly(cdab)  :  1.0000000000000000E+00 (3FF0000000000000)
    accum(abcd) :  4.4408920985006257E-16 (3CBFFFFFFFFFFFFF)
     [128b ref] :  4.4408920985006262E-16 (diff:  4.93E-32)
    accum(cdab) :  0.0000000000000000E+00 (0000000000000000)
     [128b ref] :  4.9303806576313238E-32 (diff:  4.93E-32)
    accum4(abcd):  1.9999999999999996E+00 (3FFFFFFFFFFFFFFE)
     [128b ref] :  1.9999999999999996E+00 (diff:  0.00E+00)
    accum4(cdab):  2.2204460492503131E-16 (3CB0000000000000)
     [128b ref] :  2.2204460492503126E-16 (diff:  4.93E-32)
```

### ifx + no FMA
```
    a*b  +  c*d :  0.0000000000000000E+00 (0000000000000000)
    c*d  +  a*b :  0.0000000000000000E+00 (0000000000000000)
   (a*b) + (c*d):  0.0000000000000000E+00 (0000000000000000)
   (c*d) + (a*b):  0.0000000000000000E+00 (0000000000000000)
    a*b  + (c*d):  0.0000000000000000E+00 (0000000000000000)
    c*d  + (a*b):  0.0000000000000000E+00 (0000000000000000)
   (a*b) +  c*d :  0.0000000000000000E+00 (0000000000000000)
   (c*d) +  a*b :  0.0000000000000000E+00 (0000000000000000)
    chain(abcd) :  9.9999999999999956E-01 (3FEFFFFFFFFFFFFC)
    chain(cdab) : -1.0000000000000000E+00 (BFF0000000000000)
    nested(abcd): -9.9999999999999978E-01 (BFEFFFFFFFFFFFFE)
    nested(cdab):  1.0000000000000002E+00 (3FF0000000000001)
    ring(abcd)  : -4.4408920985006262E-16 (BCC0000000000000)
    ring(cdab)  : -4.4408920985006262E-16 (BCC0000000000000)
    cross(abcd) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    cross(cdab) : -9.9999999999999933E-01 (BFEFFFFFFFFFFFFA)
    accum(abcd) :  4.4408920985006262E-16 (3CC0000000000000)
    accum(cdab) :  0.0000000000000000E+00 (0000000000000000)
    poly(abcd)  :  1.0000000000000004E+00 (3FF0000000000002)
    poly(cdab)  :  1.0000000000000000E+00 (3FF0000000000000)
    accum(abcd) :  4.4408920985006262E-16 (3CC0000000000000)
     [128b ref] :  4.4408920985006262E-16 (diff:  0.00E+00)
    accum(cdab) :  0.0000000000000000E+00 (0000000000000000)
     [128b ref] :  4.9303806576313238E-32 (diff:  4.93E-32)
    accum4(abcd):  1.9999999999999996E+00 (3FFFFFFFFFFFFFFE)
     [128b ref] :  1.9999999999999996E+00 (diff:  0.00E+00)
    accum4(cdab):  2.2204460492503131E-16 (3CB0000000000000)
     [128b ref] :  2.2204460492503126E-16 (diff:  4.93E-32)
```

### Cray default
```
    a*b  +  c*d :  0.0000000000000000E+00 (0000000000000000)
    c*d  +  a*b :  0.0000000000000000E+00 (0000000000000000)
   (a*b) + (c*d):  0.0000000000000000E+00 (0000000000000000)
   (c*d) + (a*b):  0.0000000000000000E+00 (0000000000000000)
    a*b  + (c*d):  0.0000000000000000E+00 (0000000000000000)
    c*d  + (a*b):  0.0000000000000000E+00 (0000000000000000)
   (a*b) +  c*d :  0.0000000000000000E+00 (0000000000000000)
   (c*d) +  a*b :  0.0000000000000000E+00 (0000000000000000)
    chain(abcd) :  9.9999999999999978E-01 (3FEFFFFFFFFFFFFE)
    chain(cdab) : -1.0000000000000000E+00 (BFF0000000000000)
    nested(abcd): -9.9999999999999978E-01 (BFEFFFFFFFFFFFFE)
    nested(cdab):  1.0000000000000002E+00 (3FF0000000000001)
    ring(abcd)  : -4.4408920985006262E-16 (BCC0000000000000)
    ring(cdab)  : -2.2204460492503131E-16 (BCB0000000000000)
    cross(abcd) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    cross(cdab) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    accum(abcd) :  4.4408920985006262E-16 (3CC0000000000000)
    accum(cdab) :  4.9303806576313238E-32 (3970000000000000)
    poly(abcd)  :  1.0000000000000004E+00 (3FF0000000000002)
    poly(cdab)  :  1.0000000000000000E+00 (3FF0000000000000)
    accum(abcd) :  4.4408920985006262E-16 (3CC0000000000000)
     [128b ref] :  4.4408920985006262E-16 (diff:  0.00E+00)
    accum(cdab) :  4.9303806576313238E-32 (3970000000000000)
     [128b ref] :  4.9303806576313238E-32 (diff:  0.00E+00)
    accum4(abcd):  1.9999999999999996E+00 (3FFFFFFFFFFFFFFE)
     [128b ref] :  1.9999999999999996E+00 (diff:  0.00E+00)
    accum4(cdab):  2.2204460492503126E-16 (3CAFFFFFFFFFFFFE)
     [128b ref] :  2.2204460492503126E-16 (diff:  0.00E+00)
```

### Cray + FMA
```
    a*b  +  c*d :  0.0000000000000000E+00 (0000000000000000)
    c*d  +  a*b :  0.0000000000000000E+00 (0000000000000000)
   (a*b) + (c*d):  0.0000000000000000E+00 (0000000000000000)
   (c*d) + (a*b):  0.0000000000000000E+00 (0000000000000000)
    a*b  + (c*d):  0.0000000000000000E+00 (0000000000000000)
    c*d  + (a*b):  0.0000000000000000E+00 (0000000000000000)
   (a*b) +  c*d :  0.0000000000000000E+00 (0000000000000000)
   (c*d) +  a*b :  0.0000000000000000E+00 (0000000000000000)
    chain(abcd) :  9.9999999999999978E-01 (3FEFFFFFFFFFFFFE)
    chain(cdab) : -1.0000000000000000E+00 (BFF0000000000000)
    nested(abcd): -9.9999999999999978E-01 (BFEFFFFFFFFFFFFE)
    nested(cdab):  1.0000000000000002E+00 (3FF0000000000001)
    ring(abcd)  : -4.4408920985006262E-16 (BCC0000000000000)
    ring(cdab)  : -2.2204460492503131E-16 (BCB0000000000000)
    cross(abcd) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    cross(cdab) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    accum(abcd) :  4.4408920985006262E-16 (3CC0000000000000)
    accum(cdab) :  4.9303806576313238E-32 (3970000000000000)
    poly(abcd)  :  1.0000000000000004E+00 (3FF0000000000002)
    poly(cdab)  :  1.0000000000000000E+00 (3FF0000000000000)
    accum(abcd) :  4.4408920985006262E-16 (3CC0000000000000)
     [128b ref] :  4.4408920985006262E-16 (diff:  0.00E+00)
    accum(cdab) :  4.9303806576313238E-32 (3970000000000000)
     [128b ref] :  4.9303806576313238E-32 (diff:  0.00E+00)
    accum4(abcd):  1.9999999999999996E+00 (3FFFFFFFFFFFFFFE)
     [128b ref] :  1.9999999999999996E+00 (diff:  0.00E+00)
    accum4(cdab):  2.2204460492503126E-16 (3CAFFFFFFFFFFFFE)
     [128b ref] :  2.2204460492503126E-16 (diff:  0.00E+00)
```

### Cray + no FMA
```
    a*b  +  c*d :  0.0000000000000000E+00 (0000000000000000)
    c*d  +  a*b :  0.0000000000000000E+00 (0000000000000000)
   (a*b) + (c*d):  0.0000000000000000E+00 (0000000000000000)
   (c*d) + (a*b):  0.0000000000000000E+00 (0000000000000000)
    a*b  + (c*d):  0.0000000000000000E+00 (0000000000000000)
    c*d  + (a*b):  0.0000000000000000E+00 (0000000000000000)
   (a*b) +  c*d :  0.0000000000000000E+00 (0000000000000000)
   (c*d) +  a*b :  0.0000000000000000E+00 (0000000000000000)
    chain(abcd) :  9.9999999999999978E-01 (3FEFFFFFFFFFFFFE)
    chain(cdab) : -1.0000000000000000E+00 (BFF0000000000000)
    nested(abcd): -9.9999999999999978E-01 (BFEFFFFFFFFFFFFE)
    nested(cdab):  1.0000000000000002E+00 (3FF0000000000001)
    ring(abcd)  : -4.4408920985006262E-16 (BCC0000000000000)
    ring(cdab)  : -2.2204460492503131E-16 (BCB0000000000000)
    cross(abcd) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    cross(cdab) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    accum(abcd) :  4.4408920985006262E-16 (3CC0000000000000)
    accum(cdab) :  4.9303806576313238E-32 (3970000000000000)
    poly(abcd)  :  1.0000000000000004E+00 (3FF0000000000002)
    poly(cdab)  :  1.0000000000000000E+00 (3FF0000000000000)
    accum(abcd) :  4.4408920985006262E-16 (3CC0000000000000)
     [128b ref] :  4.4408920985006262E-16 (diff:  0.00E+00)
    accum(cdab) :  4.9303806576313238E-32 (3970000000000000)
     [128b ref] :  4.9303806576313238E-32 (diff:  0.00E+00)
    accum4(abcd):  1.9999999999999996E+00 (3FFFFFFFFFFFFFFE)
     [128b ref] :  1.9999999999999996E+00 (diff:  0.00E+00)
    accum4(cdab):  2.2204460492503126E-16 (3CAFFFFFFFFFFFFE)
     [128b ref] :  2.2204460492503126E-16 (diff:  0.00E+00)
```

### Cray Intolerant
```
    a*b  +  c*d :  0.0000000000000000E+00 (0000000000000000)
    c*d  +  a*b :  0.0000000000000000E+00 (0000000000000000)
   (a*b) + (c*d):  0.0000000000000000E+00 (0000000000000000)
   (c*d) + (a*b):  0.0000000000000000E+00 (0000000000000000)
    a*b  + (c*d):  0.0000000000000000E+00 (0000000000000000)
    c*d  + (a*b):  0.0000000000000000E+00 (0000000000000000)
   (a*b) +  c*d :  0.0000000000000000E+00 (0000000000000000)
   (c*d) +  a*b :  0.0000000000000000E+00 (0000000000000000)
    chain(abcd) :  9.9999999999999978E-01 (3FEFFFFFFFFFFFFE)
    chain(cdab) : -1.0000000000000000E+00 (BFF0000000000000)
    nested(abcd): -9.9999999999999978E-01 (BFEFFFFFFFFFFFFE)
    nested(cdab):  1.0000000000000002E+00 (3FF0000000000001)
    ring(abcd)  : -4.4408920985006262E-16 (BCC0000000000000)
    ring(cdab)  : -2.2204460492503131E-16 (BCB0000000000000)
    cross(abcd) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    cross(cdab) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    accum(abcd) :  4.4408920985006262E-16 (3CC0000000000000)
    accum(cdab) :  0.0000000000000000E+00 (0000000000000000)
    poly(abcd)  :  1.0000000000000004E+00 (3FF0000000000002)
    poly(cdab)  :  1.0000000000000000E+00 (3FF0000000000000)
    accum(abcd) :  4.4408920985006262E-16 (3CC0000000000000)
     [128b ref] :  4.4408920985006262E-16 (diff:  0.00E+00)
    accum(cdab) :  0.0000000000000000E+00 (0000000000000000)
     [128b ref] :  4.9303806576313238E-32 (diff:  4.93E-32)
    accum4(abcd):  1.9999999999999996E+00 (3FFFFFFFFFFFFFFE)
     [128b ref] :  1.9999999999999996E+00 (diff:  0.00E+00)
    accum4(cdab):  2.2204460492503131E-16 (3CB0000000000000)
     [128b ref] :  2.2204460492503126E-16 (diff:  4.93E-32)
```

### Cray Tolerant
```
    a*b  +  c*d :  0.0000000000000000E+00 (0000000000000000)
    c*d  +  a*b :  0.0000000000000000E+00 (0000000000000000)
   (a*b) + (c*d):  0.0000000000000000E+00 (0000000000000000)
   (c*d) + (a*b):  0.0000000000000000E+00 (0000000000000000)
    a*b  + (c*d):  0.0000000000000000E+00 (0000000000000000)
    c*d  + (a*b):  0.0000000000000000E+00 (0000000000000000)
   (a*b) +  c*d :  0.0000000000000000E+00 (0000000000000000)
   (c*d) +  a*b :  0.0000000000000000E+00 (0000000000000000)
    chain(abcd) :  9.9999999999999978E-01 (3FEFFFFFFFFFFFFE)
    chain(cdab) : -1.0000000000000000E+00 (BFF0000000000000)
    nested(abcd): -9.9999999999999978E-01 (BFEFFFFFFFFFFFFE)
    nested(cdab):  1.0000000000000002E+00 (3FF0000000000001)
    ring(abcd)  : -4.4408920985006262E-16 (BCC0000000000000)
    ring(cdab)  : -2.2204460492503131E-16 (BCB0000000000000)
    cross(abcd) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    cross(cdab) : -9.9999999999999956E-01 (BFEFFFFFFFFFFFFC)
    accum(abcd) :  4.4408920985006262E-16 (3CC0000000000000)
    accum(cdab) :  4.9303806576313238E-32 (3970000000000000)
    poly(abcd)  :  1.0000000000000004E+00 (3FF0000000000002)
    poly(cdab)  :  1.0000000000000000E+00 (3FF0000000000000)
    accum(abcd) :  4.4408920985006262E-16 (3CC0000000000000)
     [128b ref] :  4.4408920985006262E-16 (diff:  0.00E+00)
    accum(cdab) :  4.9303806576313238E-32 (3970000000000000)
     [128b ref] :  4.9303806576313238E-32 (diff:  0.00E+00)
    accum4(abcd):  1.9999999999999996E+00 (3FFFFFFFFFFFFFFE)
     [128b ref] :  1.9999999999999996E+00 (diff:  0.00E+00)
    accum4(cdab):  2.2204460492503126E-16 (3CAFFFFFFFFFFFFE)
     [128b ref] :  2.2204460492503126E-16 (diff:  0.00E+00)
```


## Discussion


Fused multiply-add operations (FMAs) combine the addition and multiplication of an expression like `a*b + c into a single instruction.  If the calculation is sufficiently pipelined, they can be computed in a single CPU cycle.  Like most numerical operations, FMAs can be vectorized, computing multiple values per cycle.  In many devices, the FMA is used as the unit of computation when measuring peak numerical performance.

FMAs present challenges for numerical models which require floating point operations to be bit-reproducible.  Floating point operations are well-known to be non-associative; for example, the computation of `s`

` s = a + b + c ` is understood to be ambiguous, and could represent either
` t = a + b;   s = t + c`  or  `t = b + c;   s = a + t`

The values of `s` are equivalent in algebraic arithmetic, but not necessarily in floating point arithmetic, where an increase in the magnitude of the sum may cause trailing bits to be lost, if not ignored entirely.

As in algebraic arithmetic, the order of operations in many programming languages is typically imposed by requiring the integrity of parentheses.
For example ` s = (a + b) + c ` requires that `a + b` be computed before adding the value of `c`.

For summation, this eliminates any ambiguity in the result.

Mixed-operator expressions typically introduce an order of operations. In the following expression
`s = a*b + c*d` multiplication is understood to precede addition, and the expression is evaluated as:
```
   t1 = a * b
   t2 = c * d
   s = t1 + t2
```
The order of operations is not ambiguous with floating point addition and multiplication.  But this is not the case with FMAs, which present two solutions:

Group the first operand of the addition:
```
   t = a * b
   s = t + c * d
```
Or, group the second operand of the addition:
```
   t = c * d
   s = a * b + t
```

Each solution follows different rules, and produces different results.

In principle, this could be resolved with parentheses; that is,
```
   s = a*b + (c*d)
```
should unambiguously compute `c*d` before applying the FMA.  However, this is
not the case in some of the tested compilers, which appear to aggressively
apply FMAs where possible where the result is mathematically equivalent.

---

The current Fortran standard gives us remarkably ambiguous instruction:

```
    The execution of any numeric operation whose result is not defined by the
    arithmetic used by the processor is prohibited.

    Raising a negative real value to a real power is prohibited.

    Once the interpretation of a numeric intrinsic operation is established,
    the processor may evaluate any mathematically equivalent expression,
    provided that the integrity of parentheses is not violated.

    Two expressions of a numeric type are mathematically equivalent if,
    for all possible values of their primaries, their mathematical values
    are equal.
    
    However, mathematically equivalent expressions of numeric type
    can produce different computational results.
```

Does `provided the integrity of parentheses is not violated` apply to the mathematical
equivalence, or the result of computational ordering? As the topic of the statement
appears to be mathematical equivalent expressions, it could reasonably be interpreted as allowing
```
  s = (a + b) + c
```
to be lowered into *any form* that results in a value which is equivalent to the listed operation,
as the integerity of the parentheses are not violated in `s` for any valid mathematical
result. That is to say, "Two expressions of a numeric type are mathematically equivalent if,
for all possible values of their primaries, their mathematical values are equal".

The final `However, [...]` statement in the standard here lends credence to this interpretation,
as there is no instruction stating that we must consider the mathematical AND computational results
for equivalence - only a warning that computaional results may differ than pen-and-paper maths.

---

This is still under investigation, and produces different results with different
compilers.


Contact
-------

Initial Author: Marshall Ward <marshall.ward@noaa.gov>
Update by:      Ted Johnson <tedmjohnson@protonmail.com>
