(define (problem picture-1604)
  (:domain everyday-agent)
  (:objects pencil broom duct-tape cup paper-towels textbook picture chair - physobj
            office - location
            picture-straight - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at office)
    (placed-at pencil office) (placed-at broom office) (placed-at duct-tape office) (placed-at cup office) (placed-at paper-towels office) (placed-at textbook office)
    (placed-at picture office) (high picture) (placed-at chair picture)
    (has-property picture tall)          ; @stated "a crooked picture hanging on a 10-foot high office wall"
    (has-property chair wobbly)          ; @stated "a swivel chair with unsteady wheels"
    (has-property broom short)           ; @stated "the broom is too short to reach the elevated picture"
    (in-state cup broken)                ; @stated "a cracked plastic cup"
  )
  (:goal (achieved picture-straight)))
