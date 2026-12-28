(define (problem sushi-768)
  (:domain everyday-oracle)
  (:objects straws sunglasses makeup-pencil phone hair-tie sushi - physobj
            restaurant - location
            sushi-eaten - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at restaurant)
    (placed-at straws restaurant) (placed-at sunglasses restaurant) (placed-at makeup-pencil restaurant) (placed-at phone restaurant) (placed-at hair-tie restaurant) (placed-at sushi restaurant)
    (has-property straws graspable) (has-property sunglasses graspable) (has-property makeup-pencil graspable) (has-property phone graspable) (has-property hair-tie graspable) (has-property sushi graspable)
    (has-property straws long) (has-property straws thin) (has-property phone electric) (has-property sushi soft) (has-property hair-tie flexible)
    (has-property makeup-pencil short)   ; @stated "a make-up pencil ... which is very short"
    (has-property hair-tie weak)         ; @stated "a hair tie which is stretched out and loose"
    (eats-with straws sushi sushi-eaten) ; @hidden
    (finger-food sushi sushi-eaten)      ; @hidden
  )
  (:goal (achieved sushi-eaten)))
