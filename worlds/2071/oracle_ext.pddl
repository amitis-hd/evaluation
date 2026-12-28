; 2071: a fishing line snagged on a high, distant branch.
(define (extension line-2071)
  (:predicates (ties-to ?w - physobj ?o - physobj) (lasso ?r - physobj) (filler ?p - physobj) (weighted ?b - physobj) (snagged ?r - physobj ?x - physobj) (line-goal ?x - physobj ?g - goal))
  (:refine wrapAround
    :effect (when (ties-to ?w ?o) (and (connected ?w ?o) (connected ?o ?w))))
  (:refine dab
    :effect (when (filler ?s) (weighted ?o)))
  (:refine throw
    :effect (forall (?r - physobj ?b - physobj ?x - physobj)
              (when (and (holding ?r) (lasso ?r) (connected ?r ?b) (weighted ?b) (actor-at ?x) (high ?x)) (snagged ?r ?x))))
  (:refine press
    :effect (and (forall (?x - physobj) (when (and (holding ?o) (snagged ?o ?x)) (not (high ?x))))
                 (forall (?g - goal) (when (and (line-goal ?o ?g) (not (high ?o))) (achieved ?g))))))
