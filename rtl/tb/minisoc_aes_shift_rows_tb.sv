/* ==================================================================================== *
 * MiniSoC Project - CIExpert (Softex) / UFCG / CEEI                         2026.12.06 *
 * ------------------------------------------------------------------------------------ *
 * Script     : minisoc_aes_shift_rows_tb                                               *
 * Author     : Thiago M. de Oliveira <thiago.oliveira@embedded.ufcg.edu.br>            *
 * Description: AES ShiftRows testbench. Run RTL simulation to validate DUT.            *
 * ==================================================================================== */

module minisoc_aes_shift_rows_tb();

   // Testbench variables
   logic         w_inv;
   logic [127:0] w_data_in;
   logic [127:0] w_data_out;
   bit           tb_pass;
   
   // DUT instanciation
   minisoc_aes_shift_rows uu_minisoc_aes_shift_rows(
      .i_inv (w_inv     ),
      .i_data(w_data_in ),
      .o_data(w_data_out)
   );

   // Waveform dump
   initial begin
      $fsdbDumpfile("waves.fsdb");
      $fsdbDumpvars(0, minisoc_aes_shift_rows_tb);
   end

   // Main testbench execution
   initial begin
      print_header();
      tb_pass = 1'b1;

      // Test tasks
      test_shift_left();
      test_shift_right();

      print_footer();
      #20 $finish;
   end

   // Auxiliary tasks
   task automatic print_header();
      $display();
      $display("-------===== RTL Simulation =====-------");
      $display("Block name: MiniSoC AES ShiftRows");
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

   task automatic test_shift_left();
      bit test_pass = 1'b1;
      logic [127:0] target = 128'hd4bf5d30e0b452aeb84111f11e2798e5;

      $write("[TEST] Shift left values ... ");
      w_inv = 1'b0;
      #10 w_data_in = 128'hd42711aee0bf98f1b8b45de51e415230;

      #5 test_pass = test_pass & (w_data_out == target);

      if(test_pass) $display("PASS");
      else          $display("FAIL");

      tb_pass = tb_pass & test_pass;
   endtask

   task automatic test_shift_right();
      bit test_pass = 1'b1;
      logic [127:0] target = 128'hd4415df1e02752e5b8bf11301eb498ae;

      $write("[TEST] Shift right values ... ");
      w_inv = 1'b1;
      #10 w_data_in = 128'hd42711aee0bf98f1b8b45de51e415230;

      #5 test_pass = test_pass & (w_data_out == target);

      if(test_pass) $display("PASS");
      else          $display("FAIL");

      tb_pass = tb_pass & test_pass;
   endtask
   
endmodule
         
    
         
