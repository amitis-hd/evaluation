(define (problem sushi-768)
  (:domain everyday-agent)
  (:objects straws sunglasses makeup-pencil phone hair-tie sushi - physobj
            restaurant - location
            sushi-eaten - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at restaurant)
    (placed-at straws restaurant) (placed-at sunglasses restaurant) (placed-at makeup-pencil restaurant) (placed-at phone restaurant) (placed-at hair-tie restaurant) (placed-at sushi restaurant)
    (has-property makeup-pencil short)   ; @stated "a make-up pencil ... which is very short"
    (has-property hair-tie weak)         ; @stated "a hair tie which is stretched out and loose"
  )
  (:goal (achieved sushi-eaten)))
