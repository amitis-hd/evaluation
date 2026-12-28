; 1691: mincing garlic without a press.
(define (extension garlic-1691)
  (:predicates (crusher ?t - physobj) (surface ?s - physobj) (garlic-goal ?x - physobj ?g - goal))
  (:refine dab
    :effect (and (forall (?b - physobj ?g - goal)
                   (when (and (crusher ?o) (garlic-goal ?s ?g) (on ?s ?b) (surface ?b)) (achieved ?g)))
                 (forall (?b - physobj) (when (and (has-property ?o heavy) (on ?s ?b) (has-property ?b fragile)) (in-state ?b broken)))
                 (when (in-state ?o broken) (in-state ?s broken)))))
