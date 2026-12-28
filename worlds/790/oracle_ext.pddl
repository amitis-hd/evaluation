; 790: propping open a spring-loaded, high-tension pool gate.
(define (extension gate-790)
  (:predicates
    (props-open ?o - physobj ?gate - physobj)     ; set down in the open gate, it is heavy enough to hold it
    (propped ?gate - physobj))
  (:refine putdown
    :effect (forall (?gate - physobj)
              (when (and (props-open ?o ?gate) (actor-at ?gate) (in-state ?gate opened)) (propped ?gate)))))
