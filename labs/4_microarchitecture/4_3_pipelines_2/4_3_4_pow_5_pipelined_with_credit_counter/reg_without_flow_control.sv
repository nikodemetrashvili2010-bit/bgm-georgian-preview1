`include "config.svh"

module reg_without_flow_control
# (
    parameter w = 0
)
(
    input                  clk,
    input                  rst,

    input                  up_vld,
    input        [w - 1:0] up_data,

    output logic           down_vld,
    output logic [w - 1:0] down_data
);

    // "if (up_vld)" გადართვებს ამცირებს
    // და დინამიკურ ენერგიას ზოგავს, რადგან
    // სინთეზი მას clock enable-ად აქცევს

    always_ff @ (posedge clk)
        if (up_vld)
            down_data <= up_data;

    // valid ბიტს, მონაცემების ბიტისგან განსხვავებით, reset აუცილებლად სჭირდება

    always_ff @ (posedge clk or posedge rst)
        if (rst)
            down_vld <= 1'b0;
        else
            down_vld <= up_vld;

endmodule
