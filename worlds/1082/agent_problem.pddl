(define (problem table-1082)
  (:domain everyday-agent)
  (:objects binder-clips glue-gun board contact-paper scissors basket books spray-paint - physobj
            bedroom - location
            table-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at binder-clips bedroom) (placed-at glue-gun bedroom) (placed-at board bedroom) (placed-at contact-paper bedroom) (placed-at scissors bedroom) (placed-at basket bedroom) (placed-at books bedroom) (placed-at spray-paint bedroom)
    (has-property books wobbly)          ; @stated "the stack of books is not stable"
    (has-property basket small)          ; @stated "a small basket"
  )
  (:goal (achieved table-made)))
