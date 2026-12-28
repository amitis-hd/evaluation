; 2166: anchoring a tent in wet sand.
(define (extension pegs-2166)
  (:predicates (fill ?s - physobj) (deadman ?b - physobj) (filled ?b - physobj) (guy ?l - physobj) (anchor-goal ?g - goal))
  (:refine insertObjectIntoGap
    :effect (when (has-property ?i fragile) (in-state ?i broken)))
  (:refine dab
    :effect (when (and (deadman ?o) (fill ?s)) (filled ?o)))
  (:refine wrapAround
    :effect (forall (?g - goal) (when (and (guy ?w) (deadman ?o) (filled ?o) (anchor-goal ?g)) (achieved ?g)))))
