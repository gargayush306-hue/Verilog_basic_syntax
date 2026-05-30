
//MSB extension has to be followed by 0 appending 
module a ();
reg [8:0] a;
initial 
begin
    a=4'bx1;
    $display("%0b",a);
end
endmodule
