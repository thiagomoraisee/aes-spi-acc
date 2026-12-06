/* ==================================================================================== *
 * MiniSoC Project - CIExpert (Softex) / UFCG / CEEI                         2026.12.06 *
 * ------------------------------------------------------------------------------------ *
 * Script     : minisoc_aes_sub_bytes                                                   *
 * Author     : Thiago M. de Oliveira <thiago.oliveira@embedded.ufcg.edu.br>            *
 * Description: AES SubBytes (direct and inverse). Instanciates 16 S-Boxes to deliver   *
 *              128 bits each clock cycle.                                              *
 * ==================================================================================== */

module minisoc_aes_sub_bytes (
   input  logic         clk,
   input  logic         i_en,
   input  logic         i_inv,
   input  logic [127:0] i_data,
   output logic [127:0] o_data
);

localparam unsigned NBW_SBOX      = 8;
localparam unsigned NUM_SBOX_INST = 16;

logic         gclk;
logic [127:0] w_sbox_data;
logic [127:0] w_sbox_inv_data;

// Gated clock signal
assign gclk = clk & i_en;

generate
for (genvar i=NUM_SBOX_INST; i>0; i--) begin

   minisoc_aes_sbox uu_minisoc_aes_sbox (
      .i_data(i_data[(NBW_SBOX*i)-1: NBW_SBOX*(i-1)]     ),
      .o_data(w_sbox_data[(NBW_SBOX*i)-1: NBW_SBOX*(i-1)])
   );

   minisoc_aes_sbox_inv uu_minisoc_aes_sbox_inv (
      .i_data(i_data[(NBW_SBOX*i)-1: NBW_SBOX*(i-1)]         ),
      .o_data(w_sbox_inv_data[(NBW_SBOX*i)-1: NBW_SBOX*(i-1)])
   );

end
endgenerate

always_ff @(posedge gclk) begin
   o_data <= (i_inv)? w_sbox_inv_data : w_sbox_data;
end

endmodule
