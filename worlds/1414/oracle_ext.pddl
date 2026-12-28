; 1414: a bag holder for a beach clean-up.
(define (extension bag-1414)
  (:predicates (holds-open ?b - physobj ?r - physobj ?g - goal))
  (:refine wrapAround
    :effect (forall (?g - goal) (when (holds-open ?w ?o ?g) (achieved ?g)))))
