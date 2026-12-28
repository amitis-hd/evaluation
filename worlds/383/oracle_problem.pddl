(define (problem phone-383)
  (:domain everyday-oracle)
  (:objects gum hanger shopping-bag ruler nail-file yardstick magnet duster lint-roller spatula glasses fishing-line bookshelf shelf-gap phone - physobj
            room - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at gum room) (placed-at hanger room) (placed-at shopping-bag room) (placed-at ruler room)
    (placed-at nail-file room) (placed-at yardstick room) (placed-at magnet room) (placed-at duster room)
    (placed-at lint-roller room) (placed-at spatula room) (placed-at glasses room) (placed-at fishing-line room)
    (placed-at bookshelf room) (placed-at shelf-gap bookshelf)
    (in-gap phone shelf-gap) (out-of-reach phone)         ; "the phone is too far to reach"
    (has-property gum graspable) (has-property hanger graspable) (has-property shopping-bag graspable)
    (has-property ruler graspable) (has-property nail-file graspable) (has-property yardstick graspable)
    (has-property magnet graspable) (has-property duster graspable) (has-property lint-roller graspable)
    (has-property spatula graspable) (has-property glasses graspable) (has-property fishing-line graspable)
    (has-property phone graspable) (has-property shelf-gap has-gap) (has-property gum sticky)
    (has-property yardstick long) (has-property yardstick rigid) (has-property ruler rigid) (has-property hanger metal)
    (has-property fishing-line long) (has-property fishing-line flexible) (has-property lint-roller sticky)
    (has-property bookshelf large)        ; @stated "a large bookshelf"
    (has-property magnet small)           ; @stated "a small magnet"
    (has-property magnet magnetic)        ; @stated "a small magnet"
    (long-enough yardstick shelf-gap)                ; @hidden
    (long-enough-when-modified hanger shelf-gap)     ; @hidden
  )
  (:goal (holding phone)))
