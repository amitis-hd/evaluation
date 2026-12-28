(define (problem pepper-937)
  (:domain everyday-oracle)
  (:objects plastic-cup wooden-spoon fork glass-jar grater paper-bag whisk plate peppercorns - physobj
            kitchen - location
            pepper-ground - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at plastic-cup kitchen) (placed-at wooden-spoon kitchen) (placed-at fork kitchen) (placed-at glass-jar kitchen) (placed-at grater kitchen) (placed-at paper-bag kitchen) (placed-at whisk kitchen) (placed-at plate kitchen) (placed-at peppercorns kitchen)
    (has-property plastic-cup graspable) (has-property wooden-spoon graspable) (has-property fork graspable) (has-property glass-jar graspable) (has-property grater graspable) (has-property paper-bag graspable) (has-property whisk graspable) (has-property plate graspable) (has-property peppercorns graspable)
    (has-property glass-jar rigid) (has-property glass-jar heavy) (has-property plate rigid) (has-property grater sharp) (has-property paper-bag flexible)
    (has-property plastic-cup container) (has-property fork metal) (has-property peppercorns small)
    (has-property peppercorns rigid)     ; @stated "The peppercorns are unusually hard"
    (has-property wooden-spoon weak)     ; @stated "the wooden spoon is rather flimsy"
    (crushes glass-jar peppercorns pepper-ground)   ; @hidden
  )
  (:goal (achieved pepper-ground)))
