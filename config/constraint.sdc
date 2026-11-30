create_clock -name clk -period 20.0 [get_ports clk]

set_input_delay 4.0 -clock clk -add_delay [get_ports {m_req m_we m_addr[*] m_wdata[*] m_be[*] ext_rdata[*] ext_ready[*] ram_rdata[*] rst}]

set_output_delay 4.0 -clock clk -add_delay [get_ports {m_rdata[*] m_ready m_err ext_req[*] ext_we ext_addr[*] ext_wdata[*] ext_be[*] ram_re ram_we ram_addr[*] ram_wdata[*] ram_be[*]}]
