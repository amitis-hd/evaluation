(define (problem spider-398)
  (:domain everyday-oracle)
  (:objects fan water-glass fitness-band toilet-paper frisbee candlestick gloves costumes pillow selfie-stick spider - physobj
            bedroom - location
            spider-removed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at fan bedroom) (placed-at water-glass bedroom) (placed-at fitness-band bedroom) (placed-at toilet-paper bedroom) (placed-at frisbee bedroom) (placed-at candlestick bedroom)
    (placed-at gloves bedroom) (placed-at costumes bedroom) (placed-at pillow bedroom) (placed-at selfie-stick bedroom) (placed-at spider bedroom)
    (high spider)                         ; "on the ceiling ... in the corner"
    (has-property fan graspable) (has-property water-glass graspable) (has-property fitness-band graspable) (has-property toilet-paper graspable) (has-property frisbee graspable) (has-property candlestick graspable) (has-property gloves graspable) (has-property costumes graspable) (has-property pillow graspable) (has-property selfie-stick graspable)
    (has-property fitness-band flexible) (has-property fitness-band long) (has-property toilet-paper soft) (has-property gloves soft) (has-property costumes soft) (has-property pillow soft)
    (has-property selfie-stick long) (has-property selfie-stick rigid) (has-property frisbee rigid) (has-property candlestick rigid)
    (has-property candlestick heavy) (has-property water-glass container) (has-property fan electric)
    (has-property spider small)           ; @stated "a tiny spider"
    (catches toilet-paper spider spider-removed)   ; @hidden
    (catches gloves spider spider-removed)         ; @hidden
    (reaches-up selfie-stick)             ; @hidden
    (crushes selfie-stick spider)         ; @hidden
    (crushes frisbee spider)              ; @hidden
    (crushes candlestick spider)          ; @hidden
    (crushes pillow spider)               ; @hidden
  )
  (:goal (and (achieved spider-removed) (not (in-state spider broken)))))
