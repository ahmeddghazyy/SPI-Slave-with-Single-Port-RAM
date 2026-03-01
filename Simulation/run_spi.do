vlib work
vlog spi.v final_project_ram.v SPI_wrapper.v
vsim -voptargs=+acc work.SPItest
add wave *
run -all
#quit -sim