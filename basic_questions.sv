`timescale 100ns/1ns
//MSB extension has to be followed by 0 appending 
module test_1 ();
reg [8:0] a;
initial 
begin
    a=4'bx1;
    $display("%0b",a);
end
endmodule

//deeper understanding of timescale
//`timescale 1ns/1ps- 1ns =#1 time unit #1ps is minimum
module test_2;
    reg clk;
    initial
    begin
        #0.5 clk=1'b0;  
    end
    always
        #0.6 clk=~clk;
    initial
        #1000 $finish;
    initial
    begin
        if($test$plusargs("FSDB_DUMP"))
        begin
            $display("FSDB ENABLED");
            $fsdbDumpvars(0,test_2);
        end
    end
endmodule
