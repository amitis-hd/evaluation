(define (problem cat-359)
  (:domain everyday-oracle)
  (:objects laser-pointer pillow stool blanket stick backpack bookcase cat - physobj
            room - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at laser-pointer room) (placed-at pillow room) (placed-at stool room) (placed-at blanket room)
    (placed-at stick room) (placed-at backpack room) (placed-at bookcase room) (placed-at cat bookcase)
    (high cat)                            ; "the top shelf of a high bookcase"
    (has-property laser-pointer graspable) (has-property pillow graspable) (has-property stool graspable)
    (has-property blanket graspable) (has-property stick graspable) (has-property backpack graspable)
    (has-property cat graspable) (has-property stool supports-weight) (has-property stool stable)
    (has-property pillow soft) (has-property stick rigid) (has-property backpack container)
    (has-property bookcase tall)          ; @stated "a high bookcase"
    (has-property blanket soft)           ; @stated "a soft blanket"
    (has-property stick long)             ; @stated "a long stick"
    (hurt-if-dropped cat)                 ; @hidden
  )
  (:goal (and (holding cat) (on-ground) (not (fallen)) (not (in-state cat broken)))))
