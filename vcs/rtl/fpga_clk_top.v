
//module name:fpga_clock
//author : wangcx
//time   : 2022.02.20
//device : FPGA
module fpga_clk_top 
#(
    parameter   CLK_OUT1_DIV    =   1      ,//CLK1 DIV, 1-8
    parameter   CLK_OUT2_DIV    =   1      ,//CLK2 DIV, 1-8
    parameter   CLK_OUT3_DIV    =   1       //CLK2 DIV, 1-8
)
(
input                        fpga_clk_p           ,//input diff_clk_p
input                        fpga_clk_n           ,//input diff_clk_n
output                       clk_out1             ,//output clk1:clk_8m/CLK_OUT1_DIV
output                       clk_out2             ,//output clk2:clk_10m/CLK_OUT2_DIV
output                       clk_out3             ,//output clk3:clk_10m/CLK_OUT3_DIV
output                       crystal_clk_o        ,//clk diff to single
output                       pll_lock              //pll lock 
);

wire      crystal_clk_in ; 
wire      clk_8m         ;
wire      clk_10m        ;
wire      clk_20m        ;

   IBUFDS crystal_clk_diff_single (
      .O (crystal_clk_o ),   // 1-bit output: Buffer output
      .I (fpga_clk_p    ),   // 1-bit input: Diff_p buffer input (connect directly to top-level port)
      .IB(fpga_clk_n    )    // 1-bit input: Diff_n buffer input (connect directly to top-level port)
   );

  assign crystal_clk_in = crystal_clk_o; 

`ifdef FPGA

`ifdef    FOR_FPGA_SIM

  clk_wiz_1 clk_wiz_1_inst
   (
    // Clock out ports
    .clk_8M (clk_8m          ),     // output clk_out1
    .clk_10M(clk_10m         ),     // output clk_out2
    .clk_20M(clk_20m         ),     // output clk_out3
    // Status and control signals
    .reset   (1'b0           ),    // input reset
    .locked  (pll_lock       ),    // output locked
   // Clock in ports
    .clk_in1 (crystal_clk_in )    // input clk_in1
    );      

   BUFGCE_DIV #(
      .BUFGCE_DIVIDE  (1   ),   // 1-8
      // Programmable Inversion Attributes: Specifies built-in programmable inversion on specific pins
      .IS_CE_INVERTED (1'b0),   // Optional inversion for CE
      .IS_CLR_INVERTED(1'b0),   // Optional inversion for CLR
      .IS_I_INVERTED  (1'b0)    // Optional inversion for I
   )
   BUFGCE_DIV_inst (
      .O  (clk_out1    ),        // 1-bit output: Buffer
      .CE (1'b1        ),        // 1-bit input: Buffer enable
      .CLR(~pll_lock   ),        // 1-bit input: Asynchronous clear
      .I  (clk_8m      )         // 1-bit input: Buffer
   );
 
 
   BUFGCE_DIV #(
      .BUFGCE_DIVIDE  (1   ),   // 1-8
      // Programmable Inversion Attributes: Specifies built-in programmable inversion on specific pins
      .IS_CE_INVERTED (1'b0),   // Optional inversion for CE
      .IS_CLR_INVERTED(1'b0),   // Optional inversion for CLR
      .IS_I_INVERTED  (1'b0)    // Optional inversion for I
   )
   BUFGCE_DIV_inst1 (
      .O  (clk_out1   ),        // 1-bit output: Buffer
      .CE (1'b1       ),        // 1-bit input: Buffer enable
      .CLR(~pll_lock  ),        // 1-bit input: Asynchronous clear
      .I  (clk_10m    )         // 1-bit input: Buffer
   ); 
 
 
   BUFGCE_DIV #(
      .BUFGCE_DIVIDE  (1   ),   // 1-8
      // Programmable Inversion Attributes: Specifies built-in programmable inversion on specific pins
      .IS_CE_INVERTED (1'b0),   // Optional inversion for CE
      .IS_CLR_INVERTED(1'b0),   // Optional inversion for CLR
      .IS_I_INVERTED  (1'b0)    // Optional inversion for I
   )
   BUFGCE_DIV_inst2 (
      .O  (clk_out1   ),        // 1-bit output: Buffer
      .CE (1'b1       ),        // 1-bit input: Buffer enable
      .CLR(~pll_lock  ),        // 1-bit input: Asynchronous clear
      .I  (clk_20m    )         // 1-bit input: Buffer
   ); 
 
`else
  clk_wiz_0 clk_wiz_0_inst
   (
    // Clock out ports
    .clk_8M (clk_8m           ),     // output clk_out1
    .clk_10M(clk_10m          ),     // output clk_out2
    .clk_20M(clk_20m          ),     // output clk_out3
    // Status and control signals
    .reset   (1'b0            ),    // input reset
    .locked  (pll_lock        ),    // output locked
   // Clock in ports
    .clk_in1 (crystal_clk_in  )    // input clk_in1
    );      

   BUFGCE_DIV #(
      .BUFGCE_DIVIDE  (CLK_OUT1_DIV   ),   // 1-8
      // Programmable Inversion Attributes: Specifies built-in programmable inversion on specific pins
      .IS_CE_INVERTED (1'b0),   // Optional inversion for CE
      .IS_CLR_INVERTED(1'b0),   // Optional inversion for CLR
      .IS_I_INVERTED  (1'b0)    // Optional inversion for I
   )
   BUFGCE_DIV_inst (
      .O  (clk_out1    ),        // 1-bit output: Buffer
      .CE (1'b1        ),        // 1-bit input: Buffer enable
      .CLR(~pll_lock   ),        // 1-bit input: Asynchronous clear
      .I  (clk_8m     )         // 1-bit input: Buffer
   );
 
 
 
   BUFGCE_DIV #(
      .BUFGCE_DIVIDE  (CLK_OUT2_DIV   ),   // 1-8
      // Programmable Inversion Attributes: Specifies built-in programmable inversion on specific pins
      .IS_CE_INVERTED (1'b0),   // Optional inversion for CE
      .IS_CLR_INVERTED(1'b0),   // Optional inversion for CLR
      .IS_I_INVERTED  (1'b0)    // Optional inversion for I
   )
   BUFGCE_DIV_inst1 (
      .O  (clk_out2   ),        // 1-bit output: Buffer
      .CE (1'b1       ),        // 1-bit input: Buffer enable
      .CLR(~pll_lock  ),        // 1-bit input: Asynchronous clear
      .I  (clk_10m     )         // 1-bit input: Buffer
   ); 
 

   BUFGCE_DIV #(
      .BUFGCE_DIVIDE  (CLK_OUT3_DIV   ),   // 1-8
      // Programmable Inversion Attributes: Specifies built-in programmable inversion on specific pins
      .IS_CE_INVERTED (1'b0),   // Optional inversion for CE
      .IS_CLR_INVERTED(1'b0),   // Optional inversion for CLR
      .IS_I_INVERTED  (1'b0)    // Optional inversion for I
   )
   BUFGCE_DIV_inst2 (
      .O  (clk_out3   ),        // 1-bit output: Buffer
      .CE (1'b1       ),        // 1-bit input: Buffer enable
      .CLR(~pll_lock  ),        // 1-bit input: Asynchronous clear
      .I  (clk_20m     )         // 1-bit input: Buffer
   ); 
 



`endif

`endif

endmodule
