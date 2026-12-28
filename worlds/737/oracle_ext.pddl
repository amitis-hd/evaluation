; 737: getting out of a pool with a broken ladder.
(define (extension exit-737)
  (:predicates
    (water-source ?s - physobj)
    (sinks-when-filled ?o - physobj)                 ; filled with water, it sits steady on the pool floor
    (step-for ?o - physobj ?w - physobj ?g - goal))  ; steady against ?w, it is a step out
  (:refine dab
    :effect (when (and (water-source ?s) (sinks-when-filled ?o)) (in-state ?o steadied)))
  (:refine climbOnObject
    :effect (forall (?w - physobj ?g - goal)
              (when (and (step-for ?o ?w ?g) (placed-at ?o ?w) (in-state ?o steadied)) (achieved ?g)))))
