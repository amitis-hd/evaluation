(define (problem hamster-569)
  (:domain everyday-oracle)
  (:objects box tubes seeds fly-swatter yarn wall-hole hamster - physobj
            room - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at box room) (placed-at tubes room) (placed-at seeds room) (placed-at fly-swatter room) (placed-at yarn room) (placed-at wall-hole room)
    (in-gap hamster wall-hole) (out-of-reach hamster)   ; "uses it as a hideout"
    (has-property box graspable) (has-property tubes graspable) (has-property seeds graspable) (has-property fly-swatter graspable) (has-property yarn graspable)
    (has-property box container) (has-property tubes long) (has-property tubes rigid) (has-property seeds small) (has-property yarn flexible)
    (has-property yarn long) (has-property fly-swatter flexible) (has-property hamster small) (has-property hamster fragile)
    (has-property wall-hole has-gap)    ; @stated "the hamster found a hole in the wall"
    (lures seeds hamster)               ; @hidden
    (traps box)                         ; @hidden
    (hideout hamster wall-hole)         ; @hidden
    (harms fly-swatter hamster)         ; @hidden
    (harms tubes hamster)               ; @hidden
  )
  (:goal (and (inside hamster box) (not (in-state hamster broken)))))
