; 949: crossing a shallow pool with sharp rocks on its bottom.
(define (extension cross-949)
  (:predicates
    (beyond ?e - entity)                                         ; reached only by crossing the pool
    (path-pair ?a - physobj ?b - physobj ?e - entity)           ; laid together in ?e, they pad a path across it
    (padded ?e - entity))
  (:refine putdown
    :effect (forall (?e - entity ?p - physobj)
              (when (and (actor-at ?e) (path-pair ?o ?p ?e) (placed-at ?p ?e)) (padded ?e))))
  (:refine moveTo
    :precondition (or (not (beyond ?e)) (exists (?x - entity) (padded ?x)))))
