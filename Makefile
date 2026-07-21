# ==========================================
# Diretórios
# ==========================================
RTL_DIR     = rtl
TB_DIR      = tb
NETLIST_DIR = netlist

# ==========================================
# Arquivos RTL e Testbench
# ==========================================
RTL_FILES    = $(RTL_DIR)/porta_and.sv
TB_FILES     = $(TB_DIR)/tb_porta_and.sv
NETLIST_FILE = $(NETLIST_DIR)/porta_and_mapeada.v

# Biblioteca da tecnologia SAED32 (células padrão)
TECH_LIB     = /Tools/PDK/SAED32/EDK_Digital/lib/stdcell_rvt/verilog/saed32nm.v

# Top module do testbench
TOP          = tb_porta_and

# ==========================================
# 1. Simulação RTL (Pré-Síntese)
# ==========================================
syntax:
	vlogan -full64 -sverilog -kdb +lint=all $(RTL_FILES) $(TB_FILES)

compile: syntax
	vcs -full64 -debug_access+all -kdb $(TOP)

run: compile
	./simv

# ==========================================
# 2. Simulação Pós-Síntese (Gate-Level)
# ==========================================
post_synth_syntax:
	vlogan -full64 -sverilog -kdb +lint=all $(TECH_LIB) $(NETLIST_FILE) $(TB_FILES)

post_synth_compile: post_synth_syntax
	vcs -full64 -debug_access+all -kdb $(TOP)

post_synth_sim: post_synth_compile
	./simv

# ==========================================
# 3. Síntese Lógica (Design Compiler)
# ==========================================
synth:
	mkdir -p reports netlist
	dc_shell -f scripts/synth.tcl | tee synth.log

# ==========================================
# 4. Visualização de Ondas
# ==========================================
wave:
	verdi -ssf waves.fsdb &

# ==========================================
# 5. Limpeza de Arquivos Temporários
# ==========================================
clean:
	rm -rf \
		csrc \
		simv* \
		*.daidir \
		novas* \
		AN.DB \
		ucli.key \
		verdi* \
		DVEfiles \
		.vlogan* \
		*.fsdb \
		*.log
