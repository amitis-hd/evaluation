; 1578: pruning a high shrub without shears.
(define (extension prune-1578)
  (:predicates (lasso ?r - physobj) (snagged ?r - physobj ?x - physobj) (trim-goal ?x - physobj ?g - goal))
  (:refine throw
    :effect (forall (?r - physobj ?x - physobj) (when (and (holding ?r) (lasso ?r) (actor-at ?x) (high ?x)) (snagged ?r ?x))))
  (:refine press
    :effect (forall (?x - physobj) (when (and (holding ?o) (snagged ?o ?x)) (not (high ?x)))))
  (:refine dab
    :effect (forall (?g - goal) (when (and (has-property ?o sharp) (trim-goal ?s ?g) (not (high ?s))) (achieved ?g)))))
