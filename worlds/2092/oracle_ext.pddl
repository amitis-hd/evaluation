; 2092: pruning tall growth without a ladder or long pruner.
(define (extension lav-2092)
  (:predicates (prune-goal ?x - physobj ?g - goal))
  (:refine hook
    :precondition (or (not (high ?target)) (has-property ?mech hook-shaped)))
  (:refine sweep
    :replace-effect (and))
  (:refine useTool
    :effect (forall (?x - physobj ?g - goal)
              (when (and (has-property ?t sharp) (prune-goal ?x ?g) (not (high ?x)) (actor-at ?x)) (achieved ?g)))))
