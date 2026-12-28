; 1007: making a splash at a set point in the pool without going in.
(define (extension splash-1007)
  (:predicates
    (throwable-far ?o - physobj)        ; light enough to throw out to the point, heavy enough to splash
    (poolside ?e - entity)
    (splash-goal ?g - goal))
  (:refine throw
    :effect (forall (?o - physobj ?e - entity ?g - goal)
              (when (and (holding ?o) (throwable-far ?o) (actor-at ?e) (poolside ?e) (splash-goal ?g)) (achieved ?g)))))
