module Single_Port_synch_ram (clk, rst_n, din, rx_valid, dout, tx_valid);
    parameter MEM_DEPTH=256;
    parameter ADDR_SIZE=8;
    input [9:0] din;
    input clk, rst_n, rx_valid;
    output reg [7:0]dout;
    output reg tx_valid;
    reg [7:0] add_wr;
    reg [7:0] add_rd;
    reg [7:0] mem [MEM_DEPTH-1:0];

    always @(posedge clk) begin
        if(~rst_n) begin
            dout<=0;
            tx_valid<=0;
        end 
        else begin
            if(rx_valid) begin
                case (din[9:8])
                2'b00:begin
                    
                        add_wr<=din[7:0];
                        tx_valid<=0;
                end 
                2'b01:begin
                    
                        mem[add_wr]<=din[7:0];
                        tx_valid<=0;
                end
                2'b10:begin
                    
                        add_rd<=din[7:0];
                        tx_valid<=0;
                end
                2'b11:begin
                        tx_valid<=1;
                        dout<=mem[add_rd];
                       
                   
                end
                endcase
            end
            
        end
    end

endmodule
