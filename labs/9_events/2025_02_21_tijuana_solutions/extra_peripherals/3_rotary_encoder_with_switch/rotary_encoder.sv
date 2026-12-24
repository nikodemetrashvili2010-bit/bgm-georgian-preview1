`include "config.svh"

module rotary_encoder
(
    input               clk,
    input               reset,
    input               a,
    input               b,
    output logic [15:0] value,
    input               sw,
    output logic        sw_state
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
            value <= - 16'd1;
        end
        else if (a && ! prev_a)
        begin
            if (b)
                value <= value + 16'd1;
            else
                value <= value - 16'd1;
        end

    // გადამრთველის მარტივი დამუშავება, თუ საჭიროა, ინვერსიით
    // სცადეთ ორივე ვარიანტი და ნახეთ, რომელი მუშაობს თქვენს დაფაზე
    // ვარიანტი 1: პირდაპირ
    assign sw_state = sw;

    // ვარიანტი 2: ინვერსიით (თუ გადამრთველი active-low-ია)
    // assign sw_state = !sw;

endmodule