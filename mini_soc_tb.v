module mini_soc_tb;

    reg clk;
    reg rst = 1;
    reg alu_sel = 0;
    reg mux_sel = 0;

    wire [1:0] soc_out;

    // Clock generation: 10ns period
    initial clk = 0;
    always #5 clk = ~clk;

    // Instantiate Mini SoC
    mini_soc dut (
        .clk(clk),
        .rst(rst),
        .alu_sel(alu_sel),
        .mux_sel(mux_sel),
        .soc_out(soc_out)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, mini_soc_tb);

        // Reset release
        #10 rst = 0;

        // Test 1: Initial ALU and MUX selection
        #10;
        $display("ALU_SEL=%b MUX_SEL=%b SOC_OUT=%b",
                  alu_sel, mux_sel, soc_out);

        // Test 2: Change ALU selection
        #10 alu_sel = 1;
        #1;
        $display("ALU_SEL=%b MUX_SEL=%b SOC_OUT=%b",
                  alu_sel, mux_sel, soc_out);

        // Test 3: Change MUX selection
        #30 mux_sel = 1;
        #1;
        $display("ALU_SEL=%b MUX_SEL=%b SOC_OUT=%b",
                  alu_sel, mux_sel, soc_out);

        // Test 4: Change ALU selection again
        #40 alu_sel = 0;
        #1;
        $display("ALU_SEL=%b MUX_SEL=%b SOC_OUT=%b",
                  alu_sel, mux_sel, soc_out);

        // Test 5: Change MUX selection again
        #20 mux_sel = 0;
        #1;
        $display("ALU_SEL=%b MUX_SEL=%b SOC_OUT=%b",
                  alu_sel, mux_sel, soc_out);

        #50;
        $display("Mini SoC testbench completed.");
        $finish;
    end

endmodule

