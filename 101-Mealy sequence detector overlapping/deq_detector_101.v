module seq_detector_101(input clk, rst, X, output reg y);
reg [1:0] present_state,next_state;
parameter S0= 2'b00, S1=2'b01, S2=2'b10, S3= 2'b11;

always @(posedge clk or negedge rst) begin
if(!rst)
present_state <= S0;
else
present_state <=next_state;

end

always @(*)begin
y=0;
next_state =0;

case(present_state)
S0:begin
if(X) next_state=S1;
else next_state=S0;
end

S1: begin
if(X) next_state=S1;
else next_state=S2;
end

S2:begin
if(X)begin
 next_state=S1;
 y=1;
 end
 else
 next_state=S0;
 end

S3:begin
if(X) next_state=S0;
else next_state=S0;
end

default: next_state =S0;
endcase

end
endmodule
