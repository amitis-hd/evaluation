(define (problem scare-2103)
  (:domain everyday-oracle)
  (:objects mirror stick cds tin-cans bell bird-feeder yarn seed-bed - physobj
            garden - location
            seeds-guarded - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at mirror garden) (placed-at stick garden) (placed-at cds garden) (placed-at tin-cans garden) (placed-at bell garden) (placed-at bird-feeder garden) (placed-at yarn garden) (placed-at seed-bed garden)
    (has-property mirror graspable) (has-property stick graspable) (has-property cds graspable) (has-property tin-cans graspable) (has-property bell graspable) (has-property bird-feeder graspable) (has-property yarn graspable)
    (has-property seed-bed has-gap) (has-property seed-bed soft) (has-property stick long) (has-property stick rigid) (has-property yarn flexible) (has-property yarn long)
    (has-property cds metal) (has-property bell metal)
    (has-property mirror small)          ; @stated "a small metal handheld mirror"
    (in-state tin-cans broken)           ; @stated "rusted tin cans"
    (ties-to yarn cds) (hang-line yarn) (glitter cds) (pole stick) (guard-goal seed-bed seeds-guarded)   ; @hidden
  )
  (:goal (achieved seeds-guarded)))
