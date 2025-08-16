`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    22:41:15 07/31/2025 
// Design Name: 
// Module Name:    BankerPlusRAM 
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
module BankerPlusRAM(
					input [7:0]mAddress,
					output [18:0]bAddress,
					input [2:0]Bank,
					inout [7:0]Data,
					inout [7:0]bData,
					input nCAS,
					input nRAS,
					input nWE,
					output nCE_RAM,
					output nWE_RAM
);

reg [7:0]bData_out;
reg [7:0]Data_out;
reg [15:8]bAddress_out;

assign bData =             bData_out;
assign Data =              Data_out;
assign bAddress =          {Bank, bAddress_out, mAddress[7:0]};
assign nCE_RAM =          nCAS | nRAS;
assign nWE_RAM =          nWE;

always @(*)
begin
   if(!nWE & !nRAS & !nCAS)                // we are writing data to memory 
      bData_out = Data;
   else
      bData_out = 8'bz;   // we are reading data
end

always @(*)
begin
   if(nWE & !nCAS & !nRAS)
      Data_out = bData;
   else
      Data_out = 8'bz;
end

always @(negedge nRAS)
begin
   bAddress_out[15:8] <= mAddress;
end

endmodule
