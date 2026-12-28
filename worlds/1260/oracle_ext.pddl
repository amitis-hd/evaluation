; 1260: mending a pillow with a needle and no thread.
(define (extension pillow-1260)
  (:predicates (threads ?w - physobj ?n - physobj) (threaded ?n - physobj) (mends ?t - physobj ?x - physobj ?g - goal))
  (:refine wrapAround
    :effect (when (threads ?w ?o) (threaded ?o)))
  (:refine useTool
    :effect (forall (?x - physobj ?g - goal)
              (when (and (threaded ?t) (mends ?t ?x ?g)
                         (or (actor-at ?x) (exists (?e - entity) (and (actor-at ?e) (placed-at ?x ?e))))) (achieved ?g)))))
