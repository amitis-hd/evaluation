(define (problem sign-2073)
  (:domain everyday-agent)
  (:objects glasses stick blanket hat map duct-tape tree - physobj
            park - location
            sign-up - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at park)
    (placed-at glasses park) (placed-at stick park) (placed-at blanket park) (placed-at hat park) (placed-at map park) (placed-at duct-tape park) (placed-at tree park)
    (has-property stick weak)            ; @stated "The stick is flimsy and not long enough to be affixed onto the tree"
  )
  (:goal (achieved sign-up)))
