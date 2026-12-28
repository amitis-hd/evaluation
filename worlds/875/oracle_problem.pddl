(define (problem balloons-875)
  (:domain everyday-oracle)
  (:objects radio sponge water-bottle cup cooler bucket water napkins detergent-bottle balloons - physobj
            yard - location
            balloons-filled - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at yard)
    (placed-at radio yard) (placed-at sponge yard) (placed-at water-bottle yard) (placed-at cup yard) (placed-at cooler yard) (placed-at bucket yard) (placed-at napkins yard) (placed-at detergent-bottle yard) (placed-at balloons yard) (inside water bucket)
    (has-property radio graspable) (has-property sponge graspable) (has-property water-bottle graspable) (has-property cup graspable) (has-property cooler graspable) (has-property napkins graspable) (has-property detergent-bottle graspable) (has-property balloons graspable)
    (has-property sponge absorbent) (has-property water-bottle container) (has-property cup container) (has-property cooler container)
    (has-property detergent-bottle container) (has-property water liquid) (has-property balloons flexible) (has-property bucket container)
    (has-property bucket large)          ; @stated "a large bucket of water"
    (in-state water-bottle broken)       ; @stated "the squeeze top of the water bottle is broken"
    (water-source bucket)                ; @hidden
    (nozzle detergent-bottle)            ; @hidden
    (balloon-goal balloons balloons-filled)   ; @hidden
  )
  (:goal (achieved balloons-filled)))
