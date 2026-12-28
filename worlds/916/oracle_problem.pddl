(define (problem candle-916)
  (:domain everyday-oracle)
  (:objects candle lunchbox knitting-needles foam-cup toy-car foil paper-fan glasses water-bottle - physobj
            room - location
            light-boosted - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at candle room) (placed-at lunchbox room) (placed-at knitting-needles room) (placed-at foam-cup room) (placed-at toy-car room) (placed-at foil room) (placed-at paper-fan room) (placed-at glasses room) (placed-at water-bottle room)
    (has-property candle graspable) (has-property lunchbox graspable) (has-property knitting-needles graspable) (has-property foam-cup graspable) (has-property toy-car graspable) (has-property foil graspable) (has-property paper-fan graspable) (has-property glasses graspable) (has-property water-bottle graspable)
    (has-property lunchbox container) (has-property lunchbox openable) (has-property foil flexible) (has-property foil metal) (has-property foam-cup container)
    (has-property knitting-needles long) (has-property water-bottle container) (has-property paper-fan flexible)
    (has-property candle small)          ; @stated "a small candle"
    (has-property candle hot)            ; "the only illuminating tool"
    (has-property glasses wobbly)        ; @stated "The glasses have a curved surface and cannot sit flat"
    (reflector-lining foil lunchbox)     ; @hidden
    (light-goal candle light-boosted)    ; @hidden
  )
  (:goal (achieved light-boosted)))
