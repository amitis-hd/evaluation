(define (problem cat-359)
  (:domain everyday-agent)
  (:objects laser-pointer pillow stool blanket stick backpack bookcase cat - physobj
            room - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at laser-pointer room) (placed-at pillow room) (placed-at stool room) (placed-at blanket room)
    (placed-at stick room) (placed-at backpack room) (placed-at bookcase room) (placed-at cat bookcase)
    (high cat)                            ; "the top shelf of a high bookcase"
    (has-property bookcase tall)          ; @stated "a high bookcase"
    (has-property blanket soft)           ; @stated "a soft blanket"
    (has-property stick long)             ; @stated "a long stick"
  )
  (:goal (and (holding cat) (on-ground) (not (fallen)) (not (in-state cat broken)))))
