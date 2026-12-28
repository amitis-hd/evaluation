; 1816: steering after the tiller snaps.
(define (extension rudder-1816)
  (:predicates (tiller ?t - physobj) (steer-goal ?s - physobj ?g - goal))
  (:refine insertObjectIntoGap
    :effect (forall (?g - goal) (when (and (tiller ?i) (steer-goal ?obstacle ?g)) (achieved ?g)))))
