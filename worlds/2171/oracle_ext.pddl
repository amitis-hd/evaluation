; 2171: crossing a cold stream without getting wet.
(define (extension stream-2171)
  (:predicates (waders ?b - physobj) (belt ?r - physobj) (worn ?b - physobj) (dry-wear ?c - physobj) (far ?e - entity))
  (:refine wrapAround
    :effect (when (and (belt ?w) (waders ?o)) (worn ?o)))
  (:refine moveTo
    :effect (forall (?c - physobj) (when (and (far ?e) (dry-wear ?c) (not (exists (?b - physobj) (and (waders ?b) (worn ?b))))) (in-state ?c broken)))))
