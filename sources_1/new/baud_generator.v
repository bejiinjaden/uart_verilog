`timescale 1ns / 1ps



module baud_generator(
input clk,
input rst,

output reg baud_tick
    );
    
    
reg [13:0]clk_count;

always @(posedge clk)begin 
   
   
   if(rst)begin
   clk_count<=0;
   baud_tick <= 0;
   end else begin
   if(clk_count == 10416)begin
   baud_tick <= 1;
   clk_count <= 0;
   end else begin 
   clk_count<=clk_count+1; 
   baud_tick <= 0; 
   end
   end
   
  end
endmodule
