current_design uart_top

# Clock
create_clock -name core_clock -period 20.0 [get_ports clk]

# Clock uncertainty
set_clock_uncertainty -setup 0.2 [get_clocks core_clock]
set_clock_uncertainty -hold 0.05 [get_clocks core_clock]

# Input delay: synchronous inputs
set_input_delay 2.0 -clock core_clock \
    [get_ports {tx_data[*] tx_valid}]

# Output delay
set_output_delay 2.0 -clock core_clock \
    [get_ports {tx_ready tx rx_data[*] rx_valid rx_errors[*] rx_byte_count[*]}]

# Asynchronous input paths
set_false_path -from [get_ports rx]
set_false_path -from [get_ports rst_n]
