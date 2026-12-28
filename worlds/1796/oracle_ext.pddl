; 1796: cooling a six-pack without a cooler.
(define (extension soda-1796)
  (:predicates (chill ?i - physobj) (insulates ?t - physobj) (cool-goal ?s - physobj ?g - goal))
  (:refine wrapAround
    :effect (forall (?i - physobj ?g - goal) (when (and (insulates ?w) (chill ?i) (on ?i ?o) (cool-goal ?o ?g)) (achieved ?g)))))
