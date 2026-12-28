; 1793: watering a terrace garden with low water pressure.
(define (extension irrigate-1793)
  (:predicates (drip-line ?h - physobj) (bed-site ?x - physobj ?g - goal))
  (:refine putdown
    :effect (forall (?x - physobj ?g - goal) (when (and (drip-line ?o) (actor-at ?x) (bed-site ?x ?g)) (achieved ?g)))))
