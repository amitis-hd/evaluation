; 2168: a lean-to shelter with no ties.
(define (extension shelter-2168)
  (:predicates (cutter ?c - physobj) (cut ?b - physobj) (lean-to ?t - physobj ?g - goal))
  (:refine useTool
    :effect (forall (?b - physobj) (when (and (cutter ?t) (has-property ?b long) (or (actor-at ?b) (exists (?e - entity) (and (actor-at ?e) (placed-at ?b ?e))))) (cut ?b))))
  (:refine pickup
    :precondition (or (not (has-property ?o long)) (cut ?o)))
  (:refine putOn
    :effect (forall (?g - goal) (when (and (cut ?top) (lean-to ?bottom ?g)) (achieved ?g)))))
