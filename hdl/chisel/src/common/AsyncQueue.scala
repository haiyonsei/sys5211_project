package freechips.rocketchip.util

import chisel3._
import chisel3.util._

// Minimal shim for AsyncQueue used by bus/*. NOT CDC-safe. For unit builds only.
final case class AsyncQueueParams(depth: Int = 2, safe: Boolean = true)
object AsyncQueueParams {
  def singleton(safe: Boolean = true): AsyncQueueParams = AsyncQueueParams(1, safe)
}

// Upstream expects extra IOs: enq_clock/enq_reset/deq_clock/deq_reset.
final class AsyncQueue[T <: Data](gen: T, p: AsyncQueueParams) extends Module {
  val io = IO(new Bundle {
    val enq       = Flipped(Decoupled(gen))
    val deq       = Decoupled(gen)
    val enq_clock = Input(Clock())
    val enq_reset = Input(Bool())
    val deq_clock = Input(Clock())
    val deq_reset = Input(Bool())
  })
  // Single-clock stand-in: ignore extra clocks/resets; just use a small Queue.
  private val q = Module(new Queue(gen, math.max(1, p.depth)))
  q.io.enq <> io.enq
  io.deq   <> q.io.deq
}
