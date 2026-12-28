(define (problem rod-333)
  (:domain everyday-agent)
  (:objects phone-case bowl pillow charger cards hand-fan mouse duster dictionary corkscrew ethernet-cable curtain-rod bracket - physobj
            room - location
            rod-secured - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at phone-case room) (placed-at bowl room) (placed-at pillow room) (placed-at charger room)
    (placed-at cards room) (placed-at hand-fan room) (placed-at mouse room) (placed-at duster room)
    (placed-at dictionary room) (placed-at corkscrew room) (placed-at ethernet-cable room)
    (placed-at curtain-rod room) (placed-at bracket curtain-rod)
    (has-property ethernet-cable short)   ; @stated "the ethernet cable is quite short"
    (has-property curtain-rod wobbly)     ; @stated "not fully locked in place and is hanging dangerously"
  )
  (:goal (achieved rod-secured)))
