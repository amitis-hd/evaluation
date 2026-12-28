(define (problem phone-383)
  (:domain everyday-agent)
  (:objects gum hanger shopping-bag ruler nail-file yardstick magnet duster lint-roller spatula glasses fishing-line bookshelf shelf-gap phone - physobj
            room - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at gum room) (placed-at hanger room) (placed-at shopping-bag room) (placed-at ruler room)
    (placed-at nail-file room) (placed-at yardstick room) (placed-at magnet room) (placed-at duster room)
    (placed-at lint-roller room) (placed-at spatula room) (placed-at glasses room) (placed-at fishing-line room)
    (placed-at bookshelf room) (placed-at shelf-gap bookshelf)
    (in-gap phone shelf-gap) (out-of-reach phone)         ; "the phone is too far to reach"
    (has-property bookshelf large)        ; @stated "a large bookshelf"
    (has-property magnet small)           ; @stated "a small magnet"
    (has-property magnet magnetic)        ; @stated "a small magnet"
  )
  (:goal (holding phone)))
