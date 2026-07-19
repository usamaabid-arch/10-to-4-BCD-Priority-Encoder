`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/14/2026 07:51:01 PM
// Design Name: 
// Module Name: BCD_pri_enc
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module BCD_pri_enc(
 input logic A0,A1,A2,A3,A4,A5,A6,A7,A8,A9,
     output logic [3:0] out
    );
    
 always_comb begin
        out = 4'b0000;  
    
        if      (A9) out = 4'b1001;
        else if (A8) out = 4'b1000;
        else if (A7) out = 4'b0111;
        else if (A6) out = 4'b0110;
        else if (A5) out = 4'b0101;
        else if (A4) out = 4'b0100;
        else if (A3) out = 4'b0011;
        else if (A2) out = 4'b0010;
        else if (A1) out = 4'b0001;
        else if (A0) out = 4'b0000;
    end

   

endmodule
