(define (problem crevice-1697)
  (:domain everyday-agent)
  (:objects knife map water-bottle torch food-packet magnet crevice plant - physobj
            trail - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at trail)
    (placed-at knife trail) (placed-at map trail) (placed-at water-bottle trail) (placed-at torch trail) (placed-at food-packet trail) (placed-at magnet trail) (placed-at crevice trail)
    (in-gap plant crevice) (out-of-reach plant)   ; "hidden deep in a small crevice"
    (has-property map rigid)             ; @stated "a map printed on thick paper"
    (has-property magnet weak)           ; @stated "a telescoping magnet with a weak magnetic end"
    (in-state water-bottle broken)       ; @stated "a half-squeezed plastic water bottle"
    (has-property food-packet sealed)    ; @stated "a food packet with a tight vacuum seal"
  )
  (:goal (holding plant)))
