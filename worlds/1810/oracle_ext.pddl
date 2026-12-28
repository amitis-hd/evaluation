; 1810: collecting drinkable water in the desert.
(define (extension water-1810)
  (:predicates (still-bag ?b - physobj) (ties ?r - physobj) (leafy ?s - physobj ?g - goal))
  (:refine wrapAround
    :effect (forall (?b - physobj ?g - goal)
              (when (and (ties ?w) (still-bag ?b) (wrapped-around ?b ?o) (in-state ?b twisted) (leafy ?o ?g)) (achieved ?g)))))
