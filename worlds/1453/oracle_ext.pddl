; 1453: storing used cooking oil.
(define (extension oil-1453)
  (:predicates (store-goal ?c - physobj ?g - goal))
  (:refine wrapAround
    :effect (forall (?x - physobj ?g - goal)
              (when (and (store-goal ?o ?g) (in-state ?o opened) (inside ?x ?o) (has-property ?x liquid)) (achieved ?g)))))
