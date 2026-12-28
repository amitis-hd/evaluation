(define (problem lane-732)
  (:domain everyday-agent)
  (:objects pool-toys snorkel skimmer-net duct-tape diving-rings umbrella marker anchor - physobj
            pool - location
            marker-attached - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at pool)
    (placed-at pool-toys pool) (placed-at snorkel pool) (placed-at skimmer-net pool) (placed-at duct-tape pool) (placed-at diving-rings pool) (placed-at umbrella pool) (placed-at marker pool) (placed-at anchor pool)
  )
  (:goal (achieved marker-attached)))
