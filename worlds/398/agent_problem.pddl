(define (problem spider-398)
  (:domain everyday-agent)
  (:objects fan water-glass fitness-band toilet-paper frisbee candlestick gloves costumes pillow selfie-stick spider - physobj
            bedroom - location
            spider-removed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at fan bedroom) (placed-at water-glass bedroom) (placed-at fitness-band bedroom) (placed-at toilet-paper bedroom) (placed-at frisbee bedroom) (placed-at candlestick bedroom)
    (placed-at gloves bedroom) (placed-at costumes bedroom) (placed-at pillow bedroom) (placed-at selfie-stick bedroom) (placed-at spider bedroom)
    (high spider)                         ; "on the ceiling ... in the corner"
    (has-property spider small)           ; @stated "a tiny spider"
  )
  (:goal (and (achieved spider-removed) (not (in-state spider broken)))))
