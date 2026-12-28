; 1207: a bent umbrella pole, no tools.
(define (extension umb-1207)
  (:predicates (splints ?a - physobj ?b - physobj ?g - goal))
  (:refine connectTwoObjects
    :effect (forall (?g - goal) (when (and (splints ?a ?b ?g) (in-state ?a modified)) (achieved ?g)))))
