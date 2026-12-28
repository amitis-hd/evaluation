(define (problem centre-502)
  (:domain everyday-oracle)
  (:objects glass-bowl candles driftwood pebbles scarf magazines table - physobj
            dining-room - location
            centrepiece-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at dining-room)
    (placed-at glass-bowl dining-room) (placed-at candles dining-room) (placed-at driftwood dining-room) (placed-at pebbles dining-room) (placed-at scarf dining-room) (placed-at magazines dining-room) (placed-at table dining-room)
    (has-property glass-bowl graspable) (has-property candles graspable) (has-property driftwood graspable) (has-property pebbles graspable) (has-property scarf graspable) (has-property magazines graspable)
    (has-property glass-bowl container) (has-property glass-bowl fragile) (has-property scarf flexible) (has-property scarf soft)
    (has-property pebbles small) (has-property driftwood long) (has-property table supports-weight) (has-property table stable)
    (has-property magazines fragile)       ; @stated "The old magazines are too fragile to be stacked"
    (has-property candles large)           ; @stated "the candles are too large to fit in the glass bowl"
    (decorates pebbles glass-bowl centrepiece-made)   ; @hidden
    (decorates candles driftwood centrepiece-made)    ; @hidden
    (decorates candles scarf centrepiece-made)        ; @hidden
    (decorates glass-bowl scarf centrepiece-made)     ; @hidden
    (decorates driftwood scarf centrepiece-made)      ; @hidden
  )
  (:goal (achieved centrepiece-made)))
