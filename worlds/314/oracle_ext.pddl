; 314: office door slams shut; tape too weak, stapler mini, book a priceless antique.
(define (extension door-314)
  (:predicates
    (holds-door-open ?i - physobj ?gap - physobj ?g - goal)         ; wedged in this gap, it holds the door
    (holds-when-wadded ?i - physobj ?gap - physobj ?g - goal)       ; only once balled up (modified)
    (props-door ?o - physobj ?e - entity ?g - goal)                 ; set down here, it props the door
    (damaged-by ?o - physobj ?e - entity))                          ; used here, it gets damaged
  (:refine insertObjectIntoGap
    :effect (and (forall (?g - goal)
                   (when (or (holds-door-open ?i ?obstacle ?g)
                             (and (in-state ?i modified) (holds-when-wadded ?i ?obstacle ?g)))
                         (achieved ?g)))
                 (when (damaged-by ?i ?obstacle) (in-state ?i broken))))
  (:refine putdown
    :effect (and (forall (?e - entity ?g - goal)
                   (when (and (actor-at ?e) (props-door ?o ?e ?g)) (achieved ?g)))
                 (forall (?e - entity)
                   (when (and (actor-at ?e) (damaged-by ?o ?e)) (in-state ?o broken))))))
