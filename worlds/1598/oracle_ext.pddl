; 1598: making paint for a mural.
(define (extension paint-1598)
  (:predicates (pigment ?p - physobj) (binder ?b - physobj ?g - goal))
  (:refine pour
    :effect (forall (?g - goal) (when (and (pigment ?src) (binder ?dst ?g)) (achieved ?g)))))
