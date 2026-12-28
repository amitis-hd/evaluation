(define (problem drawer-602)
  (:domain everyday-agent)
  (:objects fork suction-cup magnet shoelace paper-clip cabinet drawer - physobj
            room - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at fork room) (placed-at suction-cup room) (placed-at magnet room) (placed-at shoelace room) (placed-at paper-clip room) (placed-at cabinet room) (placed-at drawer cabinet) (part-of drawer cabinet)
    (has-property magnet magnetic)       ; @stated "a strong magnet"
    (in-state drawer broken)             ; @stated "One of your drawer handles broke off"
  )
  (:goal (in-state drawer opened)))
