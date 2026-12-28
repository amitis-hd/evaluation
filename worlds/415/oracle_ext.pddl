; 415: a root-bound plant, no larger pot; it needs drainage.
(define (extension plant-415)
  (:predicates (repots-into ?p - physobj ?c - physobj ?g - goal))   ; roomy and draining: the plant grows on in it
  (:refine putOn
    :effect (forall (?g - goal) (when (repots-into ?top ?bottom ?g) (achieved ?g)))))
