; 1172: fixing a slack bike brake without a shop.
(define (extension brake-1172)
  (:predicates (tensions ?t - physobj ?c - physobj) (taut ?c - physobj) (tightens ?t - physobj ?c - physobj ?g - goal))
  (:refine retractArm
    :effect (forall (?t - physobj ?x - physobj) (when (and (hooked ?t ?x) (holding ?t) (tensions ?t ?x)) (taut ?x))))
  (:refine useTool
    :effect (forall (?c - physobj ?g - goal) (when (and (tightens ?t ?c ?g) (taut ?c)) (achieved ?g)))))
