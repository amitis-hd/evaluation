; 1894: pruning roses with holed gloves.
(define (extension prune-1894)
  (:predicates (guard ?g - physobj) (gripped ?r - physobj) (cutter ?c - physobj) (prune-goal ?r - physobj ?g - goal))
  (:refine dab
    :effect (when (guard ?o) (gripped ?s)))
  (:refine useTool
    :effect (forall (?r - physobj ?g - goal) (when (and (cutter ?t) (gripped ?r) (prune-goal ?r ?g)) (achieved ?g)))))
