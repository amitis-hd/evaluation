(define (problem hose-424)
  (:domain everyday-oracle)
  (:objects tire-tube plastic-bag rubber-band duct-tape pool-ring beach-ball scissors spoon hose - physobj
            garden - location
            leak-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at tire-tube garden) (placed-at plastic-bag garden) (placed-at rubber-band garden) (placed-at duct-tape garden) (placed-at pool-ring garden) (placed-at beach-ball garden) (placed-at scissors garden) (placed-at spoon garden) (placed-at hose garden)
    (has-property tire-tube graspable) (has-property plastic-bag graspable) (has-property rubber-band graspable) (has-property duct-tape graspable) (has-property pool-ring graspable) (has-property beach-ball graspable) (has-property scissors graspable) (has-property spoon graspable) (has-property hose graspable)
    (has-property scissors sharp) (has-property tire-tube flexible) (has-property tire-tube waterproof) (has-property rubber-band flexible)
    (has-property plastic-bag thin) (has-property plastic-bag waterproof) (has-property duct-tape sticky) (has-property hose long)
    (has-property hose flexible) (has-property pool-ring flexible) (has-property beach-ball flexible)
    (has-property hose has-gap)           ; @stated "the hole in the hose"
    (needs-cutting tire-tube)             ; @hidden
    (patch-for tire-tube hose)            ; @hidden
    (binds duct-tape)                     ; @hidden
    (leak-goal hose leak-fixed)           ; @hidden
  )
  (:goal (achieved leak-fixed)))
