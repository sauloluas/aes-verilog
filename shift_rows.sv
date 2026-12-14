module ShiftRows (
    input logic [3:0][3:0][7:0] state_in,
    output logic [3:0][3:0][7:0] state_out
);

    for (genvar r = 0; r < 4; r++) begin : genrow
        for (genvar c = 0; c < 4; c++) begin : gencol
            assign state_out[r][c] = state_in[r][(c + r) % 4];
        end
    end




endmodule
