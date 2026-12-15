# AXI Write Interface
proc axi_write {addr data} {
force tb_top.axi_full_tx_addr ${addr}
force tb_top.axi_full_tx_data ${data}
force tb_top.axi_full_txn 1
run 250 ns 
force tb_top.axi_full_txn 0
while {1} {
  set bready    [get tb_top.M00_AXI_bready]
  set value   [string rang $bready 2 2]

  if {$value} {
    puts "write addr ${addr} ${data} done"
    break
  } else {
    run 25 ns
    continue
  }

}

run 1us

}




# AXI Read Interface
proc axi_read {addr} {
force tb_top.axi_full_rx_addr ${addr}
force tb_top.axi_full_rxn 1
run 125 ns 
force tb_top.axi_full_rxn 0
run 125 ns

while {1} {
  set last    [get tb_top.M00_AXI_rlast]
  set ready    [get tb_top.M00_AXI_rready]
  set rvalid    [get tb_top.M00_AXI_rvalid]
  
  set value1   [string rang $last 2 2]
  set value2   [string rang $ready 2 2]
  set value3   [string rang $ready 2 2]
  puts "rlast:$value1"
  puts "rready:$value2"
  puts "rvalid:$value3\n"

  if {$value1 & $value2 & $value3} {
    set data [get tb_top.M00_AXI_rdata]
    # puts $data
    set value   [string rang $data 2 33]
    # puts $value
    set data_hex [format "%x" "0b$value"]
    puts "0x$data_hex"
    return "0x$data_hex"
    # return "0b$value"
    # return $data
    break
  } else {
    run 5 ns
    continue
  }

}
run 1us

}




# APB Write Interface
proc apb_write {addr data} {
force tb_top.WR_apb_paddr ${addr}
force tb_top.WR_apb_data ${data}
force tb_top.WR_test 1
run 2000 ns 
force tb_top.WR_test 0
run 8 us

}

# APB Read Interface
proc apb_read {addr} {
force tb_top.RD_apb_paddr ${addr}
force tb_top.RD_test 1
run 2000 ns 
force tb_top.RD_test 0
run 8 us
set data [get tb_top.LSP_PRDATA]
return $data
}

# Memory Read Interface0
proc mem_read {fname start end} {
memory -read tb_top.axi_sram_v1_0_inst0.axi_sram_v1_0_S00_AXI_inst.sram_1p_128b_inst.mem -file ${fname} -radix hex -start ${start} -end ${end}
}

# Memory Write Interface0
proc mem_write {fname start end} {
memory -write tb_top.axi_sram_v1_0_inst0.axi_sram_v1_0_S00_AXI_inst.sram_1p_128b_inst.mem -file ${fname} -radix hex -start ${start} -end ${end}
}




# Get Interrupt and Close File
proc get_interrupt {rundelay} {
# run 300us
run ${rundelay} us
while {1} {
if {[get tb_top.dut_interrupt_sign]} {
run 1 us
force tb_top.rev_data_done 1
run 100 ns
force tb_top.rev_data_done 0

puts "receive data done and sim break"
break
} else {
puts "sim go on to free run 50 us and wait for reveive done"
run 50 us
continue
}
}

}

proc get_data_len {file key} {
set key_size  [string length $key]
set fileid0 [open ${file} r]
while {1} {
  gets $fileid0 line0
  set line_length      [string length $line0]
  set key_last    [string last $key $line0]
  set key_value [ string rang $line0 [expr $key_last+3+$key_size] [expr $line_length-1]  ]
  if {$key_last >= 0} {
    puts "key:$key"
    puts "line:${line0}"
    puts "key_value:${key_value}"
    return $key_value
    break
  } else {
    continue
  }

}
close $fileid0
}
