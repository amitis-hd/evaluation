; 1360: marking and cutting an angle without a protractor or sharpener.
(define (extension angle-1360)
  (:predicates (marker ?p - physobj) (guide ?g - physobj) (marked ?w - physobj) (cuts ?t - physobj ?w - physobj ?g - goal))
  (:refine modifyForm
    :precondition (or (not (marker ?o)) (exists (?s - physobj) (and (holding ?s) (has-property ?s sharp)))))
  (:refine dab
    :effect (and (forall (?q - physobj) (when (and (marker ?o) (in-state ?o modified) (guide ?q) (on ?q ?s)) (marked ?s)))
                 (forall (?g - goal) (when (and (cuts ?o ?s ?g) (marked ?s)) (achieved ?g))))))
