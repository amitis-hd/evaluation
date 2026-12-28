; 1353: a makeshift backboard behind the rim.
(define (extension board-1353)
  (:predicates (ties-to ?w - physobj ?o - physobj) (hoists ?o - physobj) (board-candidate ?p - physobj) (slung ?p - physobj) (rim-site ?x - physobj ?g - goal))
  (:refine throw
    :effect (forall (?o - physobj ?p - physobj ?x - physobj ?g - goal)
              (when (and (holding ?o) (hoists ?o) (connected ?o ?p) (board-candidate ?p) (actor-at ?x) (rim-site ?x ?g)) (slung ?p))))
  (:refine wrapAround
    :effect (and (when (ties-to ?w ?o) (and (connected ?w ?o) (connected ?o ?w)))
                 (forall (?p - physobj ?g - goal) (when (and (slung ?p) (rim-site ?o ?g)) (achieved ?g))))))
