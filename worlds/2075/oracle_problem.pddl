(define (problem bikelock-2075)
  (:domain everyday-oracle)
  (:objects phone water-bottle blanket pencil chips sunglasses key lock - physobj
            park - location
            bike-unlocked - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at park)
    (placed-at phone park) (placed-at water-bottle park) (placed-at blanket park) (placed-at pencil park) (placed-at chips park) (placed-at sunglasses park) (placed-at key park) (placed-at lock park)
    (has-property phone graspable) (has-property water-bottle graspable) (has-property blanket graspable) (has-property pencil graspable) (has-property chips graspable) (has-property sunglasses graspable) (has-property key graspable)
    (has-property lock has-gap) (has-property key metal) (has-property water-bottle container) (has-property phone electric)
    (in-state lock broken)               ; @stated "the mechanical lock on your bike, compromised by rust, is jammed"
    (has-property water-bottle metal)    ; @stated "a stainless steel water bottle"
    (lubricant pencil) (lock-goal lock bike-unlocked) (fits-key key lock)   ; @hidden
  )
  (:goal (achieved bike-unlocked)))
