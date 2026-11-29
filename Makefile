# Toolchain Variables
AS = riscv64-unknown-elf-as
LD = riscv64-unknown-elf-ld
OBJCOPY = riscv64-unknown-elf-objcopy

ASFLAGS = -march=rv32i -mabi=ilp32
LDFLAGS = -m elf32lriscv -Ttext=0x1000

# Source Files
RTL_SRCS = rtl/rv32i_pkg.sv \
           rtl/top.sv \
           rtl/cpu.sv \
           rtl/control.sv \
           rtl/alu.sv \
           rtl/imm_gen.sv \
           rtl/branch_cmp.sv

TB_SRC = tb/cpu_tb.sv

# List of all assembly programs to compile
PROGS = test_alu_r test_alu_i test_upper test_load_store test_branch test_jump rv32i_test blink
TXT_FILES = $(addprefix programs/build/, $(addsuffix .txt, $(PROGS)))


# Targets
.PHONY: all build asm sim test prog clean

all: test

build:
	if not exist build mkdir build
	if not exist programs\build mkdir programs\build

asm: build $(TXT_FILES)

# Pattern rules for assembly compilation pipeline
programs/build/%.o: programs/%.s
	$(AS) $(ASFLAGS) -o $@ $<

programs/build/%.elf: programs/build/%.o
	$(LD) $(LDFLAGS) -o $@ $<

programs/build/%.hex: programs/build/%.elf
	$(OBJCOPY) -O verilog $< $@

programs/build/%.txt: programs/build/%.hex
	python tools/bin2mem.py $< $@

# Sim: Compile SystemVerilog RTL and testbench with Icarus Verilog
sim: build
	iverilog -g2012 -o build/cpu_sim.vvp $(TB_SRC) $(RTL_SRCS)

# Test: Run the Icarus Verilog simulation
test: asm sim
	vvp build/cpu_sim.vvp +EXPECT=programs/test_alu_i.expect

# Prog: Synthesize with Yosys and program the iceBlinkPico board
prog: asm
	yosys -p "synth_ice40 -top top -json build/top.json" $(RTL_SRCS)
	nextpnr-ice40 --pico --json build/top.json --pcf iceBlinkPico.pcf --asc build/top.asc
	icepack build/top.asc build/top.bin
	iceprog build/top.bin

# Clean: Remove all generated files (Windows compatible)
clean:
	del /s /q build\* programs\build\*