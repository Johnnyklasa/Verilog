module top #(
        parameter logic UPCOUNT = 1'b1,
        parameter logic [2:0] SIZE = 3'h4
    )(
        input wire clk,
        input wire rst_n,
        input wire enabled,
        output wire [3:0] value   
);

counter #(
    MAX_VALUE(.MAX_VALUE),
    )(
        .clk (clk)
        .rst_n(rst_n)
        .enabled(enabled)
        output logic [3:0] value,
        output logic overflow
    );

)









)