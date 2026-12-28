; 1093: compacting garbage without a compactor.
(define (extension trash-1093)
  (:predicates (compacts ?w - physobj ?x - physobj ?g - goal) (hand-compacts ?x - physobj ?g - goal) (protects ?p - physobj))
  (:refine putOn
    :effect (and (forall (?g - goal) (when (compacts ?top ?bottom ?g) (achieved ?g)))
                 (when (and (has-property ?top heavy) (has-property ?bottom weak)) (in-state ?bottom broken))))
  (:refine press
    :effect (forall (?p - physobj ?g - goal)
              (when (and (hand-compacts ?o ?g) (holding ?p) (protects ?p)) (achieved ?g)))))
