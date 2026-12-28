; 630: coring an apple without a corer.
(define (extension core-630)
  (:predicates (cores ?t - physobj ?x - physobj ?g - goal))   ; pushed through ?x, it takes out the core
  (:refine poke
    :effect (forall (?g - goal) (when (cores ?t ?x ?g) (achieved ?g)))))
