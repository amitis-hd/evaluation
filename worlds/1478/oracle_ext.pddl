; 1478: storing stud earrings.
(define (extension studs-1478)
  (:predicates (holds-studs ?c - physobj ?e - physobj ?g - goal))
  (:refine poke
    :effect (forall (?g - goal) (when (holds-studs ?x ?t ?g) (achieved ?g)))))
