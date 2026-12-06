module top_module (
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);

    
    wire sel;
    wire [15:0] sum_high0, sum_high1;

    
    add16 adder_low (
        .a(a[15:0]),
        .b(b[15:0]),
        .cin(1'b0),
        .sum(sum[15:0]),
        .cout(sel)
    );

    add16 adder_high0 (
        .a(a[31:16]),
        .b(b[31:16]),
        .cin(1'b0),
        .sum(sum_high0),
        .cout()
    );

    
    add16 adder_high1 (
        .a(a[31:16]),
        .b(b[31:16]),
        .cin(1'b1),
        .sum(sum_high1),
        .cout()
    );

    
    assign sum[31:16] = sel ? sum_high1 : sum_high0;

endmodule
