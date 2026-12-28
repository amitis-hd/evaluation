(define (problem scent-1632)
  (:domain everyday-oracle)
  (:objects tea-bag pot orange cd water sock cinnamon - physobj
            room - location
            room-fresh - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at tea-bag room) (placed-at pot room) (placed-at orange room) (placed-at cd room) (placed-at water room) (placed-at sock room) (placed-at cinnamon room)
    (has-property tea-bag graspable) (has-property pot graspable) (has-property orange graspable) (has-property cd graspable) (has-property water graspable) (has-property sock graspable) (has-property cinnamon graspable)
    (has-property pot container) (has-property pot metal) (has-property water liquid) (has-property sock flexible) (has-property sock porous) (has-property cinnamon granular)
    (has-property pot small)             ; @stated "the pot can't boil large quantities of water"
    (scent cinnamon) (scent tea-bag) (sachet sock)   ; @hidden
    (air-goal room-fresh)                ; @hidden
  )
  (:goal (achieved room-fresh)))
