; 1742: securing a rolled rug without straps.
(define (extension rug-1742)
  (:predicates (rolled ?r - physobj) (binds ?w - physobj ?o - physobj ?g - goal))
  (:refine press
    :effect (when (has-property ?o large) (rolled ?o)))
  (:refine wrapAround
    :effect (and (forall (?g - goal) (when (and (binds ?w ?o ?g) (rolled ?o)) (achieved ?g)))
                 (when (has-property ?w weak) (and (in-state ?w used)))
                 (when (and (has-property ?w weak) (has-property ?w flexible)) (in-state ?w broken)))))
