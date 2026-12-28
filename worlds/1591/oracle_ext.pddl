; 1591: training a vine along a path with no trellis.
(define (extension vine-1591)
  (:predicates (trellis ?o - physobj) (ties ?w - physobj) (train-site ?p - physobj ?g - goal))
  (:refine wrapAround
    :effect (forall (?p - physobj ?g - goal) (when (and (ties ?w) (trellis ?o) (placed-at ?o ?p) (train-site ?p ?g)) (achieved ?g)))))
