(define (problem eggs-823)
  (:domain everyday-oracle)
  (:objects blanket water-bottle sock hat eggs - physobj
            trail - location
            eggs-peeled - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at trail)
    (placed-at blanket trail) (placed-at water-bottle trail) (placed-at sock trail) (placed-at hat trail) (placed-at eggs trail)
    (has-property blanket graspable) (has-property water-bottle graspable) (has-property sock graspable) (has-property hat graspable) (has-property eggs graspable)
    (has-property water-bottle container) (has-property sock porous) (has-property hat container) (has-property blanket soft) (has-property eggs fragile)
    (has-property eggs hot)              ; @stated "they're too hot to peel"
    (has-property blanket absorbent)     ; @stated "a traditional down-filled type which can't be wet"
    (cold-water water-bottle)            ; @hidden
    (peel-goal eggs eggs-peeled)         ; @hidden
  )
  (:goal (achieved eggs-peeled)))
