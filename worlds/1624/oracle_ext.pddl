; 1624: keeping rain out of a holed tent.
(define (extension tent-1624)
  (:predicates (covers ?o - physobj ?x - physobj ?g - goal))
  (:refine throw
    :effect (forall (?o - physobj ?x - physobj ?g - goal)
              (when (and (holding ?o) (actor-at ?x) (covers ?o ?x ?g)) (achieved ?g)))))
