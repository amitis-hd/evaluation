(define (problem prune-1578)
  (:domain everyday-oracle)
  (:objects hair-tie twine wax-paper cup knife stick shrub-top - physobj
            garden - location
            shrub-pruned - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at hair-tie garden) (placed-at twine garden) (placed-at wax-paper garden) (placed-at cup garden) (placed-at knife garden) (placed-at stick garden)
    (has-property hair-tie graspable) (has-property twine graspable) (has-property wax-paper graspable) (has-property cup graspable) (has-property knife graspable) (has-property stick graspable)
    (placed-at shrub-top garden) (high shrub-top) (has-property knife sharp) (has-property twine flexible) (has-property hair-tie flexible) (has-property cup container)
    (in-state cup broken)                ; @stated "a plastic cup with a small chip at the rim"
    (has-property stick weak)            ; @stated "not sturdy enough to support the weight of the knife"
    (lasso twine)                        ; @hidden
    (trim-goal shrub-top shrub-pruned)   ; @hidden
  )
  (:goal (achieved shrub-pruned)))
