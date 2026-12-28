; 2110: filming hands-free without a tripod.
(define (extension film-2110)
  (:predicates (mount ?m - physobj) (camera ?c - physobj) (mounted ?c - physobj) (film-goal ?c - physobj ?g - goal))
  (:refine putdown
    :effect (forall (?m - physobj) (when (and (camera ?o) (mount ?m) (connected ?o ?m)) (mounted ?o))))
  (:refine putOn
    :effect (when (and (has-property ?bottom wobbly) (has-property ?top fragile)) (in-state ?top broken)))
  (:refine press
    :effect (forall (?g - goal) (when (and (mounted ?o) (film-goal ?o ?g)) (achieved ?g)))))
