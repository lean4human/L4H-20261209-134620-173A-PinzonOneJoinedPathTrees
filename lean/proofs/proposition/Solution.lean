-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Graph.LinearForests.OneJoinedPathTrees

open SimpleGraph OneJoinedPathTrees

theorem wishpool_solution : wishpool_target_prop := by
  intro V _ G hG m hm requireJoin
  have classification := OneJoinedPathTrees.oneJoined_iff_spineCut hG hm requireJoin
  constructor
  · rintro ⟨k, block, length, path, label, pathAdj, cross, hJoin, hMin⟩
    let chain : OneJoinedPathTrees.LabeledChain G k :=
      { block := block
        length := length
        path := fun i =>
          { toEquiv := path i
            map_rel_iff' := by
              intro a b
              exact (pathAdj i a b).trans pathGraph_adj.symm }
        label := label
        cross := cross }
    exact classification.mp ⟨k, chain, hJoin, hMin⟩
  · intro hCut
    obtain ⟨k, chain, hJoin, hMin⟩ := classification.mpr hCut
    refine ⟨k, chain.block, chain.length, fun i => (chain.path i).toEquiv,
      chain.label, ?_, chain.cross, hJoin, hMin⟩
    intro i a b
    exact (chain.path i).map_rel_iff.trans pathGraph_adj
