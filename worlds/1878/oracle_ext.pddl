; 1878: a photo behind a heavy panel.
(define (extension photo-1878)
  (:predicates (pincer ?c - physobj))
  (:refine insertObjectIntoGap
    :precondition (not (has-property ?i large)))
  (:refine hook
    :precondition (or (forall (?g - physobj) (not (in-gap ?target ?g)))
                      (exists (?c - physobj) (and (pincer ?c) (connected ?mech ?c)))))
  (:refine sweep
    :replace-effect (and)))
