; 728: shade in a park from a torn leaf, two sticks and a thin bandana.
(define (extension shade-728)
  (:predicates
    (frame-pair ?s1 - physobj ?s2 - physobj)          ; pushed into the ground, these two hold a canopy
    (canopy ?w - physobj ?l - physobj ?g - goal))     ; ?w with ?l laid on it, stretched between them, casts shade
  (:refine wrapAround
    :effect (forall (?s - physobj ?l - physobj ?g - goal)
              (when (and (frame-pair ?o ?s) (wrapped-around ?w ?s) (on ?l ?w) (canopy ?w ?l ?g)
                         (exists (?gr - physobj) (inserted ?o ?gr)) (exists (?gr - physobj) (inserted ?s ?gr)))
                    (achieved ?g)))))
