(define (problem photo-1878)
  (:domain everyday-agent)
  (:objects hanger ruler chopstick duct-tape cardboard panel-gap photo - physobj
            hall - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at hall)
    (placed-at hanger hall) (placed-at ruler hall) (placed-at chopstick hall) (placed-at duct-tape hall) (placed-at cardboard hall) (placed-at panel-gap hall)
    (in-gap photo panel-gap) (out-of-reach photo)   ; "fell behind a large and heavy oak panel"
    (has-property hanger large)          ; @stated "the hanger is made of adamant thick plastic, making it rigid"
    (has-property duct-tape weak)        ; @stated "the space behind the panel is filled with dust and cobwebs which may stick to the tape"
  )
  (:goal (holding photo)))
