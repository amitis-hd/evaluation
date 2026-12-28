; 1873: closing a window by its high handle.
(define (extension window-1873)
  (:predicates (ties-to ?w - physobj ?o - physobj) (hook-when-modified ?h - physobj) (needs-hook ?t - physobj) (close-goal ?h - physobj ?g - goal))
  (:refine wrapAround
    :effect (when (ties-to ?w ?o) (and (connected ?w ?o) (connected ?o ?w))))
  (:refine hook
    :precondition (or (not (needs-hook ?target))
                      (exists (?h - physobj) (and (hook-when-modified ?h) (in-state ?h modified) (or (= ?h ?mech) (connected ?h ?mech))))))
  (:refine sweep
    :replace-effect (and))
  (:refine press
    :effect (forall (?g - goal) (when (and (close-goal ?o ?g) (not (high ?o))) (achieved ?g)))))
