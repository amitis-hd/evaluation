; 1258: displaying a helium balloon so it does not float away.
(define (extension balloon-1258)
  (:predicates (floats ?o - physobj) (ties-to ?w - physobj ?o - physobj) (anchor ?a - physobj) (anchored ?o - physobj) (show-goal ?o - physobj ?g - goal))
  (:refine wrapAround
    :effect (and (when (ties-to ?w ?o) (and (connected ?w ?o) (connected ?o ?w)))
                 (forall (?b - physobj) (when (and (anchor ?o) (ties-to ?w ?b) (wrapped-around ?w ?b) (floats ?b)) (anchored ?b)))))
  (:refine putdown
    :effect (and (when (and (floats ?o) (not (anchored ?o))) (and (high ?o) (out-of-reach ?o)))
                 (forall (?g - goal) (when (and (anchored ?o) (show-goal ?o ?g)) (achieved ?g)))))
  (:refine throw
    :effect (forall (?o - physobj) (when (and (holding ?o) (floats ?o) (not (anchored ?o))) (and (high ?o) (out-of-reach ?o))))))
