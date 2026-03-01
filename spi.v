module spi (clk,rst_n,MOSI,MISO,SS_n,rx_data,rx_valid,tx_data,tx_valid);
	parameter IDLE=3'b000;
	parameter CHK_CMD=3'b001;
	parameter WRITE=3'b010;
	parameter READ_ADD=3'b011;
	parameter READ_DATA=3'b100;
	input clk, rst_n, MOSI, SS_n;
	input tx_valid;
	input [7:0] tx_data;	
	output reg [9:0] rx_data;
	output reg rx_valid;
	output reg MISO;
	reg MISO_reg;
	
	reg [9:0]temp_reg, temp_reg1;
	reg [7:0] temp_reg2;
	reg chk_data;
	reg [3:0] cnt_wr,cnt_rd,cnt1,cnt2;
	(* fsm_encoding = "gray" *)
	reg [2:0] cs,ns;

	//state memory
	always @(posedge clk) begin
		if(~rst_n) begin 
			cs <= IDLE;
			
	    end
		else 
			cs <= ns;
	end

	//next state
	always @(cs, SS_n, MOSI) begin 
		case (cs)
			IDLE:begin
			 
			 if (~SS_n) 
			  	ns=CHK_CMD;
			 else
			 	ns=IDLE;
			end

			CHK_CMD:
			 if (~(SS_n||MOSI)) 
			 	ns=WRITE;
			 else if (MOSI&&(~(SS_n))) begin
			 	if (~chk_data)
			 		ns=READ_ADD;
			 	else
			 		ns=READ_DATA;
			 end
			 else
			 	ns=IDLE;

			WRITE:
			 if(SS_n)
			 	ns=IDLE;
			 else
			 	ns=WRITE;

			READ_ADD: begin
			 
			 if(SS_n)
			 	ns=IDLE;
			 else
			 	ns=READ_ADD;
            end

			READ_DATA:
			 if(SS_n)
			 	ns=IDLE;
			 else
			 	ns=READ_DATA;

			default: ns=IDLE;
		endcase
	end

	//output logic
	always @(posedge clk) begin
		case (cs)
			IDLE:begin
				rx_valid<=0;
				cnt_wr<=0;
			    cnt_rd<=0;
			    cnt1<=0;
			    cnt2<=0;
				if (~rst_n) begin
			      rx_data<=0;
			      chk_data<=0;
			      temp_reg<=0;
			      temp_reg1<=0;
			      temp_reg2<=0;
			      
			      MISO_reg<=0;
			    end
			end

			WRITE:begin
				rx_valid<=0;
				 
				if(cnt_wr==10) begin
					 
					rx_data<=temp_reg;
					rx_valid<=~rx_valid;
					cnt_wr<=0;
				end

				else begin
					cnt_wr<=cnt_wr+1;
					temp_reg<={temp_reg[8:0],MOSI};
				end
					
			end

			CHK_CMD: begin
				rx_data<=rx_data;
				rx_valid<=rx_valid;
			end


			READ_ADD:begin
				rx_valid<=0;
				temp_reg<={temp_reg[8:0],MOSI};
			 
				if(cnt_rd==9) begin
					rx_data<={temp_reg[8:0],MOSI};
					chk_data<=chk_data+1;
					rx_valid<=~rx_valid;
					cnt_rd<=0;
				 
				end
				else
					cnt_rd<=cnt_rd+1;
				
			end

			READ_DATA:begin
				chk_data<=0;
				 
				temp_reg1<={temp_reg1[8:0],MOSI};
				if(tx_valid) begin
					rx_valid<=0;
					
					if(cnt2==0) begin
						temp_reg2<=tx_data;
						MISO_reg<=tx_data[7];
					    
					    cnt2<=cnt2+1;
					end
					else if(cnt2<8) begin
						MISO_reg<=temp_reg2[6];
						temp_reg2<=temp_reg2<<1;
					    cnt2<=cnt2+1;
				    end
				    else
					    cnt2<=0;

				end
				else if(cnt1==9) begin
					rx_data<={temp_reg1[8:0],MOSI};
					rx_valid<=~rx_valid;
					cnt1<=0;
					
					 
				end
				else begin
					cnt1<=cnt1+1;
					rx_valid<=0;
				end
					
				
				
			end
		endcase
	end

	always @(posedge clk) begin
        MISO <= MISO_reg;
    end

endmodule 