; 1076: a leak high in the tent roof.
(define (extension tent-1076)
  (:predicates (covers ?o - physobj ?x - physobj ?g - goal))   ; thrown over ?x, it keeps the rain off it
  (:refine throw
    :effect (forall (?o - physobj ?x - physobj ?g - goal)
              (when (and (holding ?o) (actor-at ?x) (covers ?o ?x ?g)) (achieved ?g)))))
