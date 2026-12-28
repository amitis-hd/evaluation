; 1753: moving a heavy potted plant to the car without a dolly.
(define (extension plant-1753)
  (:predicates (drags ?b - physobj ?x - physobj))
  (:refine moveTo
    :effect (forall (?b - physobj ?x - physobj ?f - entity)
              (when (and (holding ?b) (drags ?b ?x) (wrapped-around ?b ?x) (placed-at ?x ?f) (not (= ?f ?e)))
                    (and (not (placed-at ?x ?f)) (placed-at ?x ?e))))))
