; 1253: sealing a small hole in a ceramic vase.
(define (extension leak-1253)
  (:predicates (wax ?c - physobj) (melts ?t - physobj) (seal-goal ?h - physobj ?g - goal))
  (:refine useTool
    :effect (forall (?c - physobj ?h - physobj ?g - goal)
              (when (and (melts ?t) (wax ?c) (dabbed ?c ?h) (seal-goal ?h ?g)) (achieved ?g)))))
