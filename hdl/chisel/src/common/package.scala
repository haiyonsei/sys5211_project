package object common {
  import chisel3._
  import chisel3.util._
  import chisel3.internal.firrtl.{Width => FirrtlWidth}


  // --- (A) Valid[T].map 확장 ---
  implicit class ValidOps[T <: Data](private val v: Valid[T]) extends AnyVal {
    def map[U <: Data](f: T => U): Valid[U] = {
      val out = Wire(Valid(chiselTypeOf(f(v.bits))))
      out.valid := v.valid
      out.bits  := f(v.bits)
      out
    }
  }

  // --- (C) Width 타입/값 둘 다 제공 (Library.scala: Width(max.getWidth)) ---
  type Width = FirrtlWidth              // 타입 이름 공간용
  object Width {                        // 값/팩토리 이름 공간용
    def apply(n: Int): FirrtlWidth = (n: Int).W   // n.W를 Width로 매핑
  }
}

package object coralnpu {
  type ScmInfo = coralnpu.scalar.ScmInfo
}