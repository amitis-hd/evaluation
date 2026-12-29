(define (problem door-314)
  (:domain everyday-oracle)
  (:objects tape book stapler door door-bottom-gap door-hinge-gap - physobj
            office - location
            door-held-open - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at office)
    (placed-at tape office) (placed-at book office) (placed-at stapler office)
    (placed-at door office) (placed-at door-bottom-gap door) (placed-at door-hinge-gap door)
    (has-property tape graspable) (has-property book graspable) (has-property stapler graspable)
    (has-property tape flexible) (has-property book heavy)
    (has-property stapler rigid) (has-property stapler metal)
    (has-property door-bottom-gap has-gap) (has-property door-hinge-gap has-gap)
    (has-property tape sticky)        ; @stated "a roll of adhesive tape"
    (has-property tape weak)          ; @stated "the adhesive tape is not strong enough to hold the door"
    (has-property book precious)      ; @stated "the book is a priceless antique"
    (has-property stapler small)      ; @stated "the stapler is a mini size"
    (holds-door-open stapler door-hinge-gap door-held-open)      ; @hidden
    (holds-door-open stapler door-bottom-gap door-held-open)     ; @hidden
    (gap-under door-bottom-gap door)                             ; @hidden  sliding something under the door puts it here
    (holds-door-open book door-bottom-gap door-held-open)        ; @hidden
    (holds-when-wadded tape door-bottom-gap door-held-open)      ; @hidden
    (holds-when-wadded tape door-hinge-gap door-held-open)       ; @hidden
    (props-door book door door-held-open)                        ; @hidden
    (damaged-by book door)            ; @stated "the book is a priceless antique and cannot be used as a door stopper"
    (damaged-by book door-bottom-gap) ; @stated "the book is a priceless antique and cannot be used as a door stopper"
  )
  (:goal (and (achieved door-held-open) (not (in-state book broken)))))
