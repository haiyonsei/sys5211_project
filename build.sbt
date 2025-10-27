ThisBuild / scalaVersion := "2.13.14"

val chiselV     = "5.3.0"
val chiselTestV = "5.0.2"

libraryDependencies ++= Seq(
  "org.chipsalliance" %% "chisel"     % chiselV,
  "edu.berkeley.cs"   %% "chiseltest" % chiselTestV % Test
)

addCompilerPlugin(("org.chipsalliance" % "chisel-plugin" % chiselV).cross(CrossVersion.full))

scalacOptions ++= Seq("-deprecation", "-feature", "-language:reflectiveCalls")

// ---- 경로 유틸
def dirExists(root: File, rel: String): Boolean = (root / rel).exists
def dirs(root: File, rels: Seq[String]): Seq[File] = rels.map(root / _).filter(_.exists())

// ===== Compile: 이번 테스트에 필요한 디렉토리만 선택 =====
// 필요시 아래 목록에 추가/삭제하세요.
Compile / unmanagedSourceDirectories ++= {
  val root = baseDirectory.value
  dirs(root, Seq(
    "hdl/chisel/src/common",
    "hdl/chisel/src/coralnpu",           // coralnpu/* (scalar, vector 등 모두 포함)
    "hdl/chisel/src/chai",               // ← 상위 SoC 코드. 필요 없으면 이 줄 주석
    "hdl/chisel/src/matcha",             // ← 상위 SoC 코드. 필요 없으면 이 줄 주석
    "hdl/chisel/src/soc",                // ← 상위 SoC 코드. 필요 없으면 이 줄 주석
    "hdl/chisel/src/bus",                // rocket-chip util(AsyncQueue) 필요 → 보통 제외
    "hdl/chisel/src/peripherals",        // 외부 의존/시험코드 섞임 → 보통 제외
    "utils"
  ))
}

// ===== Test: 테스트 소스 경로 등록 =====
Test / unmanagedSourceDirectories ++= {
  val root = baseDirectory.value
  dirs(root, Seq(
    "hdl/chisel/src/test"                // AluSpec.scala, BruSpec.scala, ...
  ))
}

Test / fork := true
