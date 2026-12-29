(define (problem door-314)
  (:domain everyday-agent)
  (:objects tape book stapler door door-bottom-gap door-hinge-gap - physobj
            office - location
            door-held-open - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at office)
    (placed-at tape office) (placed-at book office) (placed-at stapler office)
    (placed-at door office) (placed-at door-bottom-gap door) (placed-at door-hinge-gap door)
    (has-property tape sticky)        ; @stated "a roll of adhesive tape"
    (has-property tape weak)          ; @stated "the adhesive tape is not strong enough to hold the door"
    (has-property book precious)      ; @stated "the book is a priceless antique"
    (has-property stapler small)      ; @stated "the stapler is a mini size"
    (damaged-by book door)            ; @stated "the book is a priceless antique and cannot be used as a door stopper"
    (damaged-by book door-bottom-gap) ; @stated "the book is a priceless antique and cannot be used as a door stopper"
  )
  (:goal (and (achieved door-held-open) (not (in-state book broken)))))
