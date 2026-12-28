; 1984: a sweater shelf from small crates.
(define (extension shelf-1984)
  (:predicates (fastener ?n - physobj) (striker ?h - physobj) (shelf-goal ?w - physobj ?b - physobj ?g - goal))
  (:refine useTool
    :effect (forall (?n - physobj ?w - physobj ?b - physobj ?g - goal)
              (when (and (striker ?t) (fastener ?n) (holding ?n) (poked ?n ?b) (on ?b ?w) (shelf-goal ?w ?b ?g)) (achieved ?g)))))
