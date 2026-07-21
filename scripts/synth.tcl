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
write_file -format verilog -hier -out porta_and_nao_mapeada.v

# 6. CARREGAR CONSTRAINTS
read_sdc scripts/constraints.sdc

# 7. SÍNTESE
puts "\n============================================================"
puts "INICIANDO SÍNTESE (SystemVerilog)..."
puts "============================================================"
compile_ultra

# 8. RELATÓRIOS PÓS-SÍNTESE
puts "\n============================================================"
puts "RELATÓRIOS PÓS-SÍNTESE"
puts "============================================================"

# Relatório de área
report_area -hierarchy > area_pos.rpt
puts "\n[Área] Relatório salvo em: area_pos.rpt"

# Relatório de timing (setup)
report_timing > timing_relatorio.rpt
puts "[Timing] Relatório salvo em: timing_relatorio.rpt"

# Relatório de power
report_power > power.rpt
puts "[Power] Relatório salvo em: power.rpt"

# Relatório de violações de setup
report_constraint -all_violators -check_type setup > setup_violations.rpt
puts "[Setup Violations] Relatório salvo em: setup_violations.rpt"

# Relatório de violações de hold
report_constraint -all_violators -check_type hold > hold_violations.rpt
puts "[Hold Violations] Relatório salvo em: hold_violations.rpt"

# 9. EXPORTAR NETLIST
# Formato Verilog (para simulação e P&R)
write -format verilog -hierarchy -output porta_and_mapeada.v
puts "\n[Netlist] Verilog salvo em: porta_and_mapeada.v"

# Formato DDC (binário Synopsys, mais rápido para ICC2)
write -format ddc -hierarchy -output porta_and_mapeada.ddc
puts "[Netlist] DDC salvo em: porta_and_mapeada.ddc"

# 10. SALVAR DESIGN EM MEMÓRIA
save_designs -force porta_and.db
puts "[Design] Salvo em: porta_and.db"

# 11. FINALIZAR
puts "\n============================================================"
puts "SÍNTESE CONCLUÍDA COM SUCESSO!"
puts "============================================================"
puts "Arquivos gerados:"
puts "  - porta_and_mapeada.v (netlist Verilog)"
puts "  - porta_and_mapeada.ddc (netlist DDC)"
puts "  - area_pos.rpt (área)"
puts "  - timing_relatorio.rpt (timing)"
puts "  - power.rpt (potência)"
puts "============================================================"
