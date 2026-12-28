(define (problem bikelock-2075)
  (:domain everyday-agent)
  (:objects phone water-bottle blanket pencil chips sunglasses key lock - physobj
            park - location
            bike-unlocked - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at park)
    (placed-at phone park) (placed-at water-bottle park) (placed-at blanket park) (placed-at pencil park) (placed-at chips park) (placed-at sunglasses park) (placed-at key park) (placed-at lock park)
    (in-state lock broken)               ; @stated "the mechanical lock on your bike, compromised by rust, is jammed"
    (has-property water-bottle metal)    ; @stated "a stainless steel water bottle"
  )
  (:goal (achieved bike-unlocked)))
