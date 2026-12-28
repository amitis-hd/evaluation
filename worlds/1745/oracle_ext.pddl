; 1745: packing vintage wine so the bottles cannot touch.
(define (extension wine-1745)
  (:predicates (pads-when-folded ?t - physobj ?b - physobj) (padded ?b - physobj) (pack-goal ?c - physobj ?g - goal))
  (:refine wrapAround
    :effect (when (and (pads-when-folded ?w ?o) (in-state ?w folded)) (padded ?o)))
  (:refine putOn
    :effect (forall (?g - goal) (when (and (padded ?top) (pack-goal ?bottom ?g)) (achieved ?g)))))
