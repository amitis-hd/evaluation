; 2013: push-starting a ceiling fan that will not start.
(define (extension fan-2013)
  (:predicates (push-start ?b - physobj ?g - goal))
  (:refine dab
    :effect (forall (?g - goal) (when (and (has-property ?o long) (has-property ?o rigid) (push-start ?s ?g)) (achieved ?g)))))
