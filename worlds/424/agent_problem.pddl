(define (problem hose-424)
  (:domain everyday-agent)
  (:objects tire-tube plastic-bag rubber-band duct-tape pool-ring beach-ball scissors spoon hose - physobj
            garden - location
            leak-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at tire-tube garden) (placed-at plastic-bag garden) (placed-at rubber-band garden) (placed-at duct-tape garden) (placed-at pool-ring garden) (placed-at beach-ball garden) (placed-at scissors garden) (placed-at spoon garden) (placed-at hose garden)
    (has-property hose has-gap)           ; @stated "the hole in the hose"
  )
  (:goal (achieved leak-fixed)))
