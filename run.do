vlib work
vlog spi.v ram.v SPI_wrapper.v SPItest.v
vsim -voptargs=+acc work.SPItest
add wave *
run -all
#quit -sim