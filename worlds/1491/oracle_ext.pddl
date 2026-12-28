; 1491: a homemade hair mask.
(define (extension mask-1491)
  (:predicates (mask-base ?o - physobj) (mash-base ?o - physobj) (mask-goal ?h - physobj ?g - goal))
  (:refine dab
    :effect (forall (?g - goal)
              (when (and (mask-goal ?s ?g) (or (mask-base ?o) (and (mash-base ?o) (in-state ?o pressed)))) (achieved ?g)))))
