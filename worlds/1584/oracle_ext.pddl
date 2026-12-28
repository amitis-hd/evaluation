; 1584: keeping young plants moist with a punctured hose.
(define (extension drought-1584)
  (:predicates (water-source ?w - physobj) (reservoir ?r - physobj) (charged ?r - physobj) (moist-goal ?x - physobj ?g - goal))
  (:refine pour
    :effect (when (and (water-source ?src) (reservoir ?dst)) (charged ?dst)))
  (:refine putOn
    :effect (forall (?g - goal) (when (and (charged ?top) (moist-goal ?bottom ?g)) (achieved ?g)))))
