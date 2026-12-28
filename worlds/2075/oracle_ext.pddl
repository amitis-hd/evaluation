; 2075: a rusted, jammed bike lock.
(define (extension lock-2075)
  (:predicates (lubricant ?l - physobj) (lubed ?k - physobj) (fits-key ?k - physobj ?l - physobj) (lock-goal ?l - physobj ?g - goal))
  (:refine dab
    :effect (when (lubricant ?o) (lubed ?s)))
  (:refine twist
    :effect (forall (?l - physobj ?g - goal) (when (and (lubed ?o) (fits-key ?o ?l) (inserted ?o ?l) (lock-goal ?l ?g)) (achieved ?g)))))
