module SPItest();
reg clk,rst_n,MOSI,SS_n;
wire MISO;
reg [9:0] data_to_send;
reg [9:0] data_to_send_wad;   
reg [9:0] expected_data_read;  
reg [9:0] address_to_read;  
SPI_wrapper dut(.clk(clk),.rst_n(rst_n),.MOSI(MOSI),.SS_n(SS_n),.MISO(MISO));
initial begin 
    clk=0;
    forever begin 
        #1 clk=~clk;
    end 
end 
initial begin
        $readmemh("mem.dat",dut.ram1.mem);
        rst_n = 0;    
        SS_n = 1;     
        MOSI = 0;    
        data_to_send= 10'b01_00000010;  
        data_to_send_wad= 10'b00_00001011;  
        expected_data_read = 10'b11_10000010;  
        address_to_read = 10'b10_00000011; 

        repeat(5)@(negedge clk);
        rst_n = 1;   
        @(negedge clk);
        if (MISO !=0) begin
            $display("Error");
            $stop;
        end
        SS_n = 0;     
        @(negedge clk);
        MOSI=0;
        @(negedge clk);
        MOSI = data_to_send_wad[9];  
        @(negedge clk);
        MOSI = data_to_send_wad[8];  
        @(negedge clk);       
        MOSI = data_to_send_wad[7];  
        @(negedge clk);
        MOSI = data_to_send_wad[6]; 
        @(negedge clk);
        MOSI = data_to_send_wad[5];  
        @(negedge clk);
        MOSI = data_to_send_wad[4];  
        @(negedge clk);
        MOSI = data_to_send_wad[3];  
        @(negedge clk);
        MOSI = data_to_send_wad[2];  
        @(negedge clk);
        MOSI = data_to_send_wad[1];  
        @(negedge clk);
        MOSI = data_to_send_wad[0];  
        @(negedge clk);
        if (MISO != 1'b0) begin
            $display("Error ");
            $stop;
        end 
        SS_n=1;
        repeat(2)@(negedge clk);
        SS_n = 0;   
        @(negedge clk); 
        MOSI=0;
        @(negedge clk);
        MOSI = data_to_send[9];  
        @(negedge clk);
        MOSI = data_to_send[8];  
        @(negedge clk);
        MOSI = data_to_send[7];   
        @(negedge clk);
        MOSI = data_to_send[6];   
        @(negedge clk);
        MOSI = data_to_send[5];   
        @(negedge clk);
        MOSI = data_to_send[4];   
        @(negedge clk);
        MOSI = data_to_send[3];   
        @(negedge clk);
        MOSI = data_to_send[2];   
        @(negedge clk);
        MOSI = data_to_send[1];   
        @(negedge clk);
        MOSI = data_to_send[0];   
        
        @(negedge clk);

         
        if (MISO != 1'b0) begin
            $display("Error ");
            $stop;
        end
        SS_n=1;
        repeat(2)@(negedge clk);
        SS_n = 0; 
        @(negedge clk); 
        MOSI=1;
        @(negedge clk);
        MOSI = address_to_read[9];  
        @(negedge clk);
        MOSI = address_to_read[8];  
        @(negedge clk);
        MOSI = address_to_read[7];   
        @(negedge clk);
        MOSI = address_to_read[6];   
        @(negedge clk);
        MOSI = address_to_read[5];   
        @(negedge clk);
        MOSI = address_to_read[4];   
        @(negedge clk);
        MOSI = address_to_read[3];   
        @(negedge clk);
        MOSI = address_to_read[2];   
        @(negedge clk);
        MOSI = address_to_read[1];   
        @(negedge clk);
        MOSI = address_to_read[0];   
        @(negedge clk);
        if (MISO != 0) begin
            $display("Error");
            $stop;
        end
        SS_n=1;
        repeat(2)@(negedge clk);
        SS_n = 0;  
        @(negedge clk);
        MOSI = 1;  
        @(negedge clk);
        MOSI = expected_data_read[9];
        @(negedge clk);
        MOSI = expected_data_read[8];
        @(negedge clk);
        MOSI = expected_data_read[7];   
        @(negedge clk);
        MOSI = expected_data_read[6];   
        @(negedge clk);
        MOSI = expected_data_read[5];   
        @(negedge clk);
        MOSI = expected_data_read[4];   
        @(negedge clk);
        MOSI = expected_data_read[3];   
        @(negedge clk);
        MOSI = expected_data_read[2];   
        @(negedge clk);
        MOSI = expected_data_read[1];   
        @(negedge clk);
        MOSI = expected_data_read[0];   
        repeat(20)@(negedge clk);
        SS_n=1;
        repeat(2)@(negedge clk);
        SS_n = 0;  
        @(negedge clk);
        MOSI = 0;  
        @(negedge clk);
        MOSI = data_to_send_wad[9];  
        @(negedge clk);
        MOSI = data_to_send_wad[8];  
        @(negedge clk);       
        MOSI = data_to_send_wad[7];  
        @(negedge clk);
        MOSI = data_to_send_wad[6]; 
        @(negedge clk);
        MOSI = data_to_send_wad[5];  
        @(negedge clk);
        MOSI = data_to_send_wad[4];  
        @(negedge clk);
        MOSI = data_to_send_wad[3];  
        @(negedge clk);
        MOSI = data_to_send_wad[2];  
        @(negedge clk);
        MOSI = data_to_send_wad[1];  
        @(negedge clk);
        MOSI = data_to_send_wad[0];  
        repeat(6)@(negedge clk); 
        $stop;
end
endmodule

