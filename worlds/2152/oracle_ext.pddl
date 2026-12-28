; 2152: a stand-in headlight.
(define (extension head-2152)
  (:predicates (lamp ?l - physobj) (strap ?s - physobj) (light-goal ?h - physobj ?g - goal))
  (:refine insertObjectIntoGap
    :precondition (not (has-property ?i large)))
  (:refine wrapAround
    :effect (forall (?l - physobj ?g - goal)
              (when (and (strap ?w) (lamp ?l) (inserted ?l ?o) (in-state ?l used) (light-goal ?o ?g)) (achieved ?g)))))
