; 1610: turning a stripped screw without a screwdriver.
(define (extension screw-1610)
  (:predicates (grip-pad ?b - physobj) (driver ?d - physobj) (screw-goal ?s - physobj ?g - goal))
  (:refine twist
    :effect (forall (?b - physobj ?s - physobj ?g - goal)
              (when (and (driver ?o) (grip-pad ?b) (on ?b ?s) (actor-at ?s) (screw-goal ?s ?g)) (achieved ?g)))))
