; 856: packing a broken fishing pole without a long enough box.
(define (extension pole-856)
  (:predicates
    (splint-pair ?a - physobj ?b - physobj)      ; joined end to end, they make a splint as long as the pole
    (long-splint ?x - physobj)
    (pole-goal ?p - physobj ?g - goal))
  (:refine connectTwoObjects
    :effect (and (when (splint-pair ?a ?b) (and (long-splint ?a) (long-splint ?b)))
                 (forall (?g - goal)
                   (when (or (and (pole-goal ?a ?g) (long-splint ?b)) (and (pole-goal ?b ?g) (long-splint ?a))) (achieved ?g))))))
