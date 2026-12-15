
//-----------------------------------------------------------------------------
// Module declaration
//-----------------------------------------------------------------------------
module tb_top();


//lsp apb bus
    wire    [31:0]                              APB_LSP_paddr                       ;
    wire                                        APB_LSP_penable                     ;
    wire    [2:0 ]                              APB_LSP_pprot                       ;
    wire    [31:0]                              APB_LSP_prdata                      ;
    wire    [0:0 ]                              APB_LSP_pready                      ;
    wire    [0:0 ]                              APB_LSP_psel                        ;
    wire    [0:0 ]                              APB_LSP_pslverr                     ;
    wire    [3:0 ]                              APB_LSP_pstrb                       ;
    wire    [31:0]                              APB_LSP_pwdata                      ;
    wire                                        APB_LSP_pwrite                      ;
//uart apb bus
    wire    [31:0]                              APB_UART_paddr                      ;
    wire                                        APB_UART_penable                    ;
    wire    [2:0 ]                              APB_UART_pprot                      ;
    wire    [31:0]                              APB_UART_prdata                     ;
    wire    [0:0 ]                              APB_UART_pready                     ;
    wire    [0:0 ]                              APB_UART_psel                       ;
    wire    [0:0 ]                              APB_UART_pslverr                    ;
    wire    [3:0 ]                              APB_UART_pstrb                      ;
    wire    [31:0]                              APB_UART_pwdata                     ;
    wire                                        APB_UART_pwrite                     ;
// AXI64/128 bus -- DUT to pl301
    wire    [43:0]                              CCIM0_ARADDR                        ;
    wire    [1:0]                               CCIM0_ARBURST                       ;
    wire    [13:0]                              CCIM0_ARID                          ;
    wire    [7:0]                               CCIM0_ARLEN                         ;
    wire                                        CCIM0_ARREADY                       ;
    wire    [2:0]                               CCIM0_ARSIZE                        ;
    wire                                        CCIM0_ARVALID                       ;
    wire    [2:0]                               CCIM0_ARLOCK                        ;
    wire    [4:0]                               CCIM0_ARCACHE                       ;
    wire    [2:0]                               CCIM0_ARPROT                        ;

    wire    [127:0]                             CCIM0_RDATA                         ;
    wire    [13:0]                              CCIM0_RID                           ;
    wire                                        CCIM0_RLAST                         ;
    wire                                        CCIM0_RREADY                        ;
    wire    [1:0]                               CCIM0_RRESP                         ;
    wire                                        CCIM0_RVALID                        ;

    wire    [43:0]                              CCIM0_AWADDR                        ;
    wire    [1:0]                               CCIM0_AWBURST                       ;
    wire    [13:0]                              CCIM0_AWID                          ;
    wire    [7:0]                               CCIM0_AWLEN                         ;
    wire                                        CCIM0_AWREADY                       ;
    wire    [2:0]                               CCIM0_AWSIZE                        ;
    wire                                        CCIM0_AWVALID                       ;
    wire    [2:0]                               CCIM0_AWLOCK                        ;
    wire    [4:0]                               CCIM0_AWCACHE                       ;
    wire    [2:0]                               CCIM0_AWPROT                        ;

    wire    [13:0]                              CCIM0_BID                           ;
    wire                                        CCIM0_BREADY                        ;
    wire    [1:0]                               CCIM0_BRESP                         ;
    wire                                        CCIM0_BVALID                        ;

    wire    [127:0]                             CCIM0_WDATA                         ;
    wire    [7:0]                               CCIM0_WID                           ;
    wire                                        CCIM0_WREADY                        ;
    wire    [15:0]                              CCIM0_WSTRB                         ;
    wire                                        CCIM0_WVALID                        ;
    wire                                        CCIM0_WLAST                         ;

// AXI64/128 bus -- DUT to LSP
    wire    [43:0]                              CCIM1_ARADDR                        ;
    wire    [1:0]                               CCIM1_ARBURST                       ;
    wire    [13:0]                              CCIM1_ARID                          ;
    wire    [7:0]                               CCIM1_ARLEN                         ;
    wire                                        CCIM1_ARREADY                       ;
    wire    [2:0]                               CCIM1_ARSIZE                        ;
    wire                                        CCIM1_ARVALID                       ;
    wire    [2:0]                               CCIM1_ARLOCK                        ;
    wire    [4:0]                               CCIM1_ARCACHE                       ;
    wire    [2:0]                               CCIM1_ARPROT                        ;

    wire    [127:0]                             CCIM1_RDATA                         ;
    wire    [13:0]                              CCIM1_RID                           ;
    wire                                        CCIM1_RLAST                         ;
    wire                                        CCIM1_RREADY                        ;
    wire    [1:0]                               CCIM1_RRESP                         ;
    wire                                        CCIM1_RVALID                        ;

    wire    [43:0]                              CCIM1_AWADDR                        ;
    wire    [1:0]                               CCIM1_AWBURST                       ;
    wire    [13:0]                              CCIM1_AWID                          ;
    wire    [7:0]                               CCIM1_AWLEN                         ;
    wire                                        CCIM1_AWREADY                       ;
    wire    [2:0]                               CCIM1_AWSIZE                        ;
    wire                                        CCIM1_AWVALID                       ;
    wire    [2:0]                               CCIM1_AWLOCK                        ;
    wire    [4:0]                               CCIM1_AWCACHE                       ;
    wire    [2:0]                               CCIM1_AWPROT                        ;

    wire    [13:0]                              CCIM1_BID                           ;
    wire                                        CCIM1_BREADY                        ;
    wire    [1:0]                               CCIM1_BRESP                         ;
    wire                                        CCIM1_BVALID                        ;

    wire    [127:0]                             CCIM1_WDATA                         ;
    wire    [13:0]                              CCIM1_WID                           ;
    wire                                        CCIM1_WREADY                        ;
    wire    [15:0]                              CCIM1_WSTRB                         ;
    wire                                        CCIM1_WVALID                        ;
    wire                                        CCIM1_WLAST                         ;
  

  // AXI64/128 bus -- interconnect
    wire [31:0 ]                                M00_AXI_araddr                      ;
    wire [1:0  ]                                M00_AXI_arburst                     ;
    wire [3:0  ]                                M00_AXI_arcache                     ;
    wire [13:0 ]                                M00_AXI_arid                        ;
    wire [7:0  ]                                M00_AXI_arlen                       ;
    wire [0:0  ]                                M00_AXI_arlock                      ;
    wire [2:0  ]                                M00_AXI_arprot                      ;
    wire [3:0  ]                                M00_AXI_arqos                       ;
    wire [0:0  ]                                M00_AXI_arready                     ;
    wire [3:0  ]                                M00_AXI_arregion                    ;
    wire [2:0  ]                                M00_AXI_arsize                      ;
    wire [0:0  ]                                M00_AXI_arvalid                     ;
    wire [31:0 ]                                M00_AXI_awaddr                      ;
    wire [1:0  ]                                M00_AXI_awburst                     ;
    wire [3:0  ]                                M00_AXI_awcache                     ;
    wire [13:0 ]                                M00_AXI_awid                        ;
    wire [7:0  ]                                M00_AXI_awlen                       ;
    wire [0:0  ]                                M00_AXI_awlock                      ;
    wire [2:0  ]                                M00_AXI_awprot                      ;
    wire [3:0  ]                                M00_AXI_awqos                       ;
    wire [0:0  ]                                M00_AXI_awready                     ;
    wire [3:0  ]                                M00_AXI_awregion                    ;
    wire [2:0  ]                                M00_AXI_awsize                      ;
    wire [0:0  ]                                M00_AXI_awvalid                     ;
    wire [13:0 ]                                M00_AXI_bid                         ;
    wire [0:0  ]                                M00_AXI_bready                      ;
    wire [1:0  ]                                M00_AXI_bresp                       ;
    wire [0:0  ]                                M00_AXI_bvalid                      ;
    wire [127:0]                                M00_AXI_rdata                       ;
    wire [13:0 ]                                M00_AXI_rid                         ;
    wire [0:0  ]                                M00_AXI_rlast                       ;
    wire [0:0  ]                                M00_AXI_rready                      ;
    wire [1:0  ]                                M00_AXI_rresp                       ;
    wire [0:0  ]                                M00_AXI_rvalid                      ;
    wire [127:0]                                M00_AXI_wdata                       ;
    wire [0:0  ]                                M00_AXI_wlast                       ;
    wire [0:0  ]                                M00_AXI_wready                      ;
    wire [15:0 ]                                M00_AXI_wstrb                       ;
    wire [0:0  ]                                M00_AXI_wvalid                      ;
// AXI64/128 bus -- DDR0
    wire    [43:0]                              DDR0_ARADDR                               ;
    wire    [1:0]                               DDR0_ARBURST                              ;
    wire    [13:0]                              DDR0_ARID                                 ;
    wire    [7:0]                               DDR0_ARLEN                                ;
    wire                                        DDR0_ARREADY                              ;
    wire    [2:0]                               DDR0_ARSIZE                               ;
    wire                                        DDR0_ARVALID                              ;
    wire    [2:0]                               DDR0_ARLOCK                               ;
    wire    [4:0]                               DDR0_ARCACHE                              ;
    wire    [2:0]                               DDR0_ARPROT                               ;

    wire    [127:0]                             DDR0_RDATA                                ;
    wire    [13:0]                              DDR0_RID                                  ;
    wire                                        DDR0_RLAST                                ;
    wire                                        DDR0_RREADY                               ;
    wire    [1:0]                               DDR0_RRESP                                ;
    wire                                        DDR0_RVALID                               ;

    wire    [43:0]                              DDR0_AWADDR                               ;
    wire    [1:0]                               DDR0_AWBURST                              ;
    wire    [13:0]                              DDR0_AWID                                 ;
    wire    [7:0]                               DDR0_AWLEN                                ;
    wire                                        DDR0_AWREADY                              ;
    wire    [2:0]                               DDR0_AWSIZE                               ;
    wire                                        DDR0_AWVALID                              ;
    wire    [2:0]                               DDR0_AWLOCK                               ;
    wire    [4:0]                               DDR0_AWCACHE                              ;
    wire    [2:0]                               DDR0_AWPROT                               ;

    wire    [13:0]                              DDR0_BID                                  ;
    wire                                        DDR0_BREADY                               ;
    wire    [1:0]                               DDR0_BRESP                                ;
    wire                                        DDR0_BVALID                               ;

    wire    [127:0]                             DDR0_WDATA                                ;
    wire    [13:0]                              DDR0_WID                                  ;
    wire                                        DDR0_WREADY                               ;
    wire    [15:0]                              DDR0_WSTRB                                ;
    wire                                        DDR0_WVALID                               ;
    wire                                        DDR0_WLAST                                ;


    wire    [43:0]                              DDR1_ARADDR                               ;
    wire    [1:0]                               DDR1_ARBURST                              ;
    wire    [13:0]                              DDR1_ARID                                 ;
    wire    [7:0]                               DDR1_ARLEN                                ;
    wire                                        DDR1_ARREADY                              ;
    wire    [2:0]                               DDR1_ARSIZE                               ;
    wire                                        DDR1_ARVALID                              ;
    wire    [2:0]                               DDR1_ARLOCK                               ;
    wire    [4:0]                               DDR1_ARCACHE                              ;
    wire    [2:0]                               DDR1_ARPROT                               ;

    wire    [127:0]                             DDR1_RDATA                                ;
    wire    [13:0]                              DDR1_RID                                  ;
    wire                                        DDR1_RLAST                                ;
    wire                                        DDR1_RREADY                               ;
    wire    [1:0]                               DDR1_RRESP                                ;
    wire                                        DDR1_RVALID                               ;

    wire    [43:0]                              DDR1_AWADDR                               ;
    wire    [1:0]                               DDR1_AWBURST                              ;
    wire    [13:0]                              DDR1_AWID                                 ;
    wire    [7:0]                               DDR1_AWLEN                                ;
    wire                                        DDR1_AWREADY                              ;
    wire    [2:0]                               DDR1_AWSIZE                               ;
    wire                                        DDR1_AWVALID                              ;
    wire    [2:0]                               DDR1_AWLOCK                               ;
    wire    [4:0]                               DDR1_AWCACHE                              ;
    wire    [2:0]                               DDR1_AWPROT                               ;

    wire    [13:0]                              DDR1_BID                                  ;
    wire                                        DDR1_BREADY                               ;
    wire    [1:0]                               DDR1_BRESP                                ;
    wire                                        DDR1_BVALID                               ;

    wire    [127:0]                             DDR1_WDATA                                ;
    wire    [13:0]                              DDR1_WID                                  ;
    wire                                        DDR1_WREADY                               ;
    wire    [15:0]                              DDR1_WSTRB                                ;
    wire                                        DDR1_WVALID                               ;
    wire                                        DDR1_WLAST                                ;
    wire                                        uart_txd                            ;

    wire    [1      -1 :0]                      usi_sclk_ie_n                       ;
    wire    [1      -1 :0]                      usi_sclk_i                          ;
    wire    [1      -1 :0]                      usi_sclk_oe_n                       ;
    wire    [1      -1 :0]                      usi_sclk_o                          ;
    wire    [1      -1 :0]                      usi_sd0_ie_n                        ;
    wire    [1      -1 :0]                      usi_sd0_i                           ;
    wire    [1      -1 :0]                      usi_sd0_oe_n                        ;
    wire    [1      -1 :0]                      usi_sd0_o                           ;
    wire    [1      -1 :0]                      usi_sd1_ie_n                        ;
    wire    [1      -1 :0]                      usi_sd1_i                           ;
    wire    [1      -1 :0]                      usi_nss_oe_n                        ;
    wire    [1      -1 :0]                      usi_nss_o                           ;
    wire    [1      -1 :0]                      usi_intr                            ;
    
    wire    [1      -1 :0]                      rtc_clk1hz                          ;
    wire    [1      -1 :0]                      rtc_intr                            ;

    wire    [1      -1 :0]                      can_host_irq                        ;
    wire    [19     -1 :0]                      can_host_if                         ;
    wire    [1      -1 :0]                      can_clk                             ;
    wire    [1      -1 :0]                      can_rxd                             ;
    wire    [1      -1 :0]                      can_txd                             ;
    wire    [1      -1 :0]                      can_stby                            ;

    wire    [1      -1 :0]                      pwm_intr                            ;
    wire    [1      -1 :0]                      pwm_pwm_a                           ;
    wire    [1      -1 :0]                      pwm_pwm_b                           ;

    wire    [32     -1 :0]                      gpio_intr                           ;
    wire    [32     -1 :0]                      gpio_in                             ;
    wire    [32     -1 :0]                      gpio_out                            ;
    wire    [32     -1 :0]                      gpio_ie                             ;
    wire    [32     -1 :0]                      gpio_oe                             ;

    wire    [1      -1 :0]                      timer_ext_in                        ;
    wire    [1      -1 :0]                      timer_intr                          ;

    wire    [1      -1 :0]                      wdt_intr                            ; 
    wire    [1      -1 :0]                      wdt_sys_rst_n                       ;

`ifdef FPGA_CLK
    wire                                        i_core_clk                          ;
    wire                                        i_axi_clk                           ;
    wire                                        i_apb_clk                           ;
    wire                                        i_adb_clk                           ;
    wire                                        i_ts_clk                            ;
    wire                                        i_trace_clk                         ;

    wire                                        i_core_rst_n                        ;
    wire                                        i_arst_n                            ;
    wire                                        i_prst_n                            ;

    reg                                         fpga_clk_p                          ;
    reg                                         fpga_clk_n                          ;
    
    reg   [28:0]                                apb_wait_cnt  = 29'b0               ;
    reg                                         apb_rst       = 1'b1                ; 
    
    reg   [28:0]                                axi_wait_cnt  = 29'b0               ;
    reg                                         axi_rst       = 1'b1                ; 
    
    reg   [28:0]                                core_wait_cnt  = 29'b0              ;
    reg                                         core_rst       = 1'b1               ; 


    wire  [127:0]                               wr_data                             ;
    wire  [127:0]                               rd_data                             ;
/////////////////////////////////////// Initialization //////////////////////////////////////
    initial begin
        fpga_clk_p                              = 1'b0                              ;
        fpga_clk_n                              = 1'b1                              ;
    end

//**************************************************************************************************************
//******************************************* Clock generate ***************************************************
//**************************************************************************************************************
    always #10  fpga_clk_p                      = ~fpga_clk_p                       ;
    always #10  fpga_clk_n                      = ~fpga_clk_n                       ;


//**************************************************************************************************************
//******************************************FPGA CLOCK & RESET**************************************************
//**************************************************************************************************************
    fpga_clk_top #
    (
                .CLK_OUT1_DIV        (8                                          ),
                .CLK_OUT2_DIV        (8                                          ),
                .CLK_OUT3_DIV        (4                                          )
    )   
    fpga_clk_top_isnt
    (
                .fpga_clk_p          (fpga_clk_p                                 ),     //input diff_clk_p
                .fpga_clk_n          (fpga_clk_n                                 ),     //input diff_clk_n
                .clk_out1            (dut_apb_clk                                ),     //output clk1:8MHz/CLK_OUT1_DIV
                .clk_out2            (dut_axi_clk                                ),     //output clk2:8MHz/CLK_OUT2_DIV
                .clk_out3            (dut_core_clk                               ),     //output clk3:8MHz/CLK_OUT3_DIV
                .crystal_clk_o       (crystal_clk                                ),     //output clk diff to single
                .pll_lock            (fpga_pll_lock                              )      //output pll lock 
    ); 

    //system reset ctrl
    always @(posedge dut_core_clk) begin
        if (apb_wait_cnt < 29'd100) begin
            apb_rst         <= 1'b1                                              ;
            apb_wait_cnt    <= apb_wait_cnt + 29'd1                              ;
        end 
        else begin
            apb_rst         <= 1'b0                                              ;
            apb_wait_cnt    <= apb_wait_cnt                                      ;
        end   
    end  



    always @(posedge dut_core_clk) begin
        if (axi_wait_cnt < 29'd200) begin
            axi_rst         <= 1'b1                                              ;
            axi_wait_cnt    <= axi_wait_cnt + 29'd1                              ;
        end 
        else begin
            axi_rst         <= 1'b0                                              ;
            axi_wait_cnt    <= axi_wait_cnt                                      ;
        end   
    end  

    assign      i_core_clk       =  dut_core_clk                                 ; 
    assign      i_axi_clk        =  dut_axi_clk                                  ;
    assign      i_adb_clk        =  dut_axi_clk                                  ;

    assign      i_ts_clk         =  dut_apb_clk                                  ;
    assign      i_apb_clk        =  dut_apb_clk                                  ;
    assign      i_trace_clk      =  dut_apb_clk                                  ;

    assign      i_core_rst_n     =  (~axi_rst)                                   ;     
    assign      i_arst_n         =  (~axi_rst)                                   ;    
    assign      i_prst_n         =  (~axi_rst)                                   ;   
    
    assign      ADBCLK           =  i_adb_clk                                    ;
    assign      CLK              =  i_core_clk                                   ;

`endif



spram_fpga_primitive#
(
    .ADDR_WIDTH   (8             ),
    .DATA_WIDTH   (128           ),
    .READ_LATENCY (1             )
)
 spram_fpga_primitive_inst
(
    .clk   (i_core_clk          ),
    .csn   (1'b0                ),
    .wen   (1'b1                ),
    .addr  (32'b0               ),
    .wdata (wr_data             ),
    .rdata (rd_data             )
);



`ifdef VCS_FSDB_DUMP
initial  begin
    $fsdbDumpfile("tb_top_sim.fsdb");
    $fsdbDumpvars(0,tb_top);
    $fsdbDumpSVA();
    $fsdbDumpMDA();//dump 2D signal
end
`endif


endmodule // tb_top
//`endif
