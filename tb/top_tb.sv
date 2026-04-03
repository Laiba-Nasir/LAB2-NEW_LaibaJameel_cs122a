// `timescale 1ns / 1ps
// I guess this isn't necessary?

`include "src/top.sv"
`default_nettype none

module top_tb; // No port list required because we're not synthesizing a testbench to actual hardware

// Registers as input (bcd)
logic[3:0] BCD;
// Wires as output (seg7)
wire[6:0] SEG7;
top UUT (BCD, SEG7);

// Keep track of if all tests pass
integer tests_passed;

localparam CLK_PERIOD = 1;
// always #(CLK_PERIOD/2) clk=~clk;

initial begin
    $dumpfile("build/top.vcd"); // Output to vcd file for GTKWave
    $dumpvars(0, top_tb); // Meant to be opened in vvp to run testbench after compiling with iverilog

    // Initialize variable
    BCD = 4'b0000;
    // We cannot initialize SEG7 because it's a wire, and we cannot initialize wires
end

// Test cases
task test00();
    begin
        BCD = 4'd0;
        #5; // Wait for 5 time units
        tests_passed += (SEG7 != 7'b1111110);
    end
endtask

task test01();
    begin
        BCD = 4'd1;
        #5; // Wait for 5 time units
        tests_passed += (SEG7 != 7'b0110000);
    end
endtask

task test02();
    begin
        BCD = 4'd2;
        #5; // Wait for 5 time units
        tests_passed += (SEG7 != 7'b1101101);
    end
endtask

task test03();
    begin
        BCD = 4'd3;
        #5; // Wait for 5 time units
        tests_passed += (SEG7 != 7'b1111001);
    end
endtask

task test04();
    begin
        BCD = 4'd4;
        #5; // Wait for 5 time units
        tests_passed += (SEG7 != 7'b0110011);
    end
endtask

task test05();
    begin
        BCD = 4'd5;
        #5; // Wait for 5 time units
        tests_passed += (SEG7 != 7'b1011011);
    end
endtask

task test06();
    begin
        BCD = 4'd6;
        #5; // Wait for 5 time units
        tests_passed += (SEG7 != 7'b1011111);
    end
endtask

task test07();
    begin
        BCD = 4'd7;
        #5; // Wait for 5 time units
        tests_passed += (SEG7 != 7'b1110000);
    end
endtask

task test08();
    begin
        BCD = 4'd8;
        #5; // Wait for 5 time units
        tests_passed += (SEG7 != 7'b1111111);
    end
endtask

task test09();
    begin
        BCD = 4'd9;
        #5; // Wait for 5 time units
        tests_passed += (SEG7 != 7'b1111011);
    end
endtask

task test10();
    begin
        BCD = 4'd10;
        #5; // Wait for 5 time units
        tests_passed += (SEG7 != 7'b1110111);
    end
endtask

task test11();
    begin
        BCD = 4'd11;
        #5; // Wait for 5 time units
        tests_passed += (SEG7 != 7'b0011111);
    end
endtask

task test12();
    begin
        BCD = 4'd12;
        #5; // Wait for 5 time units
        tests_passed += (SEG7 != 7'b1001110);
    end
endtask

task test13();
    begin
        BCD = 4'd13;
        #5; // Wait for 5 time units
        tests_passed += (SEG7 != 7'b0111101);
    end
endtask

task test14();
    begin
        BCD = 4'd14;
        #5; // Wait for 5 time units
        tests_passed += (SEG7 != 7'b1001111);
    end
endtask

task test15();
    begin
        BCD = 4'd15;
        #5; // Wait for 5 time units
        tests_passed += (SEG7 != 7'b1000111);
    end
endtask

initial begin
    // clk<=1'b1;
    // #(CLK_PERIOD*3);


    // testbench logic goes below
    test00(); #(CLK_PERIOD*3);
    test01(); #(CLK_PERIOD*3);
    test02(); #(CLK_PERIOD*3);
    test03(); #(CLK_PERIOD*3);
    test04(); #(CLK_PERIOD*3);
    test05(); #(CLK_PERIOD*3);
    test06(); #(CLK_PERIOD*3);
    test07(); #(CLK_PERIOD*3);
    test08(); #(CLK_PERIOD*3);
    test09(); #(CLK_PERIOD*3);
    test10(); #(CLK_PERIOD*3);
    test11(); #(CLK_PERIOD*3);
    test12(); #(CLK_PERIOD*3);
    test13(); #(CLK_PERIOD*3);
    test14(); #(CLK_PERIOD*3);
    test15(); #(CLK_PERIOD*3);
    
    $display("Passed ", tests_passed, " tests.");

    $finish;
end

endmodule
// `default_nettype wire