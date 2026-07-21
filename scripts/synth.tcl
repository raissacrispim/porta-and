# ============================================================
# Script de Síntese - SAED32_EDK
# Suporte a SystemVerilog (.sv)
# ============================================================

# 1. CARREGAR CONFIGURAÇÃO
source ./scripts/.synopsys_dc.setup

# 2. LER O ARQUIVO RTL (SYSTEMVERILOG)
analyze -format sverilog ./rtl/porta_and.sv

# 3. ELABORAR O DESIGN
elaborate porta_and

# 4. LINKAR O DESIGN
link

# 5. GERAR O ARQUIVO DE NETLIST NÃO MAPEADO (opcional/debug)
write_file -format verilog -hier -out netlist/porta_and_nao_mapeada.v

# 6. CARREGAR CONSTRAINTS
read_sdc scripts/constraints.sdc

# ============================================================
# 7. SINTESE
# ============================================================
puts "\n============================================================"
puts "INICIANDO SINTESE (SystemVerilog)..."
puts "============================================================"

compile_ultra

# ============================================================
# 8. RELATORIOS POS-SINTESE
# ============================================================
puts "\n============================================================"
puts "RELATORIOS POS-SINTESE"
puts "============================================================"

report_area -hierarchy > reports/area_pos.rpt
puts "-> Area: Relatorio salvo em: reports/area_pos.rpt"

report_timing > reports/timing_relatorio.rpt
puts "-> Timing: Relatorio salvo em: reports/timing_relatorio.rpt"

report_power > reports/power.rpt
puts "-> Power: Relatorio salvo em: reports/power.rpt"

report_constraint -all_violators -max_delay > reports/setup_violations.rpt
puts "-> Setup Violations: Relatorio salvo em: reports/setup_violations.rpt"

report_constraint -all_violators -min_delay > reports/hold_violations.rpt
puts "-> Hold Violations: Relatorio salvo em: reports/hold_violations.rpt"

# ============================================================
# 9. EXPORTAR NETLIST E BANCO DE DADOS
# ============================================================
write -format verilog -hierarchy -output netlist/porta_and_mapeada.v
puts "\n-> Netlist Verilog salvo em: netlist/porta_and_mapeada.v"

write -format ddc -hierarchy -output netlist/porta_and_mapeada.ddc
puts "-> Design DDC salvo em: netlist/porta_and_mapeada.ddc"
