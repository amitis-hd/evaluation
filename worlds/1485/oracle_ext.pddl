; 1485: curling hair without rollers.
(define (extension curls-1485)
  (:predicates (dampens ?o - physobj) (damp ?h - physobj) (weighed ?h - physobj) (roller ?r - physobj ?h - physobj ?g - goal))
  (:refine dab
    :effect (and (when (dampens ?o) (damp ?s)) (when (has-property ?o heavy) (weighed ?s))))
  (:refine wrapAround
    :effect (forall (?r - physobj ?g - goal) (when (and (roller ?w ?o ?g) (damp ?o) (not (weighed ?o))) (achieved ?g)))))
