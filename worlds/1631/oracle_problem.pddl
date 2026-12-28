(define (problem nail-1631)
  (:domain everyday-oracle)
  (:objects hanger screwdriver plate shoe hairbrush book picture nail - physobj
            room - location
            picture-hung - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at hanger room) (placed-at screwdriver room) (placed-at plate room) (placed-at shoe room) (placed-at hairbrush room) (placed-at book room) (placed-at picture room)
    (has-property hanger graspable) (has-property screwdriver graspable) (has-property plate graspable) (has-property shoe graspable) (has-property hairbrush graspable) (has-property book graspable) (has-property picture graspable)
    (placed-at nail room) (has-property screwdriver metal) (has-property screwdriver rigid) (has-property plate fragile) (has-property shoe soft)
    (has-property picture heavy)         ; @stated "a heavy, ornate picture"
    (has-property book weak)             ; @stated "its binding is extremely delicate"
    (striker screwdriver)                ; @hidden
    (hang-goal nail picture-hung)        ; @hidden
  )
  (:goal (achieved picture-hung)))
