; 1992: a temporary chalk holder.
(define (extension chalk-1992)
  (:predicates (sleeve ?t - physobj) (chalk-of ?c - physobj) (sleeved ?c - physobj) (write-goal ?b - physobj ?g - goal))
  (:refine wrapAround
    :effect (when (sleeve ?w) (sleeved ?o)))
  (:refine dab
    :effect (forall (?g - goal) (when (and (sleeved ?o) (chalk-of ?o) (write-goal ?s ?g)) (achieved ?g)))))
