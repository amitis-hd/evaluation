; 2014: a stubborn drawer.
(define (extension drawer-2014)
  (:predicates (puller ?p - physobj) (drawer-goal ?h - physobj ?g - goal))
  (:refine insertObjectIntoGap
    :precondition (not (has-property ?i large)))
  (:refine retractArm
    :effect (forall (?t - physobj ?x - physobj ?g - goal)
              (when (and (hooked ?t ?x) (holding ?t) (puller ?t) (drawer-goal ?x ?g)) (achieved ?g)))))
