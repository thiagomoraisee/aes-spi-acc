/* ==================================================================================== *
 * MiniSoC Project - CIExpert (Softex) / UFCG / CEEI                         2026.12.06 *
 * ------------------------------------------------------------------------------------ *
 * Script     : minisoc_aes_sub_bytes_tb                                                *
 * Author     : Thiago M. de Oliveira <thiago.oliveira@embedded.ufcg.edu.br>            *
 * Description: AES SubBytes testbench. Run RTL simulation to validate DUT.             *
 * ==================================================================================== */

module minisoc_aes_sub_bytes_tb();

   // Testbench parameters
   parameter unsigned TB_CLK_PERIOD = 10;

   // Testbench variables
   logic         clk;
   logic         w_en;
   logic         w_inv;
   logic [127:0] w_data_in;
   logic [127:0] w_data_out;
   bit           tb_pass;
   
   // DUT instanciation
   minisoc_aes_sub_bytes uu_minisoc_aes_sub_bytes(
      .clk   (clk       ),
      .i_en  (w_en      ),
      .i_inv (w_inv     ),
      .i_data(w_data_in ),
      .o_data(w_data_out)
   );

   // Clock generation
   initial begin
      clk = 0;
      forever #(TB_CLK_PERIOD/2) clk = ~clk;
   end

   // Waveform dump
   initial begin
      $fsdbDumpfile("waves.fsdb");
      $fsdbDumpvars(0, minisoc_aes_sub_bytes_tb);
   end

   // Main testbench execution
   initial begin
      print_header();
      w_en    = 1'b1;
      tb_pass = 1'b1;
      @(posedge clk)

      test_sbox();
      test_sbox_inv();

      print_footer();
      #20 $finish;
   end

   // Auxiliary tasks
   task automatic print_header();
      $display();
      $display("-------===== RTL Simulation =====-------");
      $display("Block name: MiniSoC AES SubBytes");
      $display("Dump file : waves.fsdb          ");
   endtask

   task automatic print_footer();
      if (tb_pass) begin
         $display("----------===== P A S S =====-----------");
      end else begin
         $display("----------===== F A I L =====-----------");
      end
      $display();
   endtask

   task automatic test_sbox();
      bit test_pass = 1'b1;

      logic [127:0] test_vals[8] = {128'h001f0e54_3c4e0859_6e221b0b_4774311a,
                                    128'h5847088b_15b61cba_59d4e2e8_cd39dfce,
                                    128'h43c6a962_0e57c0c8_0908ebfe_3df87f37,
                                    128'h78763054_70767d23_993c375b_4b3934f1,
                                    128'hb1ca51ed_08fc54e1_04b1c9d3_e7b26c20,
                                    128'h9b512068_235f22f0_5d1cbd32_2f389156,
                                    128'h14932577_8fa42be8_c0602440_5e0f9275,
                                    128'h53398e5d_430693f8_4f0a3b95_855257bd};

      logic [127:0] test_refs[8] = {128'h63c0ab20_eb2f30cb_9f93af2b_a092c7a2,
                                    128'h6aa0303d_594e9cf4_cb48989b_bd129e8b,
                                    128'h1ab4d3aa_ab5bbae8_0130e9bb_2741d29a,
                                    128'hbc380420_5138ff26_eeeb9a39_b31218a1,
                                    128'hc874d155_30b020f8_f2c8dd66_943750b7,
                                    128'h14d1b745_26cf938c_4c9c7a23_150781b1,
                                    128'hfadc3ff5_7349f19b_bad03609_58764f9d,
                                    128'hed12194c_1a6fdc41_8467e22a_97005b7a};

      $write("[TEST] SBOX direct conversions ... ");
      w_inv = 1'b0;
      @(posedge clk)

      for(int i=0; i<8; i++) begin
         w_data_in = test_vals[i];
         @(posedge clk) #1
         test_pass = test_pass & (w_data_out == test_refs[i]);
      end

      if(test_pass) $display("PASS");
      else          $display("FAIL");
      tb_pass = tb_pass & test_pass;
   endtask

   task automatic test_sbox_inv();
      bit test_pass = 1'b1;

      logic [127:0] test_vals[8] = {128'h01333dbc_3a3eb84d_8cb08e1c_21e204a7,
                                    128'h333feb92_518bbec2_79667667_0a8f7d20,
                                    128'hed12194c_1a6fdc41_8467e22a_97005b7a,
                                    128'hfadc3ff5_7349f19b_bad03609_58764f9d,
                                    128'h14d1b745_26cf938c_4c9c7a23_150781b1,
                                    128'hc874d155_30b020f8_f2c8dd66_943750b7,
                                    128'hbc380420_5138ff26_eeeb9a39_b31218a1,
                                    128'h1ab4d3aa_ab5bbae8_0130e9bb_2741d29a};

      logic [127:0] test_refs[8] = {128'h09668b78_a2d19a65_f0fce6c4_7b3b3089,
                                    128'h66253c74_70ce5aa8_afd30f0a_a3731354,
                                    128'h53398e5d_430693f8_4f0a3b95_855257bd,
                                    128'h14932577_8fa42be8_c0602440_5e0f9275,
                                    128'h9b512068_235f22f0_5d1cbd32_2f389156,
                                    128'hb1ca51ed_08fc54e1_04b1c9d3_e7b26c20,
                                    128'h78763054_70767d23_993c375b_4b3934f1,
                                    128'h43c6a962_0e57c0c8_0908ebfe_3df87f37};

      $write("[TEST] SBOX inverse conversions ... ");
      w_inv = 1'b1;
      @(posedge clk)

      for(int i=0; i<8; i++) begin
         w_data_in = test_vals[i];
         @(posedge clk) #1
         test_pass = test_pass & (w_data_out == test_refs[i]);
      end

      if(test_pass) $display("PASS");
      else          $display("FAIL");
      tb_pass = tb_pass & test_pass;
   endtask
   
endmodule
