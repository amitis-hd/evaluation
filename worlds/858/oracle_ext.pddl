; 858: packing heavy dumbbells without a sturdy box.
(define (extension dumbbells-858)
  (:predicates
    (cushion-roll ?m - physobj ?x - physobj)      ; rolled round ?x, it holds it snugly
    (binds ?w - physobj)
    (pack-goal ?x - physobj ?g - goal))
  (:refine wrapAround
    :effect (forall (?m - physobj ?g - goal)
              (when (and (binds ?w) (cushion-roll ?m ?o) (wrapped-around ?m ?o) (pack-goal ?o ?g)) (achieved ?g)))))
