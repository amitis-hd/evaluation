(define (problem balloons-875)
  (:domain everyday-agent)
  (:objects radio sponge water-bottle cup cooler bucket water napkins detergent-bottle balloons - physobj
            yard - location
            balloons-filled - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at yard)
    (placed-at radio yard) (placed-at sponge yard) (placed-at water-bottle yard) (placed-at cup yard) (placed-at cooler yard) (placed-at bucket yard) (placed-at napkins yard) (placed-at detergent-bottle yard) (placed-at balloons yard) (inside water bucket)
    (has-property bucket large)          ; @stated "a large bucket of water"
    (in-state water-bottle broken)       ; @stated "the squeeze top of the water bottle is broken"
  )
  (:goal (achieved balloons-filled)))
