# Design configuration for OpenROAD-flow-scripts (ORFS).
# Paths are relative to the ORFS flow/ directory, where make is invoked.
export DESIGN_NAME = uart_top
export PLATFORM    = nangate45

export VERILOG_FILES = ./designs/nangate45/uart_top/rtl/uart_top.v
export SDC_FILE      = ./designs/nangate45/uart_top/constraints/uart.sdc

# Physical design
export CORE_UTILIZATION = 40
export PLACE_DENSITY    = 0.60

# Clock (also defined in the SDC; kept in sync here)
export CLOCK_PERIOD = 20.0

# Timing optimization: repair until TNS is fully closed
export TNS_END_PERCENT = 100
