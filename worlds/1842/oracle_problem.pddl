(define (problem dogbowl-1842)
  (:domain everyday-oracle)
  (:objects ladle magazine duct-tape oven-mitt lid dog-food food-processor proc-bowl - physobj
            kitchen - location
            dog-fed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at ladle kitchen) (placed-at magazine kitchen) (placed-at duct-tape kitchen) (placed-at oven-mitt kitchen) (placed-at lid kitchen) (placed-at dog-food kitchen) (placed-at food-processor kitchen)
    (has-property ladle graspable) (has-property magazine graspable) (has-property duct-tape graspable) (has-property oven-mitt graspable) (has-property lid graspable) (has-property dog-food graspable)
    (placed-at proc-bowl food-processor) (part-of proc-bowl food-processor) (has-property proc-bowl graspable) (has-property proc-bowl container)
    (has-property ladle heavy) (has-property duct-tape sticky) (has-property magazine thin)
    (in-state lid broken)                ; @stated "a large, heat-damaged tupperware lid that refuses to lay flat on the ground"
    (dish proc-bowl) (food dog-food) (feed-goal dog-fed)   ; @hidden
  )
  (:goal (achieved dog-fed)))
