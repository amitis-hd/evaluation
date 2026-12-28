; 432: wind-blown trash in the garden.
(define (extension trash-432)
  (:predicates
    (bags ?c - physobj ?x - physobj ?g - goal)              ; ?x put on/in ?c can be carried off
    (bags-when-folded ?c - physobj ?x - physobj ?g - goal)) ; only once ?c is folded into a bag
  (:refine putOn
    :effect (forall (?g - goal)
              (when (or (bags ?bottom ?top ?g) (and (in-state ?bottom folded) (bags-when-folded ?bottom ?top ?g)))
                    (achieved ?g)))))
