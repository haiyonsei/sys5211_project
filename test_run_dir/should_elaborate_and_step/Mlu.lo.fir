FIRRTL version 1.2.0
circuit Mlu :
  module Arbiter4_MluCmd :
    input clock : Clock
    input reset : UInt<1>
    output io_in_0_ready : UInt<1> @[src/main/scala/chisel3/util/Arbiter.scala 140:14]
    input io_in_0_valid : UInt<1> @[src/main/scala/chisel3/util/Arbiter.scala 140:14]
    input io_in_0_bits_addr : UInt<5> @[src/main/scala/chisel3/util/Arbiter.scala 140:14]
    input io_in_0_bits_op : UInt<3> @[src/main/scala/chisel3/util/Arbiter.scala 140:14]
    output io_in_1_ready : UInt<1> @[src/main/scala/chisel3/util/Arbiter.scala 140:14]
    input io_in_1_valid : UInt<1> @[src/main/scala/chisel3/util/Arbiter.scala 140:14]
    input io_in_1_bits_addr : UInt<5> @[src/main/scala/chisel3/util/Arbiter.scala 140:14]
    input io_in_1_bits_op : UInt<3> @[src/main/scala/chisel3/util/Arbiter.scala 140:14]
    output io_in_2_ready : UInt<1> @[src/main/scala/chisel3/util/Arbiter.scala 140:14]
    input io_in_2_valid : UInt<1> @[src/main/scala/chisel3/util/Arbiter.scala 140:14]
    input io_in_2_bits_addr : UInt<5> @[src/main/scala/chisel3/util/Arbiter.scala 140:14]
    input io_in_2_bits_op : UInt<3> @[src/main/scala/chisel3/util/Arbiter.scala 140:14]
    output io_in_3_ready : UInt<1> @[src/main/scala/chisel3/util/Arbiter.scala 140:14]
    input io_in_3_valid : UInt<1> @[src/main/scala/chisel3/util/Arbiter.scala 140:14]
    input io_in_3_bits_addr : UInt<5> @[src/main/scala/chisel3/util/Arbiter.scala 140:14]
    input io_in_3_bits_op : UInt<3> @[src/main/scala/chisel3/util/Arbiter.scala 140:14]
    input io_out_ready : UInt<1> @[src/main/scala/chisel3/util/Arbiter.scala 140:14]
    output io_out_valid : UInt<1> @[src/main/scala/chisel3/util/Arbiter.scala 140:14]
    output io_out_bits_addr : UInt<5> @[src/main/scala/chisel3/util/Arbiter.scala 140:14]
    output io_out_bits_op : UInt<3> @[src/main/scala/chisel3/util/Arbiter.scala 140:14]
    output io_chosen : UInt<2> @[src/main/scala/chisel3/util/Arbiter.scala 140:14]

    node _GEN_0 = mux(io_in_2_valid, UInt<2>("h2"), UInt<2>("h3")) @[src/main/scala/chisel3/util/Arbiter.scala 142:13 145:26 146:17]
    node _GEN_1 = mux(io_in_2_valid, io_in_2_bits_addr, io_in_3_bits_addr) @[src/main/scala/chisel3/util/Arbiter.scala 143:15 145:26 147:19]
    node _GEN_2 = mux(io_in_2_valid, io_in_2_bits_op, io_in_3_bits_op) @[src/main/scala/chisel3/util/Arbiter.scala 143:15 145:26 147:19]
    node _GEN_3 = mux(io_in_1_valid, UInt<1>("h1"), _GEN_0) @[src/main/scala/chisel3/util/Arbiter.scala 145:26 146:17]
    node _GEN_4 = mux(io_in_1_valid, io_in_1_bits_addr, _GEN_1) @[src/main/scala/chisel3/util/Arbiter.scala 145:26 147:19]
    node _GEN_5 = mux(io_in_1_valid, io_in_1_bits_op, _GEN_2) @[src/main/scala/chisel3/util/Arbiter.scala 145:26 147:19]
    node _GEN_6 = mux(io_in_0_valid, UInt<1>("h0"), _GEN_3) @[src/main/scala/chisel3/util/Arbiter.scala 145:26 146:17]
    node _GEN_7 = mux(io_in_0_valid, io_in_0_bits_addr, _GEN_4) @[src/main/scala/chisel3/util/Arbiter.scala 145:26 147:19]
    node _GEN_8 = mux(io_in_0_valid, io_in_0_bits_op, _GEN_5) @[src/main/scala/chisel3/util/Arbiter.scala 145:26 147:19]
    node _grant_T = or(io_in_0_valid, io_in_1_valid) @[src/main/scala/chisel3/util/Arbiter.scala 45:68]
    node _grant_T_1 = or(_grant_T, io_in_2_valid) @[src/main/scala/chisel3/util/Arbiter.scala 45:68]
    node grant_1 = eq(io_in_0_valid, UInt<1>("h0")) @[src/main/scala/chisel3/util/Arbiter.scala 45:78]
    node grant_2 = eq(_grant_T, UInt<1>("h0")) @[src/main/scala/chisel3/util/Arbiter.scala 45:78]
    node grant_3 = eq(_grant_T_1, UInt<1>("h0")) @[src/main/scala/chisel3/util/Arbiter.scala 45:78]
    node _io_in_0_ready_T = and(UInt<1>("h1"), io_out_ready) @[src/main/scala/chisel3/util/Arbiter.scala 153:19]
    node _io_in_1_ready_T = and(grant_1, io_out_ready) @[src/main/scala/chisel3/util/Arbiter.scala 153:19]
    node _io_in_2_ready_T = and(grant_2, io_out_ready) @[src/main/scala/chisel3/util/Arbiter.scala 153:19]
    node _io_in_3_ready_T = and(grant_3, io_out_ready) @[src/main/scala/chisel3/util/Arbiter.scala 153:19]
    node _io_out_valid_T = eq(grant_3, UInt<1>("h0")) @[src/main/scala/chisel3/util/Arbiter.scala 154:19]
    node _io_out_valid_T_1 = or(_io_out_valid_T, io_in_3_valid) @[src/main/scala/chisel3/util/Arbiter.scala 154:31]
    io_in_0_ready <= _io_in_0_ready_T @[src/main/scala/chisel3/util/Arbiter.scala 153:14]
    io_in_1_ready <= _io_in_1_ready_T @[src/main/scala/chisel3/util/Arbiter.scala 153:14]
    io_in_2_ready <= _io_in_2_ready_T @[src/main/scala/chisel3/util/Arbiter.scala 153:14]
    io_in_3_ready <= _io_in_3_ready_T @[src/main/scala/chisel3/util/Arbiter.scala 153:14]
    io_out_valid <= _io_out_valid_T_1 @[src/main/scala/chisel3/util/Arbiter.scala 154:16]
    io_out_bits_addr <= _GEN_7
    io_out_bits_op <= _GEN_8
    io_chosen <= _GEN_6

  module Queue1_MluStage1 :
    input clock : Clock
    input reset : UInt<1>
    output io_enq_ready : UInt<1> @[src/main/scala/chisel3/util/Decoupled.scala 256:14]
    input io_enq_valid : UInt<1> @[src/main/scala/chisel3/util/Decoupled.scala 256:14]
    input io_enq_bits_rd : UInt<5> @[src/main/scala/chisel3/util/Decoupled.scala 256:14]
    input io_enq_bits_op : UInt<3> @[src/main/scala/chisel3/util/Decoupled.scala 256:14]
    input io_enq_bits_sel : UInt<4> @[src/main/scala/chisel3/util/Decoupled.scala 256:14]
    input io_deq_ready : UInt<1> @[src/main/scala/chisel3/util/Decoupled.scala 256:14]
    output io_deq_valid : UInt<1> @[src/main/scala/chisel3/util/Decoupled.scala 256:14]
    output io_deq_bits_rd : UInt<5> @[src/main/scala/chisel3/util/Decoupled.scala 256:14]
    output io_deq_bits_op : UInt<3> @[src/main/scala/chisel3/util/Decoupled.scala 256:14]
    output io_deq_bits_sel : UInt<4> @[src/main/scala/chisel3/util/Decoupled.scala 256:14]
    output io_count : UInt<1> @[src/main/scala/chisel3/util/Decoupled.scala 256:14]

    mem ram_rd : @[src/main/scala/chisel3/util/Decoupled.scala 257:91]
      data-type => UInt<5>
      depth => 1
      read-latency => 0
      write-latency => 1
      reader => io_deq_bits_MPORT
      writer => MPORT
      read-under-write => undefined
    mem ram_op : @[src/main/scala/chisel3/util/Decoupled.scala 257:91]
      data-type => UInt<3>
      depth => 1
      read-latency => 0
      write-latency => 1
      reader => io_deq_bits_MPORT
      writer => MPORT
      read-under-write => undefined
    mem ram_sel : @[src/main/scala/chisel3/util/Decoupled.scala 257:91]
      data-type => UInt<4>
      depth => 1
      read-latency => 0
      write-latency => 1
      reader => io_deq_bits_MPORT
      writer => MPORT
      read-under-write => undefined
    reg maybe_full : UInt<1>, clock with :
      reset => (UInt<1>("h0"), maybe_full) @[src/main/scala/chisel3/util/Decoupled.scala 260:27]
    node _GEN_8 = mux(UInt<1>("h0"), UInt<1>("h0"), UInt<1>("h0")) @[src/main/scala/chisel3/util/Decoupled.scala 280:15 src/main/scala/chisel3/util/Counter.scala 98:11 61:73]
    node enq_ptr_value = _GEN_8 @[src/main/scala/chisel3/util/Counter.scala 61:73]
    node deq_ptr_value = _GEN_8 @[src/main/scala/chisel3/util/Counter.scala 61:73]
    node ptr_match = eq(enq_ptr_value, deq_ptr_value) @[src/main/scala/chisel3/util/Decoupled.scala 261:33]
    node _empty_T = eq(maybe_full, UInt<1>("h0")) @[src/main/scala/chisel3/util/Decoupled.scala 262:28]
    node empty = and(ptr_match, _empty_T) @[src/main/scala/chisel3/util/Decoupled.scala 262:25]
    node full = and(ptr_match, maybe_full) @[src/main/scala/chisel3/util/Decoupled.scala 263:24]
    node _do_enq_T = and(io_enq_ready, io_enq_valid) @[src/main/scala/chisel3/util/Decoupled.scala 52:35]
    node _do_deq_T = and(io_deq_ready, io_deq_valid) @[src/main/scala/chisel3/util/Decoupled.scala 52:35]
    node do_enq = _do_enq_T @[src/main/scala/chisel3/util/Decoupled.scala 264:{27,27}]
    node _GEN_0 = validif(do_enq, UInt<1>("h0")) @[src/main/scala/chisel3/util/Decoupled.scala 270:16 271:8]
    node _GEN_1 = validif(do_enq, clock) @[src/main/scala/chisel3/util/Decoupled.scala 270:16 271:8]
    node _GEN_2 = mux(do_enq, UInt<1>("h1"), UInt<1>("h0")) @[src/main/scala/chisel3/util/Decoupled.scala 270:16 271:8 257:91]
    node _GEN_3 = validif(do_enq, UInt<1>("h1")) @[src/main/scala/chisel3/util/Decoupled.scala 270:16 271:24]
    node _GEN_4 = validif(do_enq, io_enq_bits_rd) @[src/main/scala/chisel3/util/Decoupled.scala 270:16 271:24]
    node _GEN_5 = validif(do_enq, io_enq_bits_op) @[src/main/scala/chisel3/util/Decoupled.scala 270:16 271:24]
    node _GEN_6 = validif(do_enq, io_enq_bits_sel) @[src/main/scala/chisel3/util/Decoupled.scala 270:16 271:24]
    node do_deq = _do_deq_T @[src/main/scala/chisel3/util/Decoupled.scala 265:{27,27}]
    node _T = neq(do_enq, do_deq) @[src/main/scala/chisel3/util/Decoupled.scala 277:15]
    node _GEN_7 = mux(_T, do_enq, maybe_full) @[src/main/scala/chisel3/util/Decoupled.scala 277:27 278:16 260:27]
    node _GEN_9 = mux(UInt<1>("h0"), UInt<1>("h0"), _GEN_7) @[src/main/scala/chisel3/util/Decoupled.scala 280:15 283:16]
    node _io_deq_valid_T = eq(empty, UInt<1>("h0")) @[src/main/scala/chisel3/util/Decoupled.scala 286:19]
    node _io_enq_ready_T = eq(full, UInt<1>("h0")) @[src/main/scala/chisel3/util/Decoupled.scala 287:19]
    node _GEN_10 = mux(io_deq_ready, UInt<1>("h1"), _io_enq_ready_T) @[src/main/scala/chisel3/util/Decoupled.scala 287:16 307:{24,39}]
    node _ptr_diff_T = sub(enq_ptr_value, deq_ptr_value) @[src/main/scala/chisel3/util/Decoupled.scala 310:32]
    node ptr_diff = tail(_ptr_diff_T, 1) @[src/main/scala/chisel3/util/Decoupled.scala 310:32]
    node _io_count_T = and(maybe_full, ptr_match) @[src/main/scala/chisel3/util/Decoupled.scala 313:32]
    node _io_count_T_1 = mux(_io_count_T, UInt<1>("h1"), UInt<1>("h0")) @[src/main/scala/chisel3/util/Decoupled.scala 313:20]
    node _io_count_T_2 = or(_io_count_T_1, ptr_diff) @[src/main/scala/chisel3/util/Decoupled.scala 313:62]
    io_enq_ready <= _GEN_10
    io_deq_valid <= _io_deq_valid_T @[src/main/scala/chisel3/util/Decoupled.scala 286:16]
    io_deq_bits_rd <= ram_rd.io_deq_bits_MPORT.data @[src/main/scala/chisel3/util/Decoupled.scala 294:17]
    io_deq_bits_op <= ram_op.io_deq_bits_MPORT.data @[src/main/scala/chisel3/util/Decoupled.scala 294:17]
    io_deq_bits_sel <= ram_sel.io_deq_bits_MPORT.data @[src/main/scala/chisel3/util/Decoupled.scala 294:17]
    io_count <= _io_count_T_2 @[src/main/scala/chisel3/util/Decoupled.scala 313:14]
    ram_rd.io_deq_bits_MPORT.addr <= UInt<1>("h0") @[src/main/scala/chisel3/util/Decoupled.scala 294:23]
    ram_op.io_deq_bits_MPORT.addr <= UInt<1>("h0") @[src/main/scala/chisel3/util/Decoupled.scala 294:23]
    ram_sel.io_deq_bits_MPORT.addr <= UInt<1>("h0") @[src/main/scala/chisel3/util/Decoupled.scala 294:23]
    ram_rd.io_deq_bits_MPORT.en <= UInt<1>("h1") @[src/main/scala/chisel3/util/Decoupled.scala 294:23]
    ram_op.io_deq_bits_MPORT.en <= UInt<1>("h1") @[src/main/scala/chisel3/util/Decoupled.scala 294:23]
    ram_sel.io_deq_bits_MPORT.en <= UInt<1>("h1") @[src/main/scala/chisel3/util/Decoupled.scala 294:23]
    ram_rd.io_deq_bits_MPORT.clk <= clock @[src/main/scala/chisel3/util/Decoupled.scala 294:23]
    ram_op.io_deq_bits_MPORT.clk <= clock @[src/main/scala/chisel3/util/Decoupled.scala 294:23]
    ram_sel.io_deq_bits_MPORT.clk <= clock @[src/main/scala/chisel3/util/Decoupled.scala 294:23]
    ram_rd.MPORT.addr <= _GEN_0
    ram_op.MPORT.addr <= _GEN_0
    ram_sel.MPORT.addr <= _GEN_0
    ram_rd.MPORT.en <= _GEN_2
    ram_op.MPORT.en <= _GEN_2
    ram_sel.MPORT.en <= _GEN_2
    ram_rd.MPORT.clk <= _GEN_1
    ram_op.MPORT.clk <= _GEN_1
    ram_sel.MPORT.clk <= _GEN_1
    ram_rd.MPORT.data <= _GEN_4
    ram_op.MPORT.data <= _GEN_5
    ram_sel.MPORT.data <= _GEN_6
    ram_rd.MPORT.mask <= _GEN_3
    ram_op.MPORT.mask <= _GEN_3
    ram_sel.MPORT.mask <= _GEN_3
    maybe_full <= mux(reset, UInt<1>("h0"), _GEN_9) @[src/main/scala/chisel3/util/Decoupled.scala 260:{27,27}]

  module Queue1_MluStage2 :
    input clock : Clock
    input reset : UInt<1>
    output io_enq_ready : UInt<1> @[src/main/scala/chisel3/util/Decoupled.scala 256:14]
    input io_enq_valid : UInt<1> @[src/main/scala/chisel3/util/Decoupled.scala 256:14]
    input io_enq_bits_rd : UInt<5> @[src/main/scala/chisel3/util/Decoupled.scala 256:14]
    input io_enq_bits_op : UInt<3> @[src/main/scala/chisel3/util/Decoupled.scala 256:14]
    input io_enq_bits_prod : SInt<66> @[src/main/scala/chisel3/util/Decoupled.scala 256:14]
    input io_deq_ready : UInt<1> @[src/main/scala/chisel3/util/Decoupled.scala 256:14]
    output io_deq_valid : UInt<1> @[src/main/scala/chisel3/util/Decoupled.scala 256:14]
    output io_deq_bits_rd : UInt<5> @[src/main/scala/chisel3/util/Decoupled.scala 256:14]
    output io_deq_bits_op : UInt<3> @[src/main/scala/chisel3/util/Decoupled.scala 256:14]
    output io_deq_bits_prod : SInt<66> @[src/main/scala/chisel3/util/Decoupled.scala 256:14]
    output io_count : UInt<1> @[src/main/scala/chisel3/util/Decoupled.scala 256:14]

    mem ram_rd : @[src/main/scala/chisel3/util/Decoupled.scala 257:91]
      data-type => UInt<5>
      depth => 1
      read-latency => 0
      write-latency => 1
      reader => io_deq_bits_MPORT
      writer => MPORT
      read-under-write => undefined
    mem ram_op : @[src/main/scala/chisel3/util/Decoupled.scala 257:91]
      data-type => UInt<3>
      depth => 1
      read-latency => 0
      write-latency => 1
      reader => io_deq_bits_MPORT
      writer => MPORT
      read-under-write => undefined
    mem ram_prod : @[src/main/scala/chisel3/util/Decoupled.scala 257:91]
      data-type => SInt<66>
      depth => 1
      read-latency => 0
      write-latency => 1
      reader => io_deq_bits_MPORT
      writer => MPORT
      read-under-write => undefined
    reg maybe_full : UInt<1>, clock with :
      reset => (UInt<1>("h0"), maybe_full) @[src/main/scala/chisel3/util/Decoupled.scala 260:27]
    node _GEN_8 = mux(UInt<1>("h0"), UInt<1>("h0"), UInt<1>("h0")) @[src/main/scala/chisel3/util/Decoupled.scala 280:15 src/main/scala/chisel3/util/Counter.scala 98:11 61:73]
    node enq_ptr_value = _GEN_8 @[src/main/scala/chisel3/util/Counter.scala 61:73]
    node deq_ptr_value = _GEN_8 @[src/main/scala/chisel3/util/Counter.scala 61:73]
    node ptr_match = eq(enq_ptr_value, deq_ptr_value) @[src/main/scala/chisel3/util/Decoupled.scala 261:33]
    node _empty_T = eq(maybe_full, UInt<1>("h0")) @[src/main/scala/chisel3/util/Decoupled.scala 262:28]
    node empty = and(ptr_match, _empty_T) @[src/main/scala/chisel3/util/Decoupled.scala 262:25]
    node full = and(ptr_match, maybe_full) @[src/main/scala/chisel3/util/Decoupled.scala 263:24]
    node _do_enq_T = and(io_enq_ready, io_enq_valid) @[src/main/scala/chisel3/util/Decoupled.scala 52:35]
    node _do_deq_T = and(io_deq_ready, io_deq_valid) @[src/main/scala/chisel3/util/Decoupled.scala 52:35]
    node do_enq = _do_enq_T @[src/main/scala/chisel3/util/Decoupled.scala 264:{27,27}]
    node _GEN_0 = validif(do_enq, UInt<1>("h0")) @[src/main/scala/chisel3/util/Decoupled.scala 270:16 271:8]
    node _GEN_1 = validif(do_enq, clock) @[src/main/scala/chisel3/util/Decoupled.scala 270:16 271:8]
    node _GEN_2 = mux(do_enq, UInt<1>("h1"), UInt<1>("h0")) @[src/main/scala/chisel3/util/Decoupled.scala 270:16 271:8 257:91]
    node _GEN_3 = validif(do_enq, UInt<1>("h1")) @[src/main/scala/chisel3/util/Decoupled.scala 270:16 271:24]
    node _GEN_4 = validif(do_enq, io_enq_bits_rd) @[src/main/scala/chisel3/util/Decoupled.scala 270:16 271:24]
    node _GEN_5 = validif(do_enq, io_enq_bits_op) @[src/main/scala/chisel3/util/Decoupled.scala 270:16 271:24]
    node _GEN_6 = validif(do_enq, io_enq_bits_prod) @[src/main/scala/chisel3/util/Decoupled.scala 270:16 271:24]
    node do_deq = _do_deq_T @[src/main/scala/chisel3/util/Decoupled.scala 265:{27,27}]
    node _T = neq(do_enq, do_deq) @[src/main/scala/chisel3/util/Decoupled.scala 277:15]
    node _GEN_7 = mux(_T, do_enq, maybe_full) @[src/main/scala/chisel3/util/Decoupled.scala 277:27 278:16 260:27]
    node _GEN_9 = mux(UInt<1>("h0"), UInt<1>("h0"), _GEN_7) @[src/main/scala/chisel3/util/Decoupled.scala 280:15 283:16]
    node _io_deq_valid_T = eq(empty, UInt<1>("h0")) @[src/main/scala/chisel3/util/Decoupled.scala 286:19]
    node _io_enq_ready_T = eq(full, UInt<1>("h0")) @[src/main/scala/chisel3/util/Decoupled.scala 287:19]
    node _GEN_10 = mux(io_deq_ready, UInt<1>("h1"), _io_enq_ready_T) @[src/main/scala/chisel3/util/Decoupled.scala 287:16 307:{24,39}]
    node _ptr_diff_T = sub(enq_ptr_value, deq_ptr_value) @[src/main/scala/chisel3/util/Decoupled.scala 310:32]
    node ptr_diff = tail(_ptr_diff_T, 1) @[src/main/scala/chisel3/util/Decoupled.scala 310:32]
    node _io_count_T = and(maybe_full, ptr_match) @[src/main/scala/chisel3/util/Decoupled.scala 313:32]
    node _io_count_T_1 = mux(_io_count_T, UInt<1>("h1"), UInt<1>("h0")) @[src/main/scala/chisel3/util/Decoupled.scala 313:20]
    node _io_count_T_2 = or(_io_count_T_1, ptr_diff) @[src/main/scala/chisel3/util/Decoupled.scala 313:62]
    io_enq_ready <= _GEN_10
    io_deq_valid <= _io_deq_valid_T @[src/main/scala/chisel3/util/Decoupled.scala 286:16]
    io_deq_bits_rd <= ram_rd.io_deq_bits_MPORT.data @[src/main/scala/chisel3/util/Decoupled.scala 294:17]
    io_deq_bits_op <= ram_op.io_deq_bits_MPORT.data @[src/main/scala/chisel3/util/Decoupled.scala 294:17]
    io_deq_bits_prod <= ram_prod.io_deq_bits_MPORT.data @[src/main/scala/chisel3/util/Decoupled.scala 294:17]
    io_count <= _io_count_T_2 @[src/main/scala/chisel3/util/Decoupled.scala 313:14]
    ram_rd.io_deq_bits_MPORT.addr <= UInt<1>("h0") @[src/main/scala/chisel3/util/Decoupled.scala 294:23]
    ram_op.io_deq_bits_MPORT.addr <= UInt<1>("h0") @[src/main/scala/chisel3/util/Decoupled.scala 294:23]
    ram_prod.io_deq_bits_MPORT.addr <= UInt<1>("h0") @[src/main/scala/chisel3/util/Decoupled.scala 294:23]
    ram_rd.io_deq_bits_MPORT.en <= UInt<1>("h1") @[src/main/scala/chisel3/util/Decoupled.scala 294:23]
    ram_op.io_deq_bits_MPORT.en <= UInt<1>("h1") @[src/main/scala/chisel3/util/Decoupled.scala 294:23]
    ram_prod.io_deq_bits_MPORT.en <= UInt<1>("h1") @[src/main/scala/chisel3/util/Decoupled.scala 294:23]
    ram_rd.io_deq_bits_MPORT.clk <= clock @[src/main/scala/chisel3/util/Decoupled.scala 294:23]
    ram_op.io_deq_bits_MPORT.clk <= clock @[src/main/scala/chisel3/util/Decoupled.scala 294:23]
    ram_prod.io_deq_bits_MPORT.clk <= clock @[src/main/scala/chisel3/util/Decoupled.scala 294:23]
    ram_rd.MPORT.addr <= _GEN_0
    ram_op.MPORT.addr <= _GEN_0
    ram_prod.MPORT.addr <= _GEN_0
    ram_rd.MPORT.en <= _GEN_2
    ram_op.MPORT.en <= _GEN_2
    ram_prod.MPORT.en <= _GEN_2
    ram_rd.MPORT.clk <= _GEN_1
    ram_op.MPORT.clk <= _GEN_1
    ram_prod.MPORT.clk <= _GEN_1
    ram_rd.MPORT.data <= _GEN_4
    ram_op.MPORT.data <= _GEN_5
    ram_prod.MPORT.data <= _GEN_6
    ram_rd.MPORT.mask <= _GEN_3
    ram_op.MPORT.mask <= _GEN_3
    ram_prod.MPORT.mask <= _GEN_3
    maybe_full <= mux(reset, UInt<1>("h0"), _GEN_9) @[src/main/scala/chisel3/util/Decoupled.scala 260:{27,27}]

  module Mlu :
    input clock : Clock
    input reset : UInt<1>
    output io_req_0_ready : UInt<1> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_req_0_valid : UInt<1> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_req_0_bits_addr : UInt<5> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_req_0_bits_op : UInt<3> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    output io_req_1_ready : UInt<1> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_req_1_valid : UInt<1> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_req_1_bits_addr : UInt<5> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_req_1_bits_op : UInt<3> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    output io_req_2_ready : UInt<1> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_req_2_valid : UInt<1> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_req_2_bits_addr : UInt<5> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_req_2_bits_op : UInt<3> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    output io_req_3_ready : UInt<1> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_req_3_valid : UInt<1> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_req_3_bits_addr : UInt<5> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_req_3_bits_op : UInt<3> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_rs1_0_valid : UInt<1> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_rs1_0_data : UInt<32> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_rs1_1_valid : UInt<1> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_rs1_1_data : UInt<32> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_rs1_2_valid : UInt<1> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_rs1_2_data : UInt<32> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_rs1_3_valid : UInt<1> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_rs1_3_data : UInt<32> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_rs2_0_valid : UInt<1> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_rs2_0_data : UInt<32> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_rs2_1_valid : UInt<1> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_rs2_1_data : UInt<32> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_rs2_2_valid : UInt<1> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_rs2_2_data : UInt<32> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_rs2_3_valid : UInt<1> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_rs2_3_data : UInt<32> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    input io_rd_ready : UInt<1> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    output io_rd_valid : UInt<1> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    output io_rd_bits_addr : UInt<5> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]
    output io_rd_bits_data : UInt<32> @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 56:14]

    inst arb of Arbiter4_MluCmd @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 67:19]
    inst stage2Input_q of Queue1_MluStage1 @[src/main/scala/chisel3/util/Decoupled.scala 364:21]
    inst stage3Input_q of Queue1_MluStage2 @[src/main/scala/chisel3/util/Decoupled.scala 364:21]
    node _stage1_bits_sel_T = dshl(UInt<1>("h1"), arb.io_chosen) @[src/main/scala/chisel3/util/OneHot.scala 58:35]
    node _rs1_T = bits(stage2Input_q.io_deq_bits_sel, 0, 0) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 84:74]
    node _rs1_T_1 = and(stage2Input_q.io_deq_valid, _rs1_T) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 84:66]
    node _rs1_T_2 = mux(_rs1_T_1, io_rs1_0_data, UInt<32>("h0")) @[hdl/chisel/src/common/Library.scala 22:8]
    node _rs1_T_3 = bits(stage2Input_q.io_deq_bits_sel, 1, 1) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 84:74]
    node _rs1_T_4 = and(stage2Input_q.io_deq_valid, _rs1_T_3) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 84:66]
    node _rs1_T_5 = mux(_rs1_T_4, io_rs1_1_data, UInt<32>("h0")) @[hdl/chisel/src/common/Library.scala 22:8]
    node _rs1_T_6 = bits(stage2Input_q.io_deq_bits_sel, 2, 2) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 84:74]
    node _rs1_T_7 = and(stage2Input_q.io_deq_valid, _rs1_T_6) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 84:66]
    node _rs1_T_8 = mux(_rs1_T_7, io_rs1_2_data, UInt<32>("h0")) @[hdl/chisel/src/common/Library.scala 22:8]
    node _rs1_T_9 = bits(stage2Input_q.io_deq_bits_sel, 3, 3) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 84:74]
    node _rs1_T_10 = and(stage2Input_q.io_deq_valid, _rs1_T_9) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 84:66]
    node _rs1_T_11 = mux(_rs1_T_10, io_rs1_3_data, UInt<32>("h0")) @[hdl/chisel/src/common/Library.scala 22:8]
    node _rs1_T_12 = or(_rs1_T_2, _rs1_T_5) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 84:105]
    node _rs1_T_13 = or(_rs1_T_12, _rs1_T_8) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 84:105]
    node rs1 = or(_rs1_T_13, _rs1_T_11) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 84:105]
    node _rs2_T = bits(stage2Input_q.io_deq_bits_sel, 0, 0) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 85:74]
    node _rs2_T_1 = and(stage2Input_q.io_deq_valid, _rs2_T) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 85:66]
    node _rs2_T_2 = mux(_rs2_T_1, io_rs2_0_data, UInt<32>("h0")) @[hdl/chisel/src/common/Library.scala 22:8]
    node _rs2_T_3 = bits(stage2Input_q.io_deq_bits_sel, 1, 1) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 85:74]
    node _rs2_T_4 = and(stage2Input_q.io_deq_valid, _rs2_T_3) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 85:66]
    node _rs2_T_5 = mux(_rs2_T_4, io_rs2_1_data, UInt<32>("h0")) @[hdl/chisel/src/common/Library.scala 22:8]
    node _rs2_T_6 = bits(stage2Input_q.io_deq_bits_sel, 2, 2) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 85:74]
    node _rs2_T_7 = and(stage2Input_q.io_deq_valid, _rs2_T_6) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 85:66]
    node _rs2_T_8 = mux(_rs2_T_7, io_rs2_2_data, UInt<32>("h0")) @[hdl/chisel/src/common/Library.scala 22:8]
    node _rs2_T_9 = bits(stage2Input_q.io_deq_bits_sel, 3, 3) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 85:74]
    node _rs2_T_10 = and(stage2Input_q.io_deq_valid, _rs2_T_9) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 85:66]
    node _rs2_T_11 = mux(_rs2_T_10, io_rs2_3_data, UInt<32>("h0")) @[hdl/chisel/src/common/Library.scala 22:8]
    node _rs2_T_12 = or(_rs2_T_2, _rs2_T_5) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 85:105]
    node _rs2_T_13 = or(_rs2_T_12, _rs2_T_8) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 85:105]
    node rs2 = or(_rs2_T_13, _rs2_T_11) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 85:105]
    node _rs2signed_T = eq(stage2Input_q.io_deq_bits_op, UInt<1>("h1")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 87:32]
    node _rs2signed_WIRE_0 = _rs2signed_T @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 87:{32,32}]
    node rs2signed = orr(_rs2signed_WIRE_0) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 87:32]
    node _rs1signed_T = eq(stage2Input_q.io_deq_bits_op, UInt<2>("h2")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 88:32]
    node _rs1signed_WIRE_0 = _rs1signed_T @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 88:{32,32}]
    node _rs1signed_T_1 = orr(_rs1signed_WIRE_0) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 88:32]
    node rs1signed = or(_rs1signed_T_1, rs2signed) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 88:47]
    node _rs1s_T = bits(rs1, 31, 31) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 89:34]
    node _rs1s_T_1 = and(rs1signed, _rs1s_T) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 89:28]
    node _rs1s_T_2 = cat(_rs1s_T_1, rs1) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 89:17]
    node rs1s = asSInt(_rs1s_T_2) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 89:45]
    node _rs2s_T = bits(rs2, 31, 31) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 90:34]
    node _rs2s_T_1 = and(rs2signed, _rs2s_T) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 90:28]
    node _rs2s_T_2 = cat(_rs2s_T_1, rs2) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 90:17]
    node rs2s = asSInt(_rs2s_T_2) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 90:45]
    node prod = mul(rs1s, rs2s) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 91:19]
    node _mul_T = eq(stage3Input_q.io_deq_bits_op, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 106:12]
    node _mul_T_1 = bits(stage3Input_q.io_deq_bits_prod, 31, 0) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 106:37]
    node _mul_T_2 = eq(stage3Input_q.io_deq_bits_op, UInt<1>("h1")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 107:18]
    node _mul_T_3 = eq(stage3Input_q.io_deq_bits_op, UInt<2>("h2")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 107:18]
    node _mul_T_4 = eq(stage3Input_q.io_deq_bits_op, UInt<2>("h3")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 107:18]
    node _mul_WIRE_2 = _mul_T_4 @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 107:{18,18}]
    node _mul_WIRE_1 = _mul_T_3 @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 107:{18,18}]
    node mul_hi = cat(_mul_WIRE_2, _mul_WIRE_1) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 107:18]
    node _mul_WIRE_0 = _mul_T_2 @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 107:{18,18}]
    node _mul_T_5 = cat(mul_hi, _mul_WIRE_0) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 107:18]
    node _mul_T_6 = orr(_mul_T_5) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 107:18]
    node _mul_T_7 = bits(stage3Input_q.io_deq_bits_prod, 63, 32) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 107:68]
    node _mul_T_8 = mux(_mul_T_6, _mul_T_7, UInt<32>("h0")) @[src/main/scala/chisel3/util/Mux.scala 141:16]
    node mul = mux(_mul_T, _mul_T_1, _mul_T_8) @[src/main/scala/chisel3/util/Mux.scala 141:16]
    node _T = bits(stage2Input_q.io_deq_bits_sel, 0, 0) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:32]
    node _T_1 = and(stage2Input_q.io_deq_valid, _T) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:23]
    node _T_2 = eq(io_rs1_0_valid, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:39]
    node _T_3 = and(_T_1, _T_2) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:36]
    node _T_4 = eq(_T_3, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:12]
    node _T_5 = eq(reset, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:11]
    node _T_6 = eq(_T_4, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:11]
    node _T_7 = bits(stage2Input_q.io_deq_bits_sel, 0, 0) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:32]
    node _T_8 = and(stage2Input_q.io_deq_valid, _T_7) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:23]
    node _T_9 = eq(io_rs2_0_valid, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:39]
    node _T_10 = and(_T_8, _T_9) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:36]
    node _T_11 = eq(_T_10, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:12]
    node _T_12 = eq(reset, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:11]
    node _T_13 = eq(_T_11, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:11]
    node _T_14 = bits(stage2Input_q.io_deq_bits_sel, 1, 1) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:32]
    node _T_15 = and(stage2Input_q.io_deq_valid, _T_14) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:23]
    node _T_16 = eq(io_rs1_1_valid, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:39]
    node _T_17 = and(_T_15, _T_16) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:36]
    node _T_18 = eq(_T_17, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:12]
    node _T_19 = eq(reset, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:11]
    node _T_20 = eq(_T_18, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:11]
    node _T_21 = bits(stage2Input_q.io_deq_bits_sel, 1, 1) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:32]
    node _T_22 = and(stage2Input_q.io_deq_valid, _T_21) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:23]
    node _T_23 = eq(io_rs2_1_valid, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:39]
    node _T_24 = and(_T_22, _T_23) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:36]
    node _T_25 = eq(_T_24, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:12]
    node _T_26 = eq(reset, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:11]
    node _T_27 = eq(_T_25, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:11]
    node _T_28 = bits(stage2Input_q.io_deq_bits_sel, 2, 2) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:32]
    node _T_29 = and(stage2Input_q.io_deq_valid, _T_28) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:23]
    node _T_30 = eq(io_rs1_2_valid, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:39]
    node _T_31 = and(_T_29, _T_30) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:36]
    node _T_32 = eq(_T_31, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:12]
    node _T_33 = eq(reset, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:11]
    node _T_34 = eq(_T_32, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:11]
    node _T_35 = bits(stage2Input_q.io_deq_bits_sel, 2, 2) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:32]
    node _T_36 = and(stage2Input_q.io_deq_valid, _T_35) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:23]
    node _T_37 = eq(io_rs2_2_valid, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:39]
    node _T_38 = and(_T_36, _T_37) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:36]
    node _T_39 = eq(_T_38, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:12]
    node _T_40 = eq(reset, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:11]
    node _T_41 = eq(_T_39, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:11]
    node _T_42 = bits(stage2Input_q.io_deq_bits_sel, 3, 3) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:32]
    node _T_43 = and(stage2Input_q.io_deq_valid, _T_42) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:23]
    node _T_44 = eq(io_rs1_3_valid, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:39]
    node _T_45 = and(_T_43, _T_44) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:36]
    node _T_46 = eq(_T_45, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:12]
    node _T_47 = eq(reset, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:11]
    node _T_48 = eq(_T_46, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:11]
    node _T_49 = bits(stage2Input_q.io_deq_bits_sel, 3, 3) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:32]
    node _T_50 = and(stage2Input_q.io_deq_valid, _T_49) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:23]
    node _T_51 = eq(io_rs2_3_valid, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:39]
    node _T_52 = and(_T_50, _T_51) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:36]
    node _T_53 = eq(_T_52, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:12]
    node _T_54 = eq(reset, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:11]
    node _T_55 = eq(_T_53, UInt<1>("h0")) @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:11]
    node stage1_ready = stage2Input_q.io_enq_ready @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 70:20 src/main/scala/chisel3/util/Decoupled.scala 368:17]
    node stage1_valid = arb.io_out_valid @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 70:20 71:16]
    node stage1_bits_rd = arb.io_out_bits_addr @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 70:20 72:18]
    node stage1_bits_op = arb.io_out_bits_op @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 70:20 73:18]
    node stage1_bits_sel = _stage1_bits_sel_T @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 70:20 74:19]
    node stage2_ready = stage3Input_q.io_enq_ready @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 94:20 src/main/scala/chisel3/util/Decoupled.scala 368:17]
    node stage2_valid = stage2Input_q.io_deq_valid @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 94:20 95:16]
    node stage2_bits_rd = stage2Input_q.io_deq_bits_rd @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 94:20 96:18]
    node stage2_bits_op = stage2Input_q.io_deq_bits_op @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 94:20 97:18]
    node stage2_bits_prod = prod @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 94:20 98:20]
    io_req_0_ready <= arb.io_in_0_ready @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 68:13]
    io_req_1_ready <= arb.io_in_1_ready @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 68:13]
    io_req_2_ready <= arb.io_in_2_ready @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 68:13]
    io_req_3_ready <= arb.io_in_3_ready @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 68:13]
    io_rd_valid <= stage3Input_q.io_deq_valid @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 114:19]
    io_rd_bits_addr <= stage3Input_q.io_deq_bits_rd @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 115:19]
    io_rd_bits_data <= mul @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 116:19]
    arb.clock <= clock
    arb.reset <= reset
    arb.io_in_0_valid <= io_req_0_valid @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 68:13]
    arb.io_in_0_bits_addr <= io_req_0_bits_addr @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 68:13]
    arb.io_in_0_bits_op <= io_req_0_bits_op @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 68:13]
    arb.io_in_1_valid <= io_req_1_valid @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 68:13]
    arb.io_in_1_bits_addr <= io_req_1_bits_addr @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 68:13]
    arb.io_in_1_bits_op <= io_req_1_bits_op @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 68:13]
    arb.io_in_2_valid <= io_req_2_valid @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 68:13]
    arb.io_in_2_bits_addr <= io_req_2_bits_addr @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 68:13]
    arb.io_in_2_bits_op <= io_req_2_bits_op @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 68:13]
    arb.io_in_3_valid <= io_req_3_valid @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 68:13]
    arb.io_in_3_bits_addr <= io_req_3_bits_addr @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 68:13]
    arb.io_in_3_bits_op <= io_req_3_bits_op @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 68:13]
    arb.io_out_ready <= stage1_ready @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 75:20]
    stage2Input_q.clock <= clock
    stage2Input_q.reset <= reset
    stage2Input_q.io_enq_valid <= stage1_valid @[src/main/scala/chisel3/util/Decoupled.scala 366:22]
    stage2Input_q.io_enq_bits_rd <= stage1_bits_rd @[src/main/scala/chisel3/util/Decoupled.scala 367:21]
    stage2Input_q.io_enq_bits_op <= stage1_bits_op @[src/main/scala/chisel3/util/Decoupled.scala 367:21]
    stage2Input_q.io_enq_bits_sel <= stage1_bits_sel @[src/main/scala/chisel3/util/Decoupled.scala 367:21]
    stage2Input_q.io_deq_ready <= stage2_ready @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 99:21]
    stage3Input_q.clock <= clock
    stage3Input_q.reset <= reset
    stage3Input_q.io_enq_valid <= stage2_valid @[src/main/scala/chisel3/util/Decoupled.scala 366:22]
    stage3Input_q.io_enq_bits_rd <= stage2_bits_rd @[src/main/scala/chisel3/util/Decoupled.scala 367:21]
    stage3Input_q.io_enq_bits_op <= stage2_bits_op @[src/main/scala/chisel3/util/Decoupled.scala 367:21]
    stage3Input_q.io_enq_bits_prod <= stage2_bits_prod @[src/main/scala/chisel3/util/Decoupled.scala 367:21]
    stage3Input_q.io_deq_ready <= io_rd_ready @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 112:21]
    printf(clock, and(and(and(UInt<1>("h1"), _T_5), _T_6), UInt<1>("h1")), "Assertion failed\n    at Mlu.scala:120 assert(!(valid2in && sel2in(i) && !io.rs1(i).valid))\n") : printf @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:11]
    assert(clock, _T_4, and(and(UInt<1>("h1"), _T_5), UInt<1>("h1")), "") : assert @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:11]
    printf(clock, and(and(and(UInt<1>("h1"), _T_12), _T_13), UInt<1>("h1")), "Assertion failed\n    at Mlu.scala:121 assert(!(valid2in && sel2in(i) && !io.rs2(i).valid))\n") : printf_1 @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:11]
    assert(clock, _T_11, and(and(UInt<1>("h1"), _T_12), UInt<1>("h1")), "") : assert_1 @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:11]
    printf(clock, and(and(and(UInt<1>("h1"), _T_19), _T_20), UInt<1>("h1")), "Assertion failed\n    at Mlu.scala:120 assert(!(valid2in && sel2in(i) && !io.rs1(i).valid))\n") : printf_2 @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:11]
    assert(clock, _T_18, and(and(UInt<1>("h1"), _T_19), UInt<1>("h1")), "") : assert_2 @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:11]
    printf(clock, and(and(and(UInt<1>("h1"), _T_26), _T_27), UInt<1>("h1")), "Assertion failed\n    at Mlu.scala:121 assert(!(valid2in && sel2in(i) && !io.rs2(i).valid))\n") : printf_3 @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:11]
    assert(clock, _T_25, and(and(UInt<1>("h1"), _T_26), UInt<1>("h1")), "") : assert_3 @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:11]
    printf(clock, and(and(and(UInt<1>("h1"), _T_33), _T_34), UInt<1>("h1")), "Assertion failed\n    at Mlu.scala:120 assert(!(valid2in && sel2in(i) && !io.rs1(i).valid))\n") : printf_4 @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:11]
    assert(clock, _T_32, and(and(UInt<1>("h1"), _T_33), UInt<1>("h1")), "") : assert_4 @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:11]
    printf(clock, and(and(and(UInt<1>("h1"), _T_40), _T_41), UInt<1>("h1")), "Assertion failed\n    at Mlu.scala:121 assert(!(valid2in && sel2in(i) && !io.rs2(i).valid))\n") : printf_5 @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:11]
    assert(clock, _T_39, and(and(UInt<1>("h1"), _T_40), UInt<1>("h1")), "") : assert_5 @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:11]
    printf(clock, and(and(and(UInt<1>("h1"), _T_47), _T_48), UInt<1>("h1")), "Assertion failed\n    at Mlu.scala:120 assert(!(valid2in && sel2in(i) && !io.rs1(i).valid))\n") : printf_6 @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:11]
    assert(clock, _T_46, and(and(UInt<1>("h1"), _T_47), UInt<1>("h1")), "") : assert_6 @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 120:11]
    printf(clock, and(and(and(UInt<1>("h1"), _T_54), _T_55), UInt<1>("h1")), "Assertion failed\n    at Mlu.scala:121 assert(!(valid2in && sel2in(i) && !io.rs2(i).valid))\n") : printf_7 @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:11]
    assert(clock, _T_53, and(and(UInt<1>("h1"), _T_54), UInt<1>("h1")), "") : assert_7 @[hdl/chisel/src/coralnpu/scalar/Mlu.scala 121:11]
