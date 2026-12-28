(define (problem zipper-1184)
  (:domain everyday-oracle)
  (:objects pencil shoelace pliers butter-knife hairdryer tweezers bag zipper - physobj
            room - location
            zipper-free - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at pencil room) (placed-at shoelace room) (placed-at pliers room) (placed-at butter-knife room) (placed-at hairdryer room) (placed-at tweezers room) (placed-at bag room)
    (has-property pencil graspable) (has-property shoelace graspable) (has-property pliers graspable) (has-property butter-knife graspable) (has-property hairdryer graspable) (has-property tweezers graspable)
    (placed-at zipper bag) (part-of zipper bag) (has-property shoelace flexible) (has-property hairdryer electric) (has-property butter-knife blunt)
    (in-state zipper broken)             ; @stated "The zipper on your favorite bag is stuck"
    (has-property pliers rigid)          ; @stated "a pair of rusty, stiff pliers"
    (has-property hairdryer weak)        ; @stated "a hairdryer that's short of heat"
    (graphite pencil)                    ; @hidden
    (zip-goal zipper zipper-free)        ; @hidden
  )
  (:goal (achieved zipper-free)))
