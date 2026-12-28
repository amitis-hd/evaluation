(define (problem tripod-2110)
  (:domain everyday-agent)
  (:objects rubber-bands thumbtacks duct-tape hanger phone lamp textbooks - physobj
            desk - location
            experiment-filmed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at desk)
    (placed-at rubber-bands desk) (placed-at thumbtacks desk) (placed-at duct-tape desk) (placed-at hanger desk) (placed-at phone desk) (placed-at lamp desk) (placed-at textbooks desk)
    (has-property lamp long)             ; @stated "a desk lamp with a flexible stem"
    (has-property hanger rigid)          ; @stated "a wire coat hanger made from a stiff metal"
    (has-property textbooks wobbly)      ; @stated "The stack of textbooks is not steady"
  )
  (:goal (and (achieved experiment-filmed) (not (in-state phone broken)))))
