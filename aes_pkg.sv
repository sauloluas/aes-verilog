package aes_pkg;

    function automatic logic [7:0] xtime(input logic [7:0] val);
        xtime = {val[6:0], 1'b0} ^ (val[7] ? 8'h1B : 8'h00);
    endfunction

    function automatic logic [7:0] mix_byte(input logic [7:0] a0, a1, a2, a3);
        mix_byte = xtime(a0) ^ xtime(a1) ^ a1 ^ a2 ^ a3;
    endfunction


endpackage
