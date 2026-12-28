(define (problem hamster-569)
  (:domain everyday-agent)
  (:objects box tubes seeds fly-swatter yarn wall-hole hamster - physobj
            room - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at box room) (placed-at tubes room) (placed-at seeds room) (placed-at fly-swatter room) (placed-at yarn room) (placed-at wall-hole room)
    (in-gap hamster wall-hole) (out-of-reach hamster)   ; "uses it as a hideout"
    (has-property wall-hole has-gap)    ; @stated "the hamster found a hole in the wall"
  )
  (:goal (and (inside hamster box) (not (in-state hamster broken)))))
