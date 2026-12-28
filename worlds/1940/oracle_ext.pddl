; 1940: taming an unreachable, too-cold air conditioner.
(define (extension ac-1940)
  (:predicates (deflector-when-folded ?d - physobj) (vent-goal ?a - physobj ?g - goal))
  (:refine climbOnObject
    :effect (forall (?x - physobj) (when (and (placed-at ?o ?x) (high ?x)) (actor-at ?x))))
  (:refine insertObjectIntoGap
    :effect (forall (?g - goal) (when (and (elevated) (deflector-when-folded ?i) (in-state ?i folded) (vent-goal ?obstacle ?g)) (achieved ?g)))))
