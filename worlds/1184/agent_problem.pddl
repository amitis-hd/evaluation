(define (problem zipper-1184)
  (:domain everyday-agent)
  (:objects pencil shoelace pliers butter-knife hairdryer tweezers bag zipper - physobj
            room - location
            zipper-free - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at pencil room) (placed-at shoelace room) (placed-at pliers room) (placed-at butter-knife room) (placed-at hairdryer room) (placed-at tweezers room) (placed-at bag room)
    (placed-at zipper bag) (part-of zipper bag)
    (in-state zipper broken)             ; @stated "The zipper on your favorite bag is stuck"
    (has-property pliers rigid)          ; @stated "a pair of rusty, stiff pliers"
    (has-property hairdryer weak)        ; @stated "a hairdryer that's short of heat"
  )
  (:goal (achieved zipper-free)))
