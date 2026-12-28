(define (problem eggs-823)
  (:domain everyday-agent)
  (:objects blanket water-bottle sock hat eggs - physobj
            trail - location
            eggs-peeled - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at trail)
    (placed-at blanket trail) (placed-at water-bottle trail) (placed-at sock trail) (placed-at hat trail) (placed-at eggs trail)
    (has-property eggs hot)              ; @stated "they're too hot to peel"
    (has-property blanket absorbent)     ; @stated "a traditional down-filled type which can't be wet"
  )
  (:goal (achieved eggs-peeled)))
