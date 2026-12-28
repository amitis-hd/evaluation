; 828: a makeshift scoop for a sundae.
(define (extension scoop-828)
  (:predicates (scoops-when-modified ?t - physobj ?g - goal))   ; once its end is cut into a scoop
  (:refine useTool
    :effect (forall (?g - goal) (when (and (scoops-when-modified ?t ?g) (in-state ?t modified)) (achieved ?g)))))
