; 1737: lighting the speaker in a blacked-out hall.
(define (extension light-1737)
  (:predicates (spotlight ?f - physobj) (stand ?s - physobj) (light-goal ?g - goal))
  (:refine useTool
    :effect (forall (?s - physobj ?g - goal) (when (and (spotlight ?t) (stand ?s) (connected ?t ?s) (light-goal ?g)) (achieved ?g)))))
