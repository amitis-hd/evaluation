; 1124: testing a coin for magnetism without touching it with the magnet.
(define (extension coin-1124)
  (:predicates (test-goal ?x - physobj ?g - goal) (magnet-of ?m - physobj) (forfeit))
  (:refine dab
    :effect (and (forall (?x - physobj ?g - goal)
                   (when (and (magnet-of ?o) (on ?s ?x) (test-goal ?x ?g) (not (forfeit))) (achieved ?g)))
                 (forall (?g - goal) (when (and (magnet-of ?o) (test-goal ?s ?g)) (forfeit))))))
