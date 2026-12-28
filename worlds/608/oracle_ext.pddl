; 608: watering a tall plant; the hose leaks.
(define (extension water-608)
  (:predicates
    (water-source ?s - physobj)
    (sprays ?h - physobj)                ; once sealed, it sprays water up to the plant from the ground
    (seals ?w - physobj ?h - physobj))
  (:refine dab
    :effect (forall (?w - physobj)
              (when (and (water-source ?s) (has-property ?o container) (has-property ?w liquid) (inside ?w ?s))
                    (and (inside ?w ?o) (not (inside ?w ?s))))))
  (:refine pour
    :precondition (or (not (has-property ?dst tall)) (elevated)))
  (:refine climbOnObject
    :effect (forall (?x - physobj) (when (and (placed-at ?o ?x) (has-property ?x tall)) (actor-at ?x))))
  (:refine useTool
    :effect (forall (?w - physobj ?p - physobj ?s - physobj)
              (when (and (sprays ?t) (actor-at ?p) (has-property ?p tall) (water-source ?s) (inside ?w ?s)
                         (exists (?d - physobj) (and (seals ?d ?t) (wrapped-around ?d ?t))))
                    (inside ?w ?p)))))
