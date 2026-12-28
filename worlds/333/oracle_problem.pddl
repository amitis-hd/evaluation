(define (problem rod-333)
  (:domain everyday-oracle)
  (:objects phone-case bowl pillow charger cards hand-fan mouse duster dictionary corkscrew ethernet-cable curtain-rod bracket - physobj
            room - location
            rod-secured - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at phone-case room) (placed-at bowl room) (placed-at pillow room) (placed-at charger room)
    (placed-at cards room) (placed-at hand-fan room) (placed-at mouse room) (placed-at duster room)
    (placed-at dictionary room) (placed-at corkscrew room) (placed-at ethernet-cable room)
    (placed-at curtain-rod room) (placed-at bracket curtain-rod)
    (has-property phone-case graspable) (has-property bowl graspable) (has-property pillow graspable)
    (has-property charger graspable) (has-property cards graspable) (has-property hand-fan graspable)
    (has-property mouse graspable) (has-property duster graspable) (has-property dictionary graspable)
    (has-property corkscrew graspable) (has-property ethernet-cable graspable)
    (has-property bracket has-gap) (has-property cards thin) (has-property cards flexible)
    (has-property ethernet-cable flexible) (has-property corkscrew sharp) (has-property pillow soft)
    (has-property ethernet-cable short)   ; @stated "the ethernet cable is quite short"
    (has-property curtain-rod wobbly)     ; @stated "not fully locked in place and is hanging dangerously"
    (wedges-when-folded cards bracket rod-secured)   ; @hidden
  )
  (:goal (achieved rod-secured)))
