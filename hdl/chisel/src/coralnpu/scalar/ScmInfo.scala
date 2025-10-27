package coralnpu.scalar
final class ScmInfo {
  // Csr.scala에서 160비트로 캐스팅하므로 BigInt 사용
  val revision: BigInt = BigInt(0)   // 필요하면 실제 리비전(hex)로 교체
}
