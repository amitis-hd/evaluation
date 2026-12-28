(define (problem shoe-765)
  (:domain everyday-agent)
  (:objects car-key pen shoe belt blanket basket bottle cork tree - physobj
            park - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at park)
    (placed-at car-key park) (placed-at pen park) (placed-at shoe park) (placed-at belt park) (placed-at blanket park) (placed-at basket park) (placed-at bottle park) (placed-at tree park) (placed-at cork bottle) (part-of cork bottle)
    (has-property car-key electric)      ; @stated "a smart key and doesn't have a metal part"
    (has-property pen wobbly)            ; @stated "a pen which is oddly shaped"
  )
  (:goal (in-state bottle opened)))
