; 569: trapping an escaped hamster that hides in a hole in the wall.
(define (extension hamster-569)
  (:predicates
    (lures ?b - physobj ?x - physobj)      ; it will come out for this
    (traps ?c - physobj)                   ; deep enough that it cannot climb out
    (hideout ?x - physobj ?h - physobj)
    (harms ?t - physobj ?x - physobj))
  (:refine putOn
    :effect (forall (?x - physobj ?h - physobj)
              (when (and (lures ?top ?x) (traps ?bottom) (hideout ?x ?h) (placed-at ?bottom ?h))
                    (and (inside ?x ?bottom) (not (in-gap ?x ?h)) (not (out-of-reach ?x))))))
  (:refine sweep
    :effect (forall (?t - physobj ?x - physobj ?g - physobj)
              (when (and (inserted ?t ?g) (in-gap ?x ?g) (harms ?t ?x)) (in-state ?x broken))))
  (:refine poke
    :effect (when (harms ?t ?x) (in-state ?x broken))))
