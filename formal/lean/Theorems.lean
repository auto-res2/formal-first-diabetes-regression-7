import Spec
import Values
open Spec Values
open Lean Elab Term in
elab "proved% " theoremName:ident : term => do
  let name ← realizeGlobalConstNoOverloadWithInfo theoremName
  if (← collectAxioms name).contains ``sorryAx then throwError "{name} は証明されていない"
  return mkConst name
/-! 各命題の判定。parse_claims.py が生成する。手で編集しない。 -/
axiom R01_axiom : R01 artifact
axiom R02_axiom : R02 artifact verifiedCommit
axiom R04_axiom : R04 C03.value
axiom R06_axiom : R06 artifact
axiom R07_axiom : R07 artifact downloaded downloadedFileColumnChecksums
axiom R11_axiom : R11 artifact
axiom R12_axiom : R12 artifact loadCall loadedFileChecksum loadedShape loadedColumnChecksums observedFeatureColumns observedTargetColumn
axiom R13_axiom : R13 C04.value
axiom R19_axiom : R19 artifact
axiom R20_axiom : R20 artifact splitCall splitInputColumnChecksums splitInputSampleCount observedTrainIndex observedTestIndex splitSeed splitTrainChecksums splitTestFeatureChecksum splitTestTargetChecksum
axiom R21_axiom : R21 C05.value
axiom R28_axiom : R28
axiom R30_axiom : R30 C05.value
axiom R31_axiom : R31 artifact
axiom R32_axiom : R32 artifact fitCall fitModel fitInputChecksums fitInputIndex fittedModelChecksum
axiom R33_axiom : R33 C06.value
axiom R38_axiom : R38 artifact
axiom R39_axiom : R39 artifact predictCall predictModelChecksum predictInputChecksum predictInputColumnChecksums predictOutputChecksum
axiom R40_axiom : R40 C07.value
axiom R45_axiom : R45 artifact
axiom R46_axiom : R46 artifact metricCall metricPredictionChecksum metricTargetChecksum metricTargetSampleCount metricPredictionSampleCount verifiedTestMse outputTestMse
axiom R47_axiom : R47 C08.value
axiom R53_axiom : R53 artifact
axiom R54_axiom : R54 artifact
axiom R55_axiom : R55 artifact
axiom R56_axiom : R56 artifact
axiom R57_axiom : R57 artifact observedEnvironment configuredParallelism sampledUsage finalMaxMemoryMebibytes
axiom R63_axiom : R63 artifact
axiom R64_axiom : R64 artifact
axiom R65_axiom : R65 artifact observedLanguage observedDependencies observedSetupCommand observedCommand observedEnvironmentVariables
theorem R03_holds : R03 L01.value verifiedCommit := by decide +kernel
theorem R05_holds : R05 C03.value := by native_decide
theorem R08_holds : R08 C03.value downloaded := by decide +kernel
theorem R09_holds : R09 C03.value downloaded := by decide +kernel
theorem R10_holds : R10 C03.value downloaded := by decide +kernel
theorem R14_holds : R14 C04.value loadCall := by decide +kernel
theorem R15_holds : R15 downloaded loadedFileChecksum := by decide +kernel
theorem R16_holds : R16 downloaded loadedShape := by decide +kernel
theorem R17_holds : R17 downloadedFileColumnChecksums loadedColumnChecksums := by decide +kernel
theorem R18_holds : R18 C04.value observedFeatureColumns observedTargetColumn := by decide +kernel
theorem R22_holds : R22 C05.value splitCall := by decide +kernel
theorem R23_holds : R23 loadedColumnChecksums splitInputColumnChecksums := by decide +kernel
theorem R24_holds : R24 splitInputSampleCount observedTrainIndex observedTestIndex := by decide +kernel
theorem R25_holds : R25 observedTrainIndex observedTestIndex := by decide +kernel
theorem R26_holds : R26 splitInputSampleCount observedTrainIndex observedTestIndex := by decide +kernel
theorem R27_holds : R27 C05.value splitInputSampleCount observedTestIndex := by decide +kernel
theorem R29_holds : R29 C05.value splitSeed := by decide +kernel
theorem R34_holds : R34 C06.value fitCall := by decide +kernel
theorem R35_holds : R35 C06.model fitModel := by decide +kernel
theorem R36_holds : R36 splitTrainChecksums fitInputChecksums := by decide +kernel
theorem R37_holds : R37 fitInputIndex observedTestIndex := by decide +kernel
theorem R41_holds : R41 C07.value predictCall := by decide +kernel
theorem R42_holds : R42 fittedModelChecksum predictModelChecksum := by decide +kernel
theorem R43_holds : R43 splitTestFeatureChecksum predictInputChecksum := by decide +kernel
theorem R44_holds : R44 splitTestTargetChecksum predictInputColumnChecksums := by decide +kernel
theorem R48_holds : R48 C08.value metricCall := by decide +kernel
theorem R49_holds : R49 predictOutputChecksum metricPredictionChecksum := by decide +kernel
theorem R50_holds : R50 splitTestTargetChecksum metricTargetChecksum := by decide +kernel
theorem R51_holds : R51 metricTargetSampleCount metricPredictionSampleCount := by decide +kernel
theorem R52_holds : R52 verifiedTestMse outputTestMse := by decide +kernel
theorem R58_fails : ¬ (R58 C09.value observedEnvironment) := by decide +kernel
theorem R59_holds : R59 C09.value configuredParallelism := by decide +kernel
theorem R60_holds : R60 sampledUsage configuredParallelism := by decide +kernel
theorem R61_holds : R61 sampledUsage finalMaxMemoryMebibytes := by decide +kernel
theorem R62_holds : R62 C09.value finalMaxMemoryMebibytes := by decide +kernel
theorem R66_holds : R66 C10.value observedLanguage observedDependencies := by decide +kernel
theorem R67_holds : R67 C10.value observedSetupCommand observedCommand observedEnvironmentVariables := by decide +kernel
theorem L01_holds : L01 artifact verifiedCommit := ⟨R01_axiom, R02_axiom, R03_holds⟩
theorem C03_holds : C03 artifact verifiedCommit downloaded downloadedFileColumnChecksums := ⟨L01_holds, R04_axiom, R05_holds, R06_axiom, R07_axiom, R08_holds, R09_holds, R10_holds⟩
theorem C04_holds : C04 artifact verifiedCommit loadCall loadedFileChecksum loadedShape loadedColumnChecksums observedFeatureColumns observedTargetColumn downloadedFileColumnChecksums downloaded := ⟨L01_holds, R11_axiom, R12_axiom, R13_axiom, R14_holds, R15_holds, R16_holds, R17_holds, R18_holds⟩
theorem C05_holds : C05 artifact verifiedCommit splitCall splitInputColumnChecksums splitInputSampleCount observedTrainIndex observedTestIndex splitSeed splitTrainChecksums splitTestFeatureChecksum splitTestTargetChecksum loadedColumnChecksums := ⟨L01_holds, R19_axiom, R20_axiom, R21_axiom, R22_holds, R23_holds, R24_holds, R25_holds, R26_holds, R27_holds, R28_axiom, R29_holds, R30_axiom⟩
theorem C06_holds : C06 artifact verifiedCommit fitCall fitModel fitInputChecksums fitInputIndex fittedModelChecksum observedTestIndex splitTrainChecksums := ⟨L01_holds, R31_axiom, R32_axiom, R33_axiom, R34_holds, R35_holds, R36_holds, R37_holds⟩
theorem C07_holds : C07 artifact verifiedCommit predictCall predictModelChecksum predictInputChecksum predictInputColumnChecksums predictOutputChecksum splitTestTargetChecksum fittedModelChecksum splitTestFeatureChecksum := ⟨L01_holds, R38_axiom, R39_axiom, R40_axiom, R41_holds, R42_holds, R43_holds, R44_holds⟩
theorem C08_holds : C08 artifact verifiedCommit metricCall metricPredictionChecksum metricTargetChecksum metricTargetSampleCount metricPredictionSampleCount verifiedTestMse outputTestMse predictOutputChecksum splitTestTargetChecksum := ⟨L01_holds, R45_axiom, R46_axiom, R47_axiom, R48_holds, R49_holds, R50_holds, R51_holds, R52_holds⟩
theorem C09_fails : ¬ (C09 artifact verifiedCommit observedEnvironment configuredParallelism sampledUsage finalMaxMemoryMebibytes) := fun h => by first | exact (proved% L01_fails) h.1 | exact (proved% R53_fails) h.2.1 | exact (proved% R54_fails) h.2.2.1 | exact (proved% R55_fails) h.2.2.2.1 | exact (proved% R56_fails) h.2.2.2.2.1 | exact (proved% R57_fails) h.2.2.2.2.2.1 | exact (proved% R58_fails) h.2.2.2.2.2.2.1 | exact (proved% R59_fails) h.2.2.2.2.2.2.2.1 | exact (proved% R60_fails) h.2.2.2.2.2.2.2.2.1 | exact (proved% R61_fails) h.2.2.2.2.2.2.2.2.2.1 | exact (proved% R62_fails) h.2.2.2.2.2.2.2.2.2.2
theorem C10_holds : C10 artifact verifiedCommit observedLanguage observedDependencies observedSetupCommand observedCommand observedEnvironmentVariables := ⟨L01_holds, R63_axiom, R64_axiom, R65_axiom, R66_holds, R67_holds⟩
theorem C01_fails : ¬ (C01 artifact verifiedCommit downloaded downloadedFileColumnChecksums loadCall loadedFileChecksum loadedShape loadedColumnChecksums observedFeatureColumns observedTargetColumn splitCall splitInputColumnChecksums splitInputSampleCount observedTrainIndex observedTestIndex splitSeed splitTrainChecksums splitTestFeatureChecksum splitTestTargetChecksum fitCall fitModel fitInputChecksums fitInputIndex fittedModelChecksum predictCall predictModelChecksum predictInputChecksum predictInputColumnChecksums predictOutputChecksum metricCall metricPredictionChecksum metricTargetChecksum metricTargetSampleCount metricPredictionSampleCount verifiedTestMse outputTestMse observedEnvironment configuredParallelism sampledUsage finalMaxMemoryMebibytes observedLanguage observedDependencies observedSetupCommand observedCommand observedEnvironmentVariables) := fun h => by first | exact (proved% C03_fails) h.1 | exact (proved% C04_fails) h.2.1 | exact (proved% C05_fails) h.2.2.1 | exact (proved% C06_fails) h.2.2.2.1 | exact (proved% C07_fails) h.2.2.2.2.1 | exact (proved% C08_fails) h.2.2.2.2.2.1 | exact (proved% C09_fails) h.2.2.2.2.2.2.1 | exact (proved% C10_fails) h.2.2.2.2.2.2.2.1 | exact absurd h.2.2.2.2.2.2.2.2 (by decide +kernel)
theorem main_claim : ¬ (C01 artifact verifiedCommit downloaded downloadedFileColumnChecksums loadCall loadedFileChecksum loadedShape loadedColumnChecksums observedFeatureColumns observedTargetColumn splitCall splitInputColumnChecksums splitInputSampleCount observedTrainIndex observedTestIndex splitSeed splitTrainChecksums splitTestFeatureChecksum splitTestTargetChecksum fitCall fitModel fitInputChecksums fitInputIndex fittedModelChecksum predictCall predictModelChecksum predictInputChecksum predictInputColumnChecksums predictOutputChecksum metricCall metricPredictionChecksum metricTargetChecksum metricTargetSampleCount metricPredictionSampleCount verifiedTestMse outputTestMse observedEnvironment configuredParallelism sampledUsage finalMaxMemoryMebibytes observedLanguage observedDependencies observedSetupCommand observedCommand observedEnvironmentVariables) := C01_fails
