; 820: a makeshift spoon at a camp dinner.
(define (extension spoon-820)
  (:predicates (forms-spoon ?w - physobj ?frame - physobj ?g - goal))   ; stretched over ?frame bent into a loop, it makes a spoon bowl
  (:refine wrapAround
    :effect (forall (?g - goal) (when (and (forms-spoon ?w ?o ?g) (in-state ?o modified)) (achieved ?g)))))
