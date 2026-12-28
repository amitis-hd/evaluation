(define (problem reheat-771)
  (:domain everyday-oracle)
  (:objects engine foil rock soda-can cloth-bag food - physobj
            food-park - location
            food-hot - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at food-park)
    (placed-at engine food-park) (placed-at foil food-park) (placed-at rock food-park) (placed-at soda-can food-park) (placed-at cloth-bag food-park) (placed-at food food-park)
    (has-property foil graspable) (has-property rock graspable) (has-property soda-can graspable) (has-property cloth-bag graspable) (has-property food graspable)
    (has-property engine hot) (has-property engine metal) (has-property foil flexible) (has-property foil metal) (has-property rock heavy)
    (has-property soda-can container) (has-property cloth-bag container) (has-property food container)
    (has-property foil thin)             ; @stated "foil paper that is very thin and tears easily"
    (has-property foil weak)             ; @stated "foil paper that is very thin and tears easily"
    (wraps-safely foil food)             ; @hidden
    (warms engine food food-hot)         ; @hidden
  )
  (:goal (achieved food-hot)))
