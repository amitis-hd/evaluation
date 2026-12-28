(define (problem glasses-1917)
  (:domain everyday-agent)
  (:objects tweezers peeler knives coin key pen screw - physobj
            table - location
            glasses-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at table)
    (placed-at tweezers table) (placed-at peeler table) (placed-at knives table) (placed-at coin table) (placed-at key table) (placed-at pen table) (placed-at screw table)
    (in-state screw broken)              ; @stated "the small screw on your eyeglasses loosens off"
    (has-property knives blunt)          ; @stated "The kitchen knife has a too thick and blunt blade"
    (in-state tweezers broken)           ; @stated "the tweezers are too rusted coupled with stickiness"
  )
  (:goal (achieved glasses-fixed)))
