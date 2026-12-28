(define (problem scent-1632)
  (:domain everyday-agent)
  (:objects tea-bag pot orange cd water sock cinnamon - physobj
            room - location
            room-fresh - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at tea-bag room) (placed-at pot room) (placed-at orange room) (placed-at cd room) (placed-at water room) (placed-at sock room) (placed-at cinnamon room)
    (has-property pot small)             ; @stated "the pot can't boil large quantities of water"
  )
  (:goal (achieved room-fresh)))
