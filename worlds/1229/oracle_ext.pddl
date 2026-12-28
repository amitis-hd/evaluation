; 1229: a crack too wide for silicone alone.
(define (extension vase-1229)
  (:predicates (filler ?o - physobj) (packed ?c - physobj) (seal-goal ?c - physobj ?g - goal))
  (:refine insertObjectIntoGap
    :effect (when (and (filler ?i) (in-state ?i modified)) (packed ?obstacle)))
  (:refine dab
    :effect (forall (?g - goal) (when (and (has-property ?o sticky) (packed ?s) (seal-goal ?s ?g)) (achieved ?g)))))
