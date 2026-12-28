; 1522: a temporary school bell.
(define (extension bell-1522)
  (:predicates (loud ?t - physobj) (hall-site ?e - entity ?g - goal))
  (:refine useTool
    :effect (forall (?e - entity ?g - goal) (when (and (loud ?t) (actor-at ?e) (hall-site ?e ?g)) (achieved ?g)))))
