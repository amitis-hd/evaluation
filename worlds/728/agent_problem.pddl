(define (problem shade-728)
  (:domain everyday-agent)
  (:objects leaf stick-a stick-b water-bottle bandana sunglasses ground - physobj
            park - location
            shade-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at park)
    (placed-at leaf park) (placed-at stick-a park) (placed-at stick-b park) (placed-at water-bottle park) (placed-at bandana park) (placed-at sunglasses park) (placed-at ground park)
    (has-property leaf large)            ; @stated "a large leaf"
    (has-property leaf fragile)          ; @stated "the leaf is fragile and torn"
    (in-state leaf broken)               ; @stated "the leaf is fragile and torn"
    (has-property bandana thin)          ; @stated "the bandana is very thin"
  )
  (:goal (achieved shade-made)))
