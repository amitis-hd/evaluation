(define (problem plates-2170)
  (:domain everyday-oracle)
  (:objects cups sponge scissors blanket food cold-box plates - physobj
            park - location
            food-eaten - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at park)
    (placed-at cups park) (placed-at sponge park) (placed-at scissors park) (placed-at blanket park) (placed-at food park) (placed-at cold-box park)
    (has-property cups graspable) (has-property sponge graspable) (has-property scissors graspable) (has-property blanket graspable) (has-property food graspable)
    (has-property cold-box container) (has-property cold-box openable) (has-property cups container) (has-property sponge absorbent) (has-property scissors sharp)
    (in-state plates broken)             ; @stated "the stack of paper plates has turned soggy and unusable"
    (has-property cups liquid)           ; @stated "plastic cups ... filled with various beverages"
    (has-property cold-box large)        ; @stated "a multi-compartment cold box"
    (dish cold-box) (eat-goal food food-eaten)   ; @hidden
  )
  (:goal (and (achieved food-eaten) (not (in-state cups broken)))))
