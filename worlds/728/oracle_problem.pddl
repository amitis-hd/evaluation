(define (problem shade-728)
  (:domain everyday-oracle)
  (:objects leaf stick-a stick-b water-bottle bandana sunglasses ground - physobj
            park - location
            shade-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at park)
    (placed-at leaf park) (placed-at stick-a park) (placed-at stick-b park) (placed-at water-bottle park) (placed-at bandana park) (placed-at sunglasses park) (placed-at ground park)
    (has-property leaf graspable) (has-property stick-a graspable) (has-property stick-b graspable) (has-property water-bottle graspable) (has-property bandana graspable) (has-property sunglasses graspable)
    (has-property stick-a long) (has-property stick-b long) (has-property stick-a rigid) (has-property stick-b rigid)
    (has-property bandana flexible) (has-property ground has-gap) (has-property water-bottle container)
    (has-property leaf large)            ; @stated "a large leaf"
    (has-property leaf fragile)          ; @stated "the leaf is fragile and torn"
    (in-state leaf broken)               ; @stated "the leaf is fragile and torn"
    (has-property bandana thin)          ; @stated "the bandana is very thin"
    (frame-pair stick-a stick-b) (frame-pair stick-b stick-a)   ; @hidden
    (canopy bandana leaf shade-made)     ; @hidden
  )
  (:goal (achieved shade-made)))
