; 1581: tying up climbing roses without garden wire.
(define (extension roses-1581)
  (:predicates (stake ?s - physobj) (staked) (soft-tie ?w - physobj) (cuts-stem ?w - physobj) (tie-goal ?x - physobj ?g - goal))
  (:refine insertObjectIntoGap
    :effect (when (stake ?i) (staked)))
  (:refine wrapAround
    :effect (and (forall (?g - goal) (when (and (staked) (soft-tie ?w) (in-state ?w modified) (tie-goal ?o ?g)) (achieved ?g)))
                 (when (and (cuts-stem ?w) (has-property ?o fragile)) (in-state ?o broken)))))
