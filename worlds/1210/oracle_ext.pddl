; 1210: patching a trampoline safety net.
(define (extension net-1210)
  (:predicates (weaves ?w - physobj ?n - physobj) (fine-mesh ?n - physobj) (fastens ?w - physobj) (net-goal ?x - physobj ?g - goal))
  (:refine wrapAround
    :effect (and (when (weaves ?w ?o) (fine-mesh ?o))
                 (forall (?x - physobj ?g - goal)
                   (when (and (fastens ?w) (fine-mesh ?o) (on ?o ?x) (net-goal ?x ?g)) (achieved ?g))))))
