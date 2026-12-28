(define (problem lane-732)
  (:domain everyday-oracle)
  (:objects pool-toys snorkel skimmer-net duct-tape diving-rings umbrella marker anchor - physobj
            pool - location
            marker-attached - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at pool)
    (placed-at pool-toys pool) (placed-at snorkel pool) (placed-at skimmer-net pool) (placed-at duct-tape pool) (placed-at diving-rings pool) (placed-at umbrella pool) (placed-at marker pool) (placed-at anchor pool)
    (has-property pool-toys graspable) (has-property snorkel graspable) (has-property skimmer-net graspable) (has-property duct-tape graspable) (has-property diving-rings graspable) (has-property umbrella graspable) (has-property marker graspable)
    (has-property marker long) (has-property marker flexible) (has-property diving-rings heavy) (has-property skimmer-net long)
    (has-property snorkel rigid) (has-property umbrella large) (has-property anchor hook-shaped)
    (has-property diving-rings small)    ; "weighted diving rings"
    (loops diving-rings)                 ; @hidden
    (lane marker anchor marker-attached) ; @hidden
  )
  (:goal (achieved marker-attached)))
