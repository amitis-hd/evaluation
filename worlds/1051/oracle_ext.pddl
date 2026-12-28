; 1051: a makeshift magnifying glass.
(define (extension lens-1051)
  (:predicates (lens-when-modified ?o - physobj ?w - physobj ?g - goal))   ; bent into a tiny loop and dipped, it holds a lens-shaped drop
  (:refine dab
    :effect (forall (?g - goal) (when (and (lens-when-modified ?o ?s ?g) (in-state ?o modified)) (achieved ?g)))))
