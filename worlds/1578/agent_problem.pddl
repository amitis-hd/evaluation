(define (problem prune-1578)
  (:domain everyday-agent)
  (:objects hair-tie twine wax-paper cup knife stick shrub-top - physobj
            garden - location
            shrub-pruned - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at hair-tie garden) (placed-at twine garden) (placed-at wax-paper garden) (placed-at cup garden) (placed-at knife garden) (placed-at stick garden)
    (placed-at shrub-top garden) (high shrub-top)
    (in-state cup broken)                ; @stated "a plastic cup with a small chip at the rim"
    (has-property stick weak)            ; @stated "not sturdy enough to support the weight of the knife"
  )
  (:goal (achieved shrub-pruned)))
