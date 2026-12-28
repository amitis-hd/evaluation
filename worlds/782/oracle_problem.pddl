(define (problem kite-782)
  (:domain everyday-oracle)
  (:objects racket water-bottle cooler frisbee pump bush kite - physobj
            park - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at park)
    (placed-at racket park) (placed-at water-bottle park) (placed-at cooler park) (placed-at frisbee park) (placed-at pump park) (placed-at bush park) (placed-at kite bush) (part-of kite bush)
    (has-property racket graspable) (has-property water-bottle graspable) (has-property cooler graspable) (has-property frisbee graspable) (has-property pump graspable) (has-property kite graspable)
    (has-property racket long) (has-property cooler container) (has-property cooler supports-weight) (has-property frisbee rigid)
    (has-property water-bottle container) (has-property kite fragile)
    (has-property bush sharp)            ; @stated "thorny branches"
    (tangled-in kite bush)               ; @hidden
  )
  (:goal (and (not (part-of kite bush)) (not (in-state kite broken)))))
