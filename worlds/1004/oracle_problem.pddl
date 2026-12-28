(define (problem sun-1004)
  (:domain everyday-oracle)
  (:objects fin hammock beach-bag water-wings book paddleball sand-bottle towel head - physobj
            beach - location
            sun-protected - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at beach)
    (placed-at fin beach) (placed-at hammock beach) (placed-at beach-bag beach) (placed-at water-wings beach) (placed-at book beach) (placed-at paddleball beach) (placed-at sand-bottle beach) (placed-at towel beach) (placed-at head beach)
    (has-property fin graspable) (has-property hammock graspable) (has-property beach-bag graspable) (has-property water-wings graspable) (has-property book graspable) (has-property paddleball graspable) (has-property sand-bottle graspable) (has-property towel graspable)
    (has-property beach-bag container) (has-property beach-bag flexible) (has-property beach-bag large) (has-property fin flexible) (has-property sand-bottle container)
    (has-property water-wings soft)
    (has-property towel small)           ; @stated "a small hand towel and not large enough"
    (has-property book small)            ; @stated "the dictionary book is small"
    (has-property hammock porous)        ; @stated "the hammock is a net that doesn't provide adequate shade"
    (has-property paddleball small)      ; @stated "the paddleball set doesn't offer enough shade"
    (shades beach-bag head sun-protected)   ; @hidden
  )
  (:goal (achieved sun-protected)))
