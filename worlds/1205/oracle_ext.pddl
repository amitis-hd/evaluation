; 1205: a torn hammock, no sewing kit.
(define (extension hammock-1205)
  (:predicates (laces ?w - physobj ?x - physobj ?g - goal) (staples ?t - physobj ?p - physobj ?x - physobj ?g - goal))
  (:refine wrapAround
    :effect (forall (?g - goal) (when (and (laces ?w ?o ?g) (poked ?w ?o)) (achieved ?g))))
  (:refine useTool
    :effect (forall (?p - physobj ?x - physobj ?g - goal) (when (and (staples ?t ?p ?x ?g) (on ?p ?x)) (achieved ?g)))))
