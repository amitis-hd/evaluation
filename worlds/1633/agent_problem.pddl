(define (problem hinge-1633)
  (:domain everyday-agent)
  (:objects fork penny pliers paper-clip butter-knife pan screw - physobj
            kitchen - location
            hinge-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at fork kitchen) (placed-at penny kitchen) (placed-at pliers kitchen) (placed-at paper-clip kitchen) (placed-at butter-knife kitchen) (placed-at pan kitchen) (placed-at screw kitchen)
    (in-state screw broken)              ; @stated "A kitchen wall hinge has come loose"
    (has-property butter-knife blunt)    ; @stated "a blunt butter knife"
    (has-property penny large)           ; @stated "a tiny slotted end that is smaller than the diameter of the penny"
    (in-state pliers broken)             ; @stated "a pair of rusty pliers"
    (has-property paper-clip thin)       ; @stated "a thick paper clip"
  )
  (:goal (achieved hinge-fixed)))
