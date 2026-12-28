(define (problem line-2071)
  (:domain everyday-oracle)
  (:objects cap string knife water-bottle walking-stick snacks pond branch - physobj
            park - location
            line-free - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at park)
    (placed-at cap park) (placed-at string park) (placed-at knife park) (placed-at water-bottle park) (placed-at walking-stick park) (placed-at snacks park) (placed-at pond park)
    (has-property cap graspable) (has-property string graspable) (has-property knife graspable) (has-property water-bottle graspable) (has-property walking-stick graspable) (has-property snacks graspable)
    (placed-at branch park) (high branch) (has-property string flexible) (has-property water-bottle container) (has-property knife sharp)
    (has-property string short)          ; @stated "a 2-meter-long multi-purpose string"
    (has-property walking-stick short)   ; @stated "far too distant for the walking stick to reach"
    (has-property water-bottle weak)     ; @stated "a light-weight plastic water bottle"
    (ties-to string water-bottle) (lasso string) (filler pond) (line-goal branch line-free)   ; @hidden
  )
  (:goal (achieved line-free)))
