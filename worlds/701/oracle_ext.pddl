; 701: a note deep in a tightly filled bookshelf.
(define (extension note-701)
  (:predicates
    (fits-gap ?i - physobj ?g - physobj)
    (packs ?b - physobj ?g - physobj))   ; taken out, it leaves room to reach into ?g
  (:refine insertObjectIntoGap
    :precondition (fits-gap ?i ?obstacle))
  (:refine pickup
    :effect (forall (?g - physobj ?x - physobj)
              (when (and (packs ?o ?g) (in-gap ?x ?g)) (and (not (in-gap ?x ?g)) (not (out-of-reach ?x)) (placed-at ?x ?g))))))
