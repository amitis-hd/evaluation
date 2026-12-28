; 1825: a snow maze made with footprints only.
(define (extension maze-1825)
  (:predicates (stylus ?p - physobj) (outlined ?s - physobj) (maze-goal ?s - physobj ?g - goal))
  (:refine dab
    :effect (when (stylus ?o) (outlined ?s)))
  (:refine walk
    :effect (forall (?s - physobj ?g - goal) (when (and (outlined ?s) (maze-goal ?s ?g)) (achieved ?g)))))
