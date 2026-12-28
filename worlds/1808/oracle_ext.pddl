; 1808: cooking a snake with no skewer or grill. A fire is going.
(define (extension snake-1808)
  (:predicates (cutter ?k - physobj) (needs-cutting ?o - physobj) (wraps ?w - physobj ?o - physobj) (parcel ?o - physobj) (cook-site ?f - physobj ?o - physobj ?g - goal))
  (:refine modifyForm
    :precondition (or (not (needs-cutting ?o)) (exists (?k - physobj) (and (holding ?k) (cutter ?k)))))
  (:refine wrapAround
    :effect (when (and (wraps ?w ?o) (in-state ?o modified)) (parcel ?o)))
  (:refine putOn
    :effect (forall (?g - goal) (when (and (parcel ?top) (cook-site ?bottom ?top ?g)) (achieved ?g)))))
