; 1980: storing gloves and hats in a small closet.
(define (extension closet-1980)
  (:predicates (line ?l - physobj) (clip ?c - physobj) (strung ?x - physobj) (clipped ?a - physobj) (stores ?a - physobj) (store-goal ?x - physobj ?g - goal))
  (:refine wrapAround
    :effect (when (and (line ?w) (exists (?g - goal) (store-goal ?o ?g))) (strung ?o)))
  (:refine dab
    :effect (and (when (clip ?o) (clipped ?s))
                 (forall (?x - physobj ?g - goal) (when (and (clip ?o) (stores ?s) (strung ?x) (store-goal ?x ?g)) (achieved ?g))))))
