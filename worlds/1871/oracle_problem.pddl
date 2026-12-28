(define (problem ring-1871)
  (:domain everyday-oracle)
  (:objects flashlight umbrella straw string duct-tape spaghetti-spoon couch-gap ring - physobj
            living-room - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at living-room)
    (placed-at flashlight living-room) (placed-at umbrella living-room) (placed-at straw living-room) (placed-at string living-room) (placed-at duct-tape living-room) (placed-at spaghetti-spoon living-room) (placed-at couch-gap living-room)
    (has-property flashlight graspable) (has-property umbrella graspable) (has-property straw graspable) (has-property string graspable) (has-property duct-tape graspable) (has-property spaghetti-spoon graspable)
    (in-gap ring couch-gap) (out-of-reach ring)   ; "fell behind the heavy living room couch"
    (has-property ring graspable) (has-property ring small) (has-property couch-gap has-gap) (has-property spaghetti-spoon hook-shaped) (has-property straw flexible)
    (has-property flashlight weak)       ; @stated "a small flashlight with dim light"
    (has-property umbrella large)        ; @stated "a stunted umbrella with torn fabric"
    (has-property string short)          ; @stated "a piece of thick string that is only a meter long"
    (has-property duct-tape weak)        ; @stated "duct tape that has lost much of its stickiness"
  )
  (:goal (holding ring)))
