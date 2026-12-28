(define (problem table-1082)
  (:domain everyday-oracle)
  (:objects binder-clips glue-gun board contact-paper scissors basket books spray-paint - physobj
            bedroom - location
            table-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at binder-clips bedroom) (placed-at glue-gun bedroom) (placed-at board bedroom) (placed-at contact-paper bedroom) (placed-at scissors bedroom) (placed-at basket bedroom) (placed-at books bedroom) (placed-at spray-paint bedroom)
    (has-property binder-clips graspable) (has-property glue-gun graspable) (has-property board graspable) (has-property contact-paper graspable) (has-property scissors graspable) (has-property basket graspable) (has-property books graspable) (has-property spray-paint graspable)
    (has-property board rigid) (has-property board large) (has-property basket container) (has-property contact-paper sticky) (has-property spray-paint liquid)
    (has-property scissors sharp)
    (has-property books wobbly)          ; @stated "the stack of books is not stable"
    (has-property basket small)          ; @stated "a small basket"
    (glues glue-gun books)               ; @hidden
    (tabletop board books table-made)    ; @hidden
  )
  (:goal (achieved table-made)))
