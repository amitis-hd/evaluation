; 1725: a makeshift jump rope.
(define (extension rope-1725)
  (:predicates (joins ?a - physobj ?b - physobj ?g - goal))
  (:refine wrapAround
    :effect (forall (?g - goal) (when (joins ?w ?o ?g) (achieved ?g)))))
