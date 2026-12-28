; 1898: staking a sunflower without stakes.
(define (extension sun-1898)
  (:predicates (stake-when-buried ?s - physobj) (staked) (tie-when-twisted ?w - physobj) (support-goal ?p - physobj ?g - goal))
  (:refine insertObjectIntoGap
    :effect (when (stake-when-buried ?i) (staked)))
  (:refine wrapAround
    :effect (forall (?g - goal) (when (and (staked) (tie-when-twisted ?w) (in-state ?w twisted) (support-goal ?o ?g)) (achieved ?g)))))
