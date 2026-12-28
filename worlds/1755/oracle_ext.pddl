; 1755: lighting a dark garage.
(define (extension light-1755)
  (:predicates (reflector-when-modified ?r - physobj) (light-source ?l - physobj) (light-goal ?g - goal))
  (:refine useTool
    :effect (forall (?r - physobj ?g - goal)
              (when (and (light-source ?t) (holding ?r) (reflector-when-modified ?r) (in-state ?r modified) (light-goal ?g)) (achieved ?g)))))
