; 1645: cleaning a carburetor without carb cleaner. It is off the car.
(define (extension carb-1645)
  (:predicates (solvent ?s - physobj) (soak-bath ?b - physobj) (soaked ?c - physobj) (pick ?p - physobj) (carb-goal ?c - physobj ?g - goal))
  (:refine putOn
    :effect (forall (?s - physobj) (when (and (soak-bath ?bottom) (solvent ?s) (inside ?s ?bottom)) (soaked ?top))))
  (:refine poke
    :effect (forall (?g - goal) (when (and (pick ?t) (soaked ?x) (carb-goal ?x ?g)) (achieved ?g)))))
