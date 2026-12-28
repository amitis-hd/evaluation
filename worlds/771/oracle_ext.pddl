; 771: reheating takeout food on a warm car engine.
(define (extension reheat-771)
  (:predicates
    (wraps-safely ?w - physobj ?x - physobj)   ; folded double, it holds ?x without tearing
    (warms ?h - physobj ?x - physobj ?g - goal))
  (:refine putOn
    :effect (forall (?w - physobj ?g - goal)
              (when (and (warms ?bottom ?top ?g) (wraps-safely ?w ?top) (wrapped-around ?w ?top) (in-state ?w folded))
                    (achieved ?g)))))
