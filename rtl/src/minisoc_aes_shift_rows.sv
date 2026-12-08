/* ==================================================================================== *
 * MiniSoC Project - CIExpert (Softex) / UFCG / CEEI                         2026.12.06 *
 * ------------------------------------------------------------------------------------ *
 * Script     : minisoc_aes_shift_rows                                                  *
 * Author     : Thiago M. de Oliveira <thiago.oliveira@embedded.ufcg.edu.br>            *
 * Description: AES ShiftRows (direct and inverse).                                     *
 *              input order : 128'ha00a10a20a30_a01a11a21a31_a02a12a22a32_a03a13a23a33  *
 *              output order: 128'ha00a11a22a33_a01a12a23a30_a02a13a20a31_a03a10a21a32  *
 *        (inv) output order: 128'ha00a13a22a31_a01a10a23a32_a02a11a20a33_a03a12a21a30  *
 * ==================================================================================== */

module minisoc_aes_shift_rows (
   input  logic         i_inv,
   input  logic [127:0] i_data,
   output logic [127:0] o_data
);

localparam unsigned BLOCK_WIDTH = 'd128;
localparam unsigned BYTE_WIDTH  = 'd8;
localparam unsigned NUM_ROWS    = 'd4;
localparam unsigned NUM_COLS    = 'd4;

logic [BYTE_WIDTH-1:0] byte_in  [NUM_ROWS][NUM_COLS];
logic [BYTE_WIDTH-1:0] byte_out [NUM_ROWS][NUM_COLS];

generate
for(genvar j=0; j<NUM_COLS; j++) begin
   for(genvar i=0; i<NUM_ROWS; i++) begin
      localparam unsigned MSB = BLOCK_WIDTH-(BYTE_WIDTH*(i + NUM_COLS*j));
      localparam unsigned LSB = BLOCK_WIDTH-(BYTE_WIDTH*(i + NUM_COLS*j + 1));
      assign byte_in[i][j] = i_data[MSB-1 : LSB];
      assign o_data[MSB-1 : LSB] = byte_out[i][j];
   end
end
endgenerate

always_comb begin
   for (int i=0; i<4; i++) begin
      byte_out[0][i] = byte_in[0][i];
      byte_out[2][i] = byte_in[2][(i+2)%4];

      if(i_inv) begin
         byte_out[1][i] = byte_in[1][(i+3)%4];
         byte_out[3][i] = byte_in[3][(i+1)%4];
      end else begin
         byte_out[1][i] = byte_in[1][(i+1)%4];
         byte_out[3][i] = byte_in[3][(i+3)%4];
      end

   end
end

endmodule
