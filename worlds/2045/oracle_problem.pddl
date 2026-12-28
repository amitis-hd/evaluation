(define (problem strap-2045)
  (:domain everyday-oracle)
  (:objects gum tin-can scarf safety-pin paracord carabiner strap - physobj
            trail - location
            strap-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at trail)
    (placed-at gum trail) (placed-at tin-can trail) (placed-at scarf trail) (placed-at safety-pin trail) (placed-at paracord trail) (placed-at carabiner trail) (placed-at strap trail)
    (has-property gum graspable) (has-property tin-can graspable) (has-property scarf graspable) (has-property safety-pin graspable) (has-property paracord graspable) (has-property carabiner graspable)
    (has-property paracord flexible) (has-property scarf flexible) (has-property scarf large) (has-property carabiner metal) (has-property safety-pin sharp)
    (in-state strap broken)              ; @stated "your heavy-duty backpack's strap has given way"
    (has-property paracord short)        ; @stated "a piece of paracord about one foot long"
    (fastener paracord) (fastener carabiner) (fastener scarf) (strap-goal strap strap-fixed)   ; @hidden
  )
  (:goal (achieved strap-fixed)))
