(define (problem sun-1004)
  (:domain everyday-agent)
  (:objects fin hammock beach-bag water-wings book paddleball sand-bottle towel head - physobj
            beach - location
            sun-protected - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at beach)
    (placed-at fin beach) (placed-at hammock beach) (placed-at beach-bag beach) (placed-at water-wings beach) (placed-at book beach) (placed-at paddleball beach) (placed-at sand-bottle beach) (placed-at towel beach) (placed-at head beach)
    (has-property towel small)           ; @stated "a small hand towel and not large enough"
    (has-property book small)            ; @stated "the dictionary book is small"
    (has-property hammock porous)        ; @stated "the hammock is a net that doesn't provide adequate shade"
    (has-property paddleball small)      ; @stated "the paddleball set doesn't offer enough shade"
  )
  (:goal (achieved sun-protected)))
