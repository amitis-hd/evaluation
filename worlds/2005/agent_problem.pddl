(define (problem ring-2005)
  (:domain everyday-agent)
  (:objects plastic-bag stapler glue pool-noodle flashlight string cabinet-gap ring - physobj
            living-room - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at living-room)
    (placed-at plastic-bag living-room) (placed-at stapler living-room) (placed-at glue living-room) (placed-at pool-noodle living-room) (placed-at flashlight living-room) (placed-at string living-room) (placed-at cabinet-gap living-room)
    (in-gap ring cabinet-gap) (out-of-reach ring)   ; "fallen behind an unyielding mahogany television cabinet"
    (has-property pool-noodle large)     ; @stated "a large foam pool noodle"
    (has-property plastic-bag thin)      ; @stated "a thin plastic bag"
  )
  (:goal (holding ring)))
