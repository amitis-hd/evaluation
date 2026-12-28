; 1953: freeing a bee from a tiny hole.
(define (extension bee-1953)
  (:predicates (perch ?p - physobj))
  (:refine insertObjectIntoGap
    :effect (forall (?b - physobj) (when (and (in-gap ?b ?obstacle) (has-property ?i sharp)) (in-state ?b broken))))
  (:refine hook
    :precondition (or (forall (?g - physobj) (not (in-gap ?target ?g))) (perch ?mech)))
  (:refine sweep
    :replace-effect (and)))
