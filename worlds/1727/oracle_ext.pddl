; 1727: tricep dips without parallel bars.
(define (extension dips-1727)
  (:predicates (bench ?t - physobj ?g - goal))
  (:refine press
    :effect (forall (?g - goal) (when (bench ?o ?g) (achieved ?g))))
  (:refine putOn
    :effect (when (has-property ?bottom fragile) (in-state ?bottom broken))))
