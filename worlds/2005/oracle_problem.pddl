(define (problem ring-2005)
  (:domain everyday-oracle)
  (:objects plastic-bag stapler glue pool-noodle flashlight string cabinet-gap ring - physobj
            living-room - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at living-room)
    (placed-at plastic-bag living-room) (placed-at stapler living-room) (placed-at glue living-room) (placed-at pool-noodle living-room) (placed-at flashlight living-room) (placed-at string living-room) (placed-at cabinet-gap living-room)
    (has-property plastic-bag graspable) (has-property stapler graspable) (has-property glue graspable) (has-property pool-noodle graspable) (has-property flashlight graspable) (has-property string graspable)
    (in-gap ring cabinet-gap) (out-of-reach ring)   ; "fallen behind an unyielding mahogany television cabinet"
    (has-property ring graspable) (has-property ring small) (has-property cabinet-gap has-gap) (has-property string flexible) (has-property string long)
    (has-property glue sticky) (has-property glue liquid) (has-property flashlight electric)
    (has-property pool-noodle large)     ; @stated "a large foam pool noodle"
    (has-property plastic-bag thin)      ; @stated "a thin plastic bag"
    (gluable string)                     ; @hidden
  )
  (:goal (holding ring)))
