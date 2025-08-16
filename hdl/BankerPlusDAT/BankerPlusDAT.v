`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    13:57:29 08/02/2025 
// Design Name: 
// Module Name:    BankerPlusDAT 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module BankerPlusDAT(
                    input E,
						  input nRESET,
                    //input Q,
                    input  RnW,
                    input [15:0]Address,
						  //input [7:0]Data,
						  //output [7:0]test,
						  output [3:0]Bank 
    );

reg [3:0]MemCfg;
reg [2:0]VDGCfg;
reg [3:0]Bank_out;

assign Bank = Bank_out;
assign bFFCX = (Address[15:4] == 12'hffc);
assign bFFDX = (Address[15:4] == 12'hffd);
//assign test = Data;

always @(posedge E)
begin
	if(!nRESET)
	begin
		MemCfg <= 0;
		VDGCfg <= 0;
   end
	else if(RnW & bFFCX)
	begin
		MemCfg <= Address[3:0];
	end
	else if(RnW & bFFDX)
	begin
		VDGCfg <= Address[2:0];
	end
end

always @(*)
begin
   if(E)
	begin
		if(Address[15])
		begin
			Bank_out = {0,MemCfg[2:0]};
		end
		else
		begin
			Bank_out = (MemCfg[3] ? 0 : {0, MemCfg[2:0]});
	   end
	end
   else  // VDG
	begin
		Bank_out = {0,VDGCfg};
	end
end

endmodule
