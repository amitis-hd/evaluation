(define (problem nail-1631)
  (:domain everyday-agent)
  (:objects hanger screwdriver plate shoe hairbrush book picture nail - physobj
            room - location
            picture-hung - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at hanger room) (placed-at screwdriver room) (placed-at plate room) (placed-at shoe room) (placed-at hairbrush room) (placed-at book room) (placed-at picture room)
    (placed-at nail room)
    (has-property picture heavy)         ; @stated "a heavy, ornate picture"
    (has-property book weak)             ; @stated "its binding is extremely delicate"
  )
  (:goal (achieved picture-hung)))
