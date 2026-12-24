`include "config.svh"

// Ky-040-ის პინების აღნიშვნა:
//
// CLK - A
// DT  - B

module rotary_encoder
(
    input               clk,
    input               reset,
    input               a,
    input               b,
    output logic [15:0] value
);

    logic prev_a;

    always_ff @ (posedge clk)
        if (reset)
            prev_a <= 1'b1;
        else
            prev_a <= a;

    always_ff @ (posedge clk)
        if (reset)
        begin
            value <= - 16'd1;  // TODO: გავარკვიოთ, რატომ უნდა დავიწყოთ -1-ით და არა 0-ით
        end
        else if (a & ~ prev_a)
        begin
            if (b)
                value <= value + 1'd1;
            else
                value <= value - 1'd1;
        end

endmodule
