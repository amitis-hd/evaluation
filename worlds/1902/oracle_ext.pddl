; 1902: cracking an egg one-handed.
(define (extension egg-1902)
  (:predicates (rap-edge ?e - physobj) (cracked ?x - physobj) (egg-goal ?x - physobj ?g - goal))
  (:refine dab
    :effect (when (rap-edge ?s) (cracked ?o)))
  (:refine press
    :effect (forall (?g - goal) (when (and (cracked ?o) (egg-goal ?o ?g)) (achieved ?g)))))
