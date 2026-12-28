; 1234: reattaching a belt buckle without the fire starter.
(define (extension belt-1234)
  (:predicates (loops ?l - physobj ?b - physobj) (binds-buckle ?w - physobj ?b - physobj ?g - goal) (sews ?t - physobj ?g - goal))
  (:refine wrapAround
    :effect (forall (?g - goal) (when (binds-buckle ?w ?o ?g) (achieved ?g))))
  (:refine useTool
    :effect (forall (?l - physobj ?b - physobj ?g - goal) (when (and (sews ?t ?g) (loops ?l ?b) (wrapped-around ?l ?b)) (achieved ?g)))))
