(define (problem plates-2170)
  (:domain everyday-agent)
  (:objects cups sponge scissors blanket food cold-box plates - physobj
            park - location
            food-eaten - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at park)
    (placed-at cups park) (placed-at sponge park) (placed-at scissors park) (placed-at blanket park) (placed-at food park) (placed-at cold-box park)
    (in-state plates broken)             ; @stated "the stack of paper plates has turned soggy and unusable"
    (has-property cups liquid)           ; @stated "plastic cups ... filled with various beverages"
    (has-property cold-box large)        ; @stated "a multi-compartment cold box"
  )
  (:goal (and (achieved food-eaten) (not (in-state cups broken)))))
