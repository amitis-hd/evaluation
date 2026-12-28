; 947: keeping a phone dry under a dripping cave ceiling.
(define (extension phone-947)
  (:predicates (keeps-dry-when-twisted ?b - physobj ?p - physobj ?g - goal))   ; once its holed corner is twisted shut
  (:refine putOn
    :effect (forall (?g - goal)
              (when (and (keeps-dry-when-twisted ?bottom ?top ?g) (in-state ?bottom twisted)) (achieved ?g)))))
