(define (problem wine-625)
  (:domain everyday-agent)
  (:objects paperclips hammer screw plastic-bag pen frying-pan hair-straightener bottle cork - physobj
            kitchen - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at paperclips kitchen) (placed-at hammer kitchen) (placed-at screw kitchen) (placed-at plastic-bag kitchen) (placed-at pen kitchen) (placed-at frying-pan kitchen) (placed-at hair-straightener kitchen) (placed-at bottle kitchen) (placed-at cork bottle) (part-of cork bottle)
    (has-property paperclips short)      ; @stated "a too short pair of paperclips"
    (has-property screw short)           ; @stated "a screw that is too short to reach the cork"
    (in-state hammer broken)             ; @stated "a hammer with a broken head"
  )
  (:goal (in-state bottle opened)))
