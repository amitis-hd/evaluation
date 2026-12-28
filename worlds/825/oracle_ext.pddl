; 825: squeezing lemons over seafood without a squeezer.
(define (extension lemon-825)
  (:predicates (juices ?l - physobj ?x - physobj ?g - goal))   ; pierced and squeezed over ?x, it gives its juice
  (:refine press
    :effect (forall (?x - physobj ?t - physobj ?g - goal)
              (when (and (juices ?o ?x ?g) (poked ?t ?o) (or (actor-at ?x) (exists (?e - entity) (and (actor-at ?e) (placed-at ?x ?e)))))
                    (achieved ?g)))))
