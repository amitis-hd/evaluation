; 1971: refilling grinders without a funnel.
(define (extension funnel-1971)
  (:predicates (funnel-when-cut ?f - physobj) (needs-cutting ?o - physobj) (funnel-in ?g - physobj) (fill-goal ?c - physobj ?g - goal))
  (:refine modifyForm
    :precondition (or (not (needs-cutting ?o)) (exists (?s - physobj) (and (holding ?s) (has-property ?s sharp)))))
  (:refine insertObjectIntoGap
    :effect (when (and (funnel-when-cut ?i) (in-state ?i modified)) (funnel-in ?obstacle)))
  (:refine pour
    :effect (forall (?g - goal) (when (and (funnel-in ?dst) (has-property ?src granular) (fill-goal ?dst ?g)) (achieved ?g)))))
