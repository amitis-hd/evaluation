(define (problem kite-782)
  (:domain everyday-agent)
  (:objects racket water-bottle cooler frisbee pump bush kite - physobj
            park - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at park)
    (placed-at racket park) (placed-at water-bottle park) (placed-at cooler park) (placed-at frisbee park) (placed-at pump park) (placed-at bush park) (placed-at kite bush) (part-of kite bush)
    (has-property bush sharp)            ; @stated "thorny branches"
  )
  (:goal (and (not (part-of kite bush)) (not (in-state kite broken)))))
