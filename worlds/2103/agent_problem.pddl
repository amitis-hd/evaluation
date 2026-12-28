(define (problem scare-2103)
  (:domain everyday-agent)
  (:objects mirror stick cds tin-cans bell bird-feeder yarn seed-bed - physobj
            garden - location
            seeds-guarded - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at mirror garden) (placed-at stick garden) (placed-at cds garden) (placed-at tin-cans garden) (placed-at bell garden) (placed-at bird-feeder garden) (placed-at yarn garden) (placed-at seed-bed garden)
    (has-property mirror small)          ; @stated "a small metal handheld mirror"
    (in-state tin-cans broken)           ; @stated "rusted tin cans"
  )
  (:goal (achieved seeds-guarded)))
