; 1011: a small steady water flow from the top of a hill.
(define (extension flow-1011)
  (:predicates (pierces ?t - physobj) (drips-when-pierced ?o - physobj) (hilltop-of ?e - entity ?g - goal))
  (:refine putdown
    :effect (forall (?e - entity ?t - physobj ?g - goal)
              (when (and (actor-at ?e) (hilltop-of ?e ?g) (drips-when-pierced ?o) (poked ?t ?o) (pierces ?t)) (achieved ?g)))))
