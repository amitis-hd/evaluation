; 2150: a loose thread on a cashmere sweater.
(define (extension sweater-2150)
  (:predicates (latch-when-modified ?h - physobj) (thread-goal ?t - physobj ?g - goal))
  (:refine hook
    :precondition (or (not (exists (?g - goal) (thread-goal ?target ?g)))
                      (and (latch-when-modified ?mech) (in-state ?mech modified) (exists (?k - physobj) (and (poked ?mech ?k) (has-property ?k soft))))))
  (:refine retractArm
    :effect (forall (?t - physobj ?x - physobj ?g - goal) (when (and (hooked ?t ?x) (thread-goal ?x ?g)) (achieved ?g)))))
