; 1585: a propagation space for a long-rooted cutting.
(define (extension cut-1585)
  (:predicates (stretches ?b - physobj) (closes ?w - physobj) (prop-goal ?c - physobj ?g - goal))
  (:refine wrapAround
    :effect (forall (?c - physobj ?x - physobj ?g - goal)
              (when (and (closes ?w) (stretches ?o) (inside ?x ?o) (on ?c ?o) (prop-goal ?c ?g)) (achieved ?g)))))
