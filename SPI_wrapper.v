module SPI_wrapper (MOSI,MISO,SS_n, clk, rst_n);
	input MOSI, SS_n, clk, rst_n;
	output MISO;
	wire [9:0] rx_data;
	wire [7:0] tx_data;
	wire rx_valid, tx_valid;
	reg [9:0] rx_data_buf;
    reg       rx_valid_buf;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rx_data_buf <= 0;
            rx_valid_buf <= 0;
            

        end else begin
            rx_data_buf <= rx_data;
            rx_valid_buf <= rx_valid;

        end
    end

	Single_Port_synch_ram ram1(.clk(clk),.rst_n(rst_n),.din(rx_data_buf),.dout(tx_data),.rx_valid(rx_valid_buf),.tx_valid(tx_valid));
	spi dut(.clk(clk),.rst_n(rst_n),.rx_data(rx_data),.rx_valid(rx_valid),.tx_data(tx_data),.tx_valid(tx_valid),.MOSI(MOSI),.MISO(MISO),.SS_n(SS_n));

endmodule 