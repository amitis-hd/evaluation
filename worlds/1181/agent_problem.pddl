(define (problem handle-1181)
  (:domain everyday-agent)
  (:objects clothespin gum razor yarn string toothbrush door handle spindle - physobj
            bathroom - location
            handle-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bathroom)
    (placed-at clothespin bathroom) (placed-at gum bathroom) (placed-at razor bathroom) (placed-at yarn bathroom) (placed-at string bathroom) (placed-at toothbrush bathroom) (placed-at door bathroom)
    (placed-at handle door) (part-of handle door)  (placed-at spindle door)
    (in-state handle broken)             ; @stated "The handle on your bathroom door is loose"
    (has-property razor blunt)           ; @stated "a blunt razor blade"
    (has-property toothbrush fragile)    ; @stated "a brittle old toothbrush which easily snaps"
  )
  (:goal (achieved handle-fixed)))
