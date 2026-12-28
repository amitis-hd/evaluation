(define (problem dogbowl-1842)
  (:domain everyday-agent)
  (:objects ladle magazine duct-tape oven-mitt lid dog-food food-processor proc-bowl - physobj
            kitchen - location
            dog-fed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at ladle kitchen) (placed-at magazine kitchen) (placed-at duct-tape kitchen) (placed-at oven-mitt kitchen) (placed-at lid kitchen) (placed-at dog-food kitchen) (placed-at food-processor kitchen)
    (placed-at proc-bowl food-processor) (part-of proc-bowl food-processor)
    (in-state lid broken)                ; @stated "a large, heat-damaged tupperware lid that refuses to lay flat on the ground"
  )
  (:goal (achieved dog-fed)))
