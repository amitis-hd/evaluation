; 640: a makeshift ladle.
(define (extension ladle-640)
  (:predicates
    (ladle-pair ?bowl - physobj ?handle - physobj ?g - goal)   ; joined, they make a ladle
    (strong-wrap ?f - physobj))                                ; holds them together, once folded into a thick strip
  (:refine connectTwoObjects
    :effect (forall (?g - goal)
              (when (and (or (ladle-pair ?a ?b ?g) (ladle-pair ?b ?a ?g))
                         (exists (?f - physobj) (and (strong-wrap ?f) (in-state ?f folded))))
                    (achieved ?g)))))
