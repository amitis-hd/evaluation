; 1088: a hand line for fishing without a rod.
(define (extension fish-1088)
  (:predicates (ties-to ?w - physobj ?o - physobj) (line ?r - physobj) (hook-when-modified ?i - physobj) (bait ?b - physobj) (bites ?f - physobj))
  (:refine wrapAround
    :effect (when (ties-to ?w ?o) (and (connected ?w ?o) (connected ?o ?w))))
  (:refine insertObjectIntoGap
    :precondition (exists (?r - physobj) (and (holding ?r) (line ?r) (connected ?r ?i)))
    :effect (forall (?f - physobj)
              (when (and (in-gap ?f ?obstacle) (bites ?f) (hook-when-modified ?i) (in-state ?i modified)
                         (exists (?b - physobj) (and (bait ?b) (dabbed ?b ?i))))
                    (hooked ?i ?f))))
  (:refine hook
    :precondition (or (forall (?g - physobj) (not (in-gap ?target ?g)))
                      (and (hook-when-modified ?mech) (in-state ?mech modified) (exists (?b - physobj) (and (bait ?b) (dabbed ?b ?mech))))))
  (:refine sweep
    :replace-effect (and)))
