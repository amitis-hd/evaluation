(define (problem limb-780)
  (:domain everyday-oracle)
  (:objects bicycle blanket cooler racket cards limb - physobj
            path path-side - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at path)
    (placed-at bicycle path) (placed-at blanket path) (placed-at cooler path) (placed-at racket path) (placed-at cards path) (placed-at limb path)
    (has-property bicycle graspable) (has-property blanket graspable) (has-property cooler graspable) (has-property racket graspable) (has-property cards graspable)
    (has-property blanket flexible) (has-property blanket large) (has-property cooler container) (has-property racket long) (has-property cards thin)
    (has-property limb heavy)            ; @stated "The limb is too large and heavy"
    (has-property limb large)            ; @stated "The limb is too large and heavy"
    (in-state bicycle broken)            ; @stated "the bicycle tires are flat"
    (drags blanket limb)                 ; @hidden
  )
  (:goal (placed-at limb path-side)))
