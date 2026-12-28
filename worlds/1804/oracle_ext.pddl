; 1804: an emergency shelter in a sandstorm.
(define (extension shelter-1804)
  (:predicates (cover ?b - physobj) (weight ?r - physobj) (covered ?x - physobj) (shelter-site ?x - physobj ?g - goal))
  (:refine putdown
    :effect (forall (?x - physobj ?g - goal)
              (when (and (actor-at ?x) (shelter-site ?x ?g))
                    (and (when (and (cover ?o) (dug-at ?x)) (covered ?x))
                         (when (and (weight ?o) (covered ?x)) (achieved ?g)))))))
