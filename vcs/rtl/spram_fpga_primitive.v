
//module name:spram_fpga_primitive
//author : wangcx
//time   : 2022.01.27
//device : FPGA
module spram_fpga_primitive
#(
    parameter   ADDR_WIDTH    =   6      ,//RAM DEEP
    parameter   DATA_WIDTH    =   128    ,//RAM WIDTH 
    parameter   READ_LATENCY  =   1      //RAM READ LATENCY
)(
    output                  [DATA_WIDTH -1 :0]  rdata                       ,// output data from fifo
    input  wire             [1          -1 :0]  clk                         ,// clk from Zeus
    input  wire             [1          -1 :0]  csn                         ,// read  enable
    input  wire             [1          -1 :0]  wen                         ,// write enable
    input  wire             [ADDR_WIDTH -1 :0]  addr                        ,
    input  wire             [DATA_WIDTH -1 :0]  wdata                        // write data in fifo
);

localparam   MEM_DEEP = 2**(ADDR_WIDTH);
// xpm_memory_tdpram: True Dual Port RAM
// Xilinx Parameterized Macro, Version 2017.4
             xpm_memory_tdpram # (
            
               // Common module parameters
               .MEMORY_SIZE             (MEM_DEEP*DATA_WIDTH),//positive integer,288(DEPTH)*256(WIDTH)=73728
               .MEMORY_PRIMITIVE        ("auto"),             //string; "auto", "distributed", "block" or "ultra";
               .CLOCKING_MODE           ("independent_clock"),//string; "common_clock", "independent_clock" 
               .MEMORY_INIT_FILE        ("none"),             //string; "none" or "<filename>.mem" 
               .MEMORY_INIT_PARAM       (""    ),             //string;
               .USE_MEM_INIT            (1),                  //integer; 0,1
               .WAKEUP_TIME             ("disable_sleep"),    //string; "disable_sleep" or "use_sleep_pin" 
               .MESSAGE_CONTROL         (0),                  //integer; 0,1
               .ECC_MODE                ("no_ecc"),           //string; "no_ecc", "encode_only", "decode_only" or "both_encode_and_decode" 
               .AUTO_SLEEP_TIME         (0),                  //Do not Change
               .USE_EMBEDDED_CONSTRAINT (0),                  //integer: 0,1
               .MEMORY_OPTIMIZATION     ("true"),             //string; "true", "false" 
            
               // Port A module parameters
               .WRITE_DATA_WIDTH_A      (DATA_WIDTH),         //positive integer
               .READ_DATA_WIDTH_A       (DATA_WIDTH),         //positive integer
               .BYTE_WRITE_WIDTH_A      (DATA_WIDTH),         //integer; 8, 9, or WRITE_DATA_WIDTH_A value
               .ADDR_WIDTH_A            (ADDR_WIDTH),         //positive integer
               .READ_RESET_VALUE_A      ("0"),                //string
               .READ_LATENCY_A          (READ_LATENCY),       //non-negative integer
               .WRITE_MODE_A            ("no_change"),        //string; "write_first", "read_first", "no_change" 
            
               // Port B module parameters
               .WRITE_DATA_WIDTH_B      (DATA_WIDTH),         //positive integer
               .READ_DATA_WIDTH_B       (DATA_WIDTH),         //positive integer
               .BYTE_WRITE_WIDTH_B      (DATA_WIDTH),         //integer; 8, 9, or WRITE_DATA_WIDTH_B value
               .ADDR_WIDTH_B            (ADDR_WIDTH),         //positive integer
               .READ_RESET_VALUE_B      ("0"),                //vector of READ_DATA_WIDTH_B bits
               .READ_LATENCY_B          (READ_LATENCY),       //non-negative integer
               .WRITE_MODE_B            ("no_change")         //string; "write_first", "read_first", "no_change" 
            
             ) xpm_memory_tdpram_inst (
            
               // Common module ports
               .sleep                   (1'b0),
            
               // Port A module ports
               .clka                    (clk),
               .rsta                    (1'b0),
               .ena                     ((~csn ) & wen),
               .regcea                  (1'b1),
               .wea                     (1'b0),
               .addra                   (addr),
               .dina                    (),
               .injectsbiterra          (1'b0),
               .injectdbiterra          (1'b0),
               .douta                   (rdata),
               .sbiterra                (),
               .dbiterra                (),
            
               // Port B module ports
               .clkb                    (clk),
               .rstb                    (1'b0),
               .enb                     (1'b1),
               .regceb                  (1'b1),
               .web                     ((~csn ) & (~wen)),
               .addrb                   (addr),
               .dinb                    (wdata),
               .injectsbiterrb          (1'b0),
               .injectdbiterrb          (1'b0),
               .doutb                   (),
               .sbiterrb                (),
               .dbiterrb                ()
            
             );  



endmodule
