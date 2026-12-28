; 865: tightening a hard-to-reach Allen screw with a short flat-head screwdriver.
(define (extension screw-865)
  (:predicates
    (combined-reaches ?a - physobj ?b - physobj)   ; taped together, they reach the recess
    (extended-tool ?x - physobj)
    (grips-hex ?w - physobj ?d - physobj)          ; stretched over ?d's tip, it fills the hex socket and grips
    (turns ?d - physobj ?r - physobj ?g - goal))
  (:refine connectTwoObjects
    :effect (when (or (combined-reaches ?a ?b) (combined-reaches ?b ?a)) (and (extended-tool ?a) (extended-tool ?b))))
  (:refine insertObjectIntoGap
    :precondition (extended-tool ?i))
  (:refine useTool
    :effect (forall (?d - physobj ?r - physobj ?g - goal)
              (when (and (or (= ?d ?t) (connected ?t ?d)) (inserted ?d ?r) (turns ?d ?r ?g)
                         (exists (?w - physobj) (and (grips-hex ?w ?d) (wrapped-around ?w ?d))))
                    (achieved ?g)))))
