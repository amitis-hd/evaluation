(define (problem tank-352)
  (:domain everyday-oracle)
  (:objects bottle duct-tape coffee-filters funnel hairdryer stockings tank tank-water - physobj
            room - location
            water-clear - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at bottle room) (placed-at duct-tape room) (placed-at coffee-filters room) (placed-at funnel room)
    (placed-at hairdryer room) (placed-at stockings room) (placed-at tank room) (inside tank-water tank)
    (has-property bottle graspable) (has-property duct-tape graspable) (has-property coffee-filters graspable)
    (has-property funnel graspable) (has-property hairdryer graspable) (has-property stockings graspable)
    (has-property bottle container) (has-property tank container) (has-property tank-water liquid)
    (has-property stockings flexible) (has-property stockings porous) (has-property coffee-filters porous)
    (has-property hairdryer electric)
    (has-property coffee-filters small)   ; @stated "tiny coffee filters"
    (strains stockings)                   ; @hidden
    (strains coffee-filters)              ; @hidden
    (clears-through tank-water water-clear)   ; @hidden
    (funnels funnel)                          ; @hidden
  )
  (:goal (achieved water-clear)))
