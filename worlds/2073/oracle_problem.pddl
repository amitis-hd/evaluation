(define (problem sign-2073)
  (:domain everyday-oracle)
  (:objects glasses stick blanket hat map duct-tape tree - physobj
            park - location
            sign-up - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at park)
    (placed-at glasses park) (placed-at stick park) (placed-at blanket park) (placed-at hat park) (placed-at map park) (placed-at duct-tape park) (placed-at tree park)
    (has-property glasses graspable) (has-property stick graspable) (has-property blanket graspable) (has-property hat graspable) (has-property map graspable) (has-property duct-tape graspable)
    (has-property duct-tape sticky) (has-property duct-tape long) (has-property map large) (has-property map thin)
    (has-property stick weak)            ; @stated "The stick is flimsy and not long enough to be affixed onto the tree"
    (sign-board map) (binds duct-tape) (post tree sign-up)   ; @hidden
  )
  (:goal (achieved sign-up)))
