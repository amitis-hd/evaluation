; 722: a makeshift hair tie.
(define (extension hair-722)
  (:predicates (ties-hair ?w - physobj ?h - physobj ?g - goal))   ; once torn into a strip, wrapped round ?h it holds it up
  (:refine wrapAround
    :effect (forall (?g - goal) (when (and (ties-hair ?w ?o ?g) (in-state ?w modified)) (achieved ?g)))))
