; 2045: fixing a broken backpack strap on the trail.
(define (extension strap-2045)
  (:predicates (fastener ?f - physobj) (strap-goal ?s - physobj ?g - goal))
  (:refine wrapAround
    :effect (forall (?g - goal) (when (and (fastener ?w) (strap-goal ?o ?g)) (achieved ?g)))))
