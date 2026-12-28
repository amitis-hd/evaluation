(define (problem glasses-1917)
  (:domain everyday-oracle)
  (:objects tweezers peeler knives coin key pen screw - physobj
            table - location
            glasses-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at table)
    (placed-at tweezers table) (placed-at peeler table) (placed-at knives table) (placed-at coin table) (placed-at key table) (placed-at pen table) (placed-at screw table)
    (has-property tweezers graspable) (has-property peeler graspable) (has-property knives graspable) (has-property coin graspable) (has-property key graspable) (has-property pen graspable)
    (has-property screw has-gap) (has-property screw small) (has-property peeler metal) (has-property coin metal) (has-property key metal)
    (in-state screw broken)              ; @stated "the small screw on your eyeglasses loosens off"
    (has-property knives blunt)          ; @stated "The kitchen knife has a too thick and blunt blade"
    (in-state tweezers broken)           ; @stated "the tweezers are too rusted coupled with stickiness"
    (fits-gap peeler screw)              ; @hidden
    (screw-goal screw glasses-fixed)     ; @hidden
  )
  (:goal (achieved glasses-fixed)))
