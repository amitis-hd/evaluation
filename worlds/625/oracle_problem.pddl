(define (problem wine-625)
  (:domain everyday-oracle)
  (:objects paperclips hammer screw plastic-bag pen frying-pan hair-straightener bottle cork - physobj
            kitchen - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at paperclips kitchen) (placed-at hammer kitchen) (placed-at screw kitchen) (placed-at plastic-bag kitchen) (placed-at pen kitchen) (placed-at frying-pan kitchen) (placed-at hair-straightener kitchen) (placed-at bottle kitchen) (placed-at cork bottle) (part-of cork bottle)
    (has-property paperclips graspable) (has-property hammer graspable) (has-property screw graspable) (has-property plastic-bag graspable) (has-property pen graspable) (has-property frying-pan graspable) (has-property hair-straightener graspable) (has-property bottle graspable)
    (has-property pen rigid) (has-property pen thin) (has-property paperclips metal) (has-property screw metal) (has-property frying-pan heavy)
    (has-property hair-straightener electric) (has-property bottle fragile) (has-property bottle container)
    (has-property paperclips short)      ; @stated "a too short pair of paperclips"
    (has-property screw short)           ; @stated "a screw that is too short to reach the cork"
    (in-state hammer broken)             ; @stated "a hammer with a broken head"
    (pushes-in pen cork)                 ; @hidden
    (cork-of cork bottle)                ; @hidden
  )
  (:goal (in-state bottle opened)))
