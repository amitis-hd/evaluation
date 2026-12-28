; 885: a sundial with no sharp object for the gnomon.
(define (extension sundial-885)
  (:predicates
    (gnomon ?t - physobj ?dial - physobj ?g - goal))   ; pushed through ?dial, it stands upright and casts the shadow
  (:refine poke
    :effect (forall (?g - goal) (when (gnomon ?t ?x ?g) (achieved ?g)))))
