(* Validate the migrated .nb files without evaluating their input cells. *)
repoRoot=DirectoryName[DirectoryName[$InputFileName]];
examples={
 "Examples/BasicExample/BasicSetup.nb",
 "Examples/LinearMeasurement/LinearMeasurement_Yaryna.nb",
 "Examples/WaveguideWritting/WritingSetupJennifer-Working.nb"
};
(* Resolve independently of the current working directory. *)
paths=FileNameJoin[Prepend[StringSplit[#, "/"], repoRoot]]&/@examples;

VerificationTest[
  And@@(FileExistsQ/@paths),
  True,
  TestID->"all-three-notebooks-exist"
]
VerificationTest[
  And@@(StringContainsQ[Import[#,"Text"],
    "../../CurrentVersion/OpticalComponentsV2.wl"]&/@paths),
  True,
  TestID->"all-notebooks-load-v2-library"
]
VerificationTest[
  And@@(!StringContainsQ[Import[#,"Text"],
    "OpticalElementDictionary-March2026.m"]&/@paths),
  True,
  TestID->"no-example-loads-legacy-package"
]
VerificationTest[
  And@@(MatchQ[
     Quiet[Check[ToExpression[Import[#,"Text"],InputForm,HoldComplete],$Failed]],
     HoldComplete[_Notebook]]&/@paths),
  True,
  TestID->"notebooks-parse-as-held-notebook-expressions"
]
VerificationTest[
  And@@(StringContainsQ[Import[#,"Text"],
    "OpticsSetupsV2" <> "`"]&/@paths),
  True,
  TestID->"qualified-component-calls-present"
]
