; 1874: a ball under a low, heavy console.
(define (extension ball-1874)
  (:predicates (fits-gap ?i - physobj ?g - physobj) (scratches ?i - physobj ?f - physobj))
  (:refine insertObjectIntoGap
    :precondition (fits-gap ?i ?obstacle)
    :effect (forall (?f - physobj) (when (scratches ?i ?f) (in-state ?f broken)))))
