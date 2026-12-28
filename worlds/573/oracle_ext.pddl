; 573: cleaning a packed guinea-pig cage without a dust pan.
(define (extension cage-573)
  (:predicates
    (scrapes ?t - physobj ?x - physobj ?g - goal)   ; dabbed at ?x, ?t scrapes it loose
    (pan-when-modified ?p - physobj))               ; cut open and flattened, it works as a dust pan
  (:refine dab
    :effect (forall (?p - physobj ?g - goal)
              (when (and (scrapes ?o ?s ?g) (holding ?p) (pan-when-modified ?p) (in-state ?p modified)) (achieved ?g)))))
