; 1723: a homemade wall ball.
(define (extension ball-1723)
  (:predicates (filler ?s - physobj) (core ?b - physobj) (filled ?b - physobj) (loaded ?x - physobj) (packing ?p - physobj) (ball-goal ?x - physobj ?g - goal))
  (:refine pour
    :effect (when (and (filler ?src) (core ?dst)) (filled ?dst)))
  (:refine insertObjectIntoGap
    :effect (and (when (filled ?i) (loaded ?obstacle))
                 (forall (?g - goal) (when (and (packing ?i) (loaded ?obstacle) (ball-goal ?obstacle ?g)) (achieved ?g))))))
