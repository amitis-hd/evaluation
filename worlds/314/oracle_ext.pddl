; 314: office door slams shut; tape too weak, stapler mini, book a priceless antique.
(define (extension door-314)
  (:predicates
    (holds-door-open ?i - physobj ?gap - physobj ?g - goal)         ; wedged in this gap, it holds the door
    (holds-when-wadded ?i - physobj ?gap - physobj ?g - goal)       ; only once balled up (modified)
    (props-door ?o - physobj ?e - entity ?g - goal)                 ; set down here, it props the door
    (gap-under ?gap - physobj ?o - physobj)                         ; ?gap is the gap between ?o and the floor
    (damaged-by ?o - physobj ?e - entity))                          ; using ?o at ?e (as a stopper, wedge, prop) damages ?o
  (:refine insertObjectIntoGap
    :effect (and (forall (?g - goal)
                   (when (or (holds-door-open ?i ?obstacle ?g)
                             (and (in-state ?i modified) (holds-when-wadded ?i ?obstacle ?g)))
                         (achieved ?g)))
                 (when (damaged-by ?i ?obstacle) (in-state ?i broken))))
  ; sliding ?under beneath the door = wedging it into the gap between the door and the floor
  (:refine putUnder
    :effect (and (forall (?gap - physobj ?g - goal)
                   (when (and (gap-under ?gap ?over)
                              (or (holds-door-open ?under ?gap ?g)
                                  (and (in-state ?under modified) (holds-when-wadded ?under ?gap ?g))))
                         (achieved ?g)))
                 (forall (?gap - physobj)
                   (when (and (gap-under ?gap ?over) (damaged-by ?under ?gap)) (in-state ?under broken)))))
  (:refine putdown
    :effect (and (forall (?e - entity ?g - goal)
                   (when (and (actor-at ?e) (props-door ?o ?e ?g)) (achieved ?g)))
                 (forall (?e - entity)
                   (when (and (actor-at ?e) (damaged-by ?o ?e)) (in-state ?o broken))))))
