; 2103: keeping birds off newly planted seeds.
(define (extension scare-2103)
  (:predicates (ties-to ?w - physobj ?o - physobj) (glitter ?c - physobj) (hang-line ?l - physobj) (pole ?p - physobj) (planted ?p - physobj) (guard-goal ?b - physobj ?g - goal))
  (:refine insertObjectIntoGap
    :effect (when (pole ?i) (planted ?i)))
  (:refine wrapAround
    :effect (and (when (ties-to ?w ?o) (and (connected ?w ?o) (connected ?o ?w)))
                 (forall (?c - physobj ?b - physobj ?g - goal)
                   (when (and (hang-line ?w) (pole ?o) (planted ?o) (glitter ?c) (connected ?w ?c) (guard-goal ?b ?g)) (achieved ?g))))))
