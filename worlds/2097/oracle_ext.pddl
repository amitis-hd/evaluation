; 2097: marking new petunias without plant tags.
(define (extension tags-2097)
  (:predicates (flag ?f - physobj) (stake ?s - physobj) (flagged ?s - physobj) (mark-goal ?b - physobj ?g - goal))
  (:refine wrapAround
    :effect (when (and (flag ?w) (stake ?o)) (flagged ?o)))
  (:refine insertObjectIntoGap
    :effect (forall (?g - goal) (when (and (flagged ?i) (mark-goal ?obstacle ?g)) (achieved ?g)))))
