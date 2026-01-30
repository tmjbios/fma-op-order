# Makefile with multiple compiler configuration targets
# Tested with craype-X86-genoa module loaded
# on a AMD EPYC 9654, AMD EPYC 7742, and
# AMD Ryzen 9 7950X platforms.

# Global optimization level (can be overridden, e.g., OPTIMIZE="-O3" or OPTIMIZE="-O0")
OPTIMIZE ?= -O3

# Check which compilers are available
FTN_EXISTS      := $(shell command -v ftn      2>/dev/null)
GFORTRAN_EXISTS := $(shell command -v gfortran 2>/dev/null)
FLANG_EXISTS    := $(shell command -v flang    2>/dev/null)
IFX_EXISTS      := $(shell command -v ifx      2>/dev/null)

# Build list of available compiler targets
ALL_TARGETS :=
ifneq ($(FTN_EXISTS),)
    ALL_TARGETS += cray
endif
ifneq ($(GFORTRAN_EXISTS),)
    ALL_TARGETS += gfortran
endif
ifneq ($(FLANG_EXISTS),)
    ALL_TARGETS += flang
endif
ifneq ($(IFX_EXISTS),)
    ALL_TARGETS += ifx
endif

# Phony targets for different compiler configurations
.PHONY: help all cray cray-default cray-intolerant cray-tolerant cray-nofma cray-fma \
        flang flang-default flang-fma flang-nofma \
        gfortran gfortran-default gfortran-fma gfortran-nofma \
        ifx ifx-default ifx-fma ifx-nofma clean

# Help target
help:
	@echo "Available build targets:"
	@echo ""
	@echo "  all                : Build with all available compilers"
	@echo ""
	@echo "Cray FTN targets:"
	@echo "  cray               : Build all Cray FTN targets"
	@echo "  cray-default       : -sdefault64"
	@echo "  cray-intolerant    : -sdefault64 -hflex_mp=intolerant"
	@echo "  cray-tolerant      : -sdefault64 -hflex_mp=tolerant"
	@echo "  cray-nofma         : -sdefault64 -hflex_mp=tolerant -hnofma"
	@echo "  cray-fma           : -sdefault64 -hflex_mp=tolerant -hfma"
	@echo ""
	@echo "Flang targets:"
	@echo "  flang              : Build all Flang targets"
	@echo "  flang-default      : -march=native -fdefault-real-8 -fdefault-integer-8"
	@echo "  flang-fma          : -march=native -fdefault-real-8 -fdefault-integer-8 -ffp-contract=fast"
	@echo "  flang-nofma        : -march=native -fdefault-real-8 -fdefault-integer-8 -ffp-contract=off"
	@echo ""
	@echo "GFortran targets:"
	@echo "  gfortran           : Build all GFortran targets"
	@echo "  gfortran-default   : -march=native -fdefault-real-8"
	@echo "  gfortran-fma       : -march=native -fdefault-real-8 -mfma"
	@echo "  gfortran-nofma     : -march=native -fdefault-real-8 -mno-fma"
	@echo ""
	@echo "Intel Fortran (ifx) targets:"
	@echo "  ifx                : Build all ifx targets"
	@echo "  ifx-default        : -march=native -r8"
	@echo "  ifx-fma            : -march=native -r8 -mfma"
	@echo "  ifx-nofma          : -march=native -r8 -mno-fma"
	@echo ""
	@echo "Other targets:"
	@echo "  clean              : Remove build artifacts"
	@echo "  fma.s              : Generate assembly for fma.f90"
	@echo ""
	@echo "Environment variables:"
	@echo "  OPTIMIZE           : Optimization level (e.g., OPTIMIZE=\"-O3\" make gfortran)"

# Build with all available compilers
all: $(ALL_TARGETS)

# Build all cray targets
cray: cray-default cray-intolerant cray-tolerant cray-nofma cray-fma

# Build all flang targets
flang: flang-default flang-nofma flang-fma

# Build all gfortran targets
gfortran: gfortran-default gfortran-nofma gfortran-fma

# Build all ifx targets
ifx: ifx-default ifx-nofma ifx-fma

# Cray FTN targets
cray-default:
	$(RM) *.o *.mod
	@$(MAKE) cray-default.exe FC=ftn FCFLAGS="$(OPTIMIZE) -sdefault64"
	ftn -c $(OPTIMIZE) -sdefault64 -S fma.f90
	mv fma.s fma-cray-default.s

cray-intolerant:
	$(RM) *.o *.mod
	@$(MAKE) cray-intolerant.exe FC=ftn FCFLAGS="$(OPTIMIZE) -sdefault64 -hflex_mp=intolerant"
	ftn -c $(OPTIMIZE) -sdefault64 -hflex_mp=intolerant -S fma.f90
	mv fma.s fma-cray-intolerant.s

cray-tolerant:
	$(RM) *.o *.mod
	@$(MAKE) cray-tolerant.exe FC=ftn FCFLAGS="$(OPTIMIZE) -sdefault64 -hflex_mp=tolerant"
	ftn -c $(OPTIMIZE) -sdefault64 -hflex_mp=tolerant -S fma.f90
	mv fma.s fma-cray-tolerant.s

cray-nofma:
	$(RM) *.o *.mod
	@$(MAKE) cray-nofma.exe FC=ftn FCFLAGS="$(OPTIMIZE) -sdefault64 -hflex_mp=tolerant -hnofma"
	ftn -c $(OPTIMIZE) -sdefault64 -hflex_mp=tolerant -hnofma -S fma.f90
	mv fma.s fma-cray-nofma.s

cray-fma:
	$(RM) *.o *.mod
	@$(MAKE) cray-fma.exe FC=ftn FCFLAGS="$(OPTIMIZE) -sdefault64 -hflex_mp=tolerant -hfma"
	ftn -c $(OPTIMIZE) -sdefault64 -hflex_mp=tolerant -hfma -S fma.f90
	mv fma.s fma-cray-fma.s

# Flang target
flang-default:
	$(RM) *.o *.mod
	@$(MAKE) flang-default.exe FC=flang FCFLAGS="$(OPTIMIZE) -march=native -fdefault-real-8 -fdefault-integer-8"
	flang $(OPTIMIZE) -march=native -fdefault-real-8 -fdefault-integer-8 -S fma.f90
	mv fma.s fma-flang-default.s

flang-fma:
	$(RM) *.o *.mod
	@$(MAKE) flang-fma.exe FC=flang FCFLAGS="$(OPTIMIZE) -march=native -fdefault-real-8 -fdefault-integer-8 -ffp-contract=fast"
	flang $(OPTIMIZE) -march=native -fdefault-real-8 -fdefault-integer-8 -ffp-contract=fast -S fma.f90
	mv fma.s fma-flang-fma.s

flang-nofma:
	$(RM) *.o *.mod
	@$(MAKE) flang-nofma.exe FC=flang FCFLAGS="$(OPTIMIZE) -march=native -fdefault-real-8 -fdefault-integer-8 -ffp-contract=off"
	flang $(OPTIMIZE) -march=native -fdefault-real-8 -fdefault-integer-8 -ffp-contract=off -S fma.f90
	mv fma.s fma-flang-nofma.s

# GFortran targets
gfortran-default:
	$(RM) *.o *.mod
	@$(MAKE) gfortran-default.exe FC=gfortran FCFLAGS="$(OPTIMIZE) -march=native -fdefault-real-8"
	gfortran -c $(OPTIMIZE) -march=native -fdefault-real-8 -S fma.f90
	mv fma.s fma-gfortran-default.s

gfortran-fma:
	$(RM) *.o *.mod
	@$(MAKE) gfortran-fma.exe FC=gfortran FCFLAGS="$(OPTIMIZE) -march=native -fdefault-real-8 -mfma"
	gfortran -c $(OPTIMIZE) -march=native -fdefault-real-8 -mfma -S fma.f90
	mv fma.s fma-gfortran-fma.s

gfortran-nofma:
	$(RM) *.o *.mod
	@$(MAKE) gfortran-nofma.exe FC=gfortran FCFLAGS="$(OPTIMIZE) -march=native -fdefault-real-8 -mno-fma"
	gfortran -c $(OPTIMIZE) -march=native -fdefault-real-8 -mno-fma -S fma.f90
	mv fma.s fma-gfortran-nofma.s

# Intel Fortran targets
ifx-default:
	$(RM) *.o *.mod
	@$(MAKE) ifx-default.exe FC=ifort FCFLAGS="$(OPTIMIZE) -march=native -r8"
	ifx -c $(OPTIMIZE) -march=native -r8 -S fma.f90
	mv fma.s fma-ifx-default.s

ifx-fma:
	$(RM) *.o *.mod
	@$(MAKE) ifx-fma.exe FC=ifort FCFLAGS="$(OPTIMIZE) -march=native -r8 -mfma"
	ifx -c $(OPTIMIZE) -march=native -r8 -mfma -S fma.f90
	mv fma.s fma-ifx-fma.s

ifx-nofma:
	$(RM) *.o *.mod
	@$(MAKE) ifx-nofma.exe FC=ifort FCFLAGS="$(OPTIMIZE) -march=native -r8 -mno-fma"
	ifx -c $(OPTIMIZE) -march=native -r8 -mno-fma -S fma.f90
	mv fma.s fma-ifx-nofma.s

# NVIDIA Fortran targets
#nvfortran:
#	@$(MAKE) a.out FC=nvfortran FCFLAGS="-O0 -r8"
#	nvfortran -c -O0 -r8 -S -o fma-nvfortran.s fma.f90
#
#nvfortran-nofma:
#	@$(MAKE) a.out FC=nvfortran FCFLAGS="-O0 -Mnofma -r8"
#	nvfortran -c -O0 -Mnofma -r8 -S -o fma-nvfortran-nofma.s fma.f90
#
#nvfortran-fma:
#	@$(MAKE) a.out FC=nvfortran FCFLAGS="-O0 -Mfma -r8"
#	nvfortran -c -O0 -Mfma -r8 -S -o fma-nvfortran-fma.s fma.f90

# Build rules
%.exe: main.o fma.o
	$(FC) -o $@ $^

main.o: fma.o

%.o: %.f90
	$(FC) -c $(FCFLAGS) -o $@ $<

fma.s: fma.f90
	$(FC) -c $(FCFLAGS) -S  $<

clean:
	$(RM) *.exe *.o *.mod fma.s fma-*.s
