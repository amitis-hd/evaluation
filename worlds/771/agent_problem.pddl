(define (problem reheat-771)
  (:domain everyday-agent)
  (:objects engine foil rock soda-can cloth-bag food - physobj
            food-park - location
            food-hot - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at food-park)
    (placed-at engine food-park) (placed-at foil food-park) (placed-at rock food-park) (placed-at soda-can food-park) (placed-at cloth-bag food-park) (placed-at food food-park)
    (has-property foil thin)             ; @stated "foil paper that is very thin and tears easily"
    (has-property foil weak)             ; @stated "foil paper that is very thin and tears easily"
  )
  (:goal (achieved food-hot)))
