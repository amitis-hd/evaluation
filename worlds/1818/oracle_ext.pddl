; 1818: a makeshift anchor in 12 ft of water with an 8 ft rope.
(define (extension anchor-1818)
  (:predicates (extends ?r - physobj ?t - physobj) (line-long ?r - physobj) (anchor-weight ?w - physobj ?g - goal))
  (:refine wrapAround
    :effect (and (when (and (extends ?w ?o) (in-state ?o twisted)) (line-long ?w))
                 (forall (?g - goal) (when (and (line-long ?w) (anchor-weight ?o ?g)) (achieved ?g))))))
