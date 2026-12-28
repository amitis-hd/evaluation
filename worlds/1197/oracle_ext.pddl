; 1197: covering a roof leak beyond the ladder's reach.
(define (extension roof-1197)
  (:predicates (covers ?t - physobj ?x - physobj ?g - goal))
  (:refine climbOnObject
    :effect (forall (?x - physobj) (when (and (placed-at ?o ?x) (high ?x)) (actor-at ?x))))
  (:refine dab
    :effect (forall (?t - physobj ?g - goal) (when (and (elevated) (has-property ?o long) (connected ?o ?t) (covers ?t ?s ?g)) (achieved ?g)))))
