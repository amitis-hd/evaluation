; 1792: a tiny floating fountain.
(define (extension fountain-1792)
  (:predicates (float ?f - physobj) (pump-of ?p - physobj) (pond-site ?x - physobj ?g - goal))
  (:refine putdown
    :effect (forall (?p - physobj ?x - physobj ?g - goal)
              (when (and (float ?o) (pump-of ?p) (on ?p ?o) (actor-at ?x) (pond-site ?x ?g)) (achieved ?g)))))
