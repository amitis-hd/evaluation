; 823: cooling boiled eggs quickly to peel them on a hike.
(define (extension eggs-823)
  (:predicates
    (cold-water ?src - physobj)        ; what it pours out is cool water
    (cooled ?x - physobj)
    (peel-goal ?x - physobj ?g - goal))
  (:refine pour
    :effect (when (cold-water ?src) (cooled ?dst)))
  (:refine pickup
    :precondition (or (not (has-property ?o hot)) (cooled ?o)))
  (:refine modifyForm
    :effect (forall (?g - goal) (when (and (cooled ?o) (peel-goal ?o ?g)) (achieved ?g)))))
