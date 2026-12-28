(define (problem shoe-765)
  (:domain everyday-oracle)
  (:objects car-key pen shoe belt blanket basket bottle cork tree - physobj
            park - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at park)
    (placed-at car-key park) (placed-at pen park) (placed-at shoe park) (placed-at belt park) (placed-at blanket park) (placed-at basket park) (placed-at bottle park) (placed-at tree park) (placed-at cork bottle) (part-of cork bottle)
    (has-property car-key graspable) (has-property pen graspable) (has-property shoe graspable) (has-property belt graspable) (has-property blanket graspable) (has-property basket graspable) (has-property bottle graspable)
    (has-property shoe soft) (has-property shoe has-gap) (has-property belt flexible) (has-property belt long) (has-property bottle fragile)
    (has-property bottle container) (has-property tree rigid) (has-property tree tall)
    (has-property car-key electric)      ; @stated "a smart key and doesn't have a metal part"
    (has-property pen wobbly)            ; @stated "a pen which is oddly shaped"
    (cushions shoe)                      ; @hidden
    (corked bottle)                      ; @hidden
    (hard-surface tree)                  ; @hidden
  )
  (:goal (in-state bottle opened)))
