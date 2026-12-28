; 993: keeping a large ice sculpture cold.
(define (extension ice-993)
  (:predicates
    (reflects ?w - physobj)
    (insulates ?w - physobj)
    (cold-goal ?x - physobj ?g - goal))
  (:refine wrapAround
    :effect (forall (?f - physobj ?g - goal)
              (when (and (cold-goal ?o ?g) (wrapped-around ?f ?o)
                         (or (and (insulates ?w) (reflects ?f)) (and (reflects ?w) (insulates ?f))))
                    (achieved ?g)))))
