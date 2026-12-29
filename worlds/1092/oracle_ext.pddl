; 1092: a place to cut a long roll of wallpaper.
; putOn rule - side by side, not stacked
(define (extension cut-1092)
  (:predicates (cut-surface ?top - physobj ?a - physobj ?b - physobj ?g - goal))   ; on ?a pushed against ?b, a firm surface to cut on
  (:refine putOn
    :effect (forall (?o - physobj ?g - goal)
              (when (and (cut-surface ?top ?bottom ?o ?g) (placed-at ?o ?bottom)
                         (not (on ?o ?bottom)) (not (on ?bottom ?o))) (achieved ?g)))))
