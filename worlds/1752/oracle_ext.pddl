; 1752: packing china dolls without foam peanuts.
(define (extension dolls-1752)
  (:predicates (soft-wrap ?w - physobj ?d - physobj) (scratches ?w - physobj ?d - physobj) (wrapped ?d - physobj) (padding ?p - physobj)
               (pack-goal ?b - physobj ?d - physobj ?g - goal))
  (:refine wrapAround
    :effect (and (when (soft-wrap ?w ?o) (wrapped ?o)) (when (scratches ?w ?o) (in-state ?o broken))))
  (:refine putOn
    :effect (forall (?d - physobj ?g - goal)
              (when (and (padding ?top) (pack-goal ?bottom ?d ?g) (wrapped ?d) (on ?d ?bottom)) (achieved ?g)))))
