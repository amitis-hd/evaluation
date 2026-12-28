(define (problem rodents-390)
  (:domain everyday-oracle)
  (:objects tongs golf-club duster string shoebox peanuts water-bottle candle notebook eraser couch lining rodents - physobj
            room - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at tongs room) (placed-at golf-club room) (placed-at duster room) (placed-at string room)
    (placed-at shoebox room) (placed-at peanuts room) (placed-at water-bottle room) (placed-at candle room)
    (placed-at notebook room) (placed-at eraser room) (placed-at couch room) (placed-at lining couch)
    (in-gap rodents lining) (out-of-reach rodents)        ; "a nest in your living room couch's lining"
    (has-property tongs graspable) (has-property golf-club graspable) (has-property duster graspable)
    (has-property string graspable) (has-property shoebox graspable) (has-property peanuts graspable)
    (has-property water-bottle graspable) (has-property candle graspable) (has-property notebook graspable)
    (has-property eraser graspable) (has-property lining has-gap) (has-property shoebox container)
    (has-property shoebox openable) (has-property duster soft) (has-property duster long) (has-property golf-club long)
    (has-property golf-club rigid) (has-property golf-club metal) (has-property tongs metal) (has-property string flexible)
    (has-property water-bottle container) (has-property candle hot)
    (coaxes duster rodents)               ; @hidden
    (harms golf-club rodents)             ; @hidden
    (harms tongs rodents)                 ; @hidden
    (harms peanuts rodents)               ; @hidden
  )
  (:goal (and (inside rodents shoebox) (not (in-state rodents broken)))))
