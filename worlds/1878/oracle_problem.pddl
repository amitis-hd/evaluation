(define (problem photo-1878)
  (:domain everyday-oracle)
  (:objects hanger ruler chopstick duct-tape cardboard panel-gap photo - physobj
            hall - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at hall)
    (placed-at hanger hall) (placed-at ruler hall) (placed-at chopstick hall) (placed-at duct-tape hall) (placed-at cardboard hall) (placed-at panel-gap hall)
    (has-property hanger graspable) (has-property ruler graspable) (has-property chopstick graspable) (has-property duct-tape graspable) (has-property cardboard graspable)
    (in-gap photo panel-gap) (out-of-reach photo)   ; "fell behind a large and heavy oak panel"
    (has-property photo graspable) (has-property photo thin) (has-property panel-gap has-gap) (has-property ruler thin) (has-property ruler rigid) (has-property chopstick thin)
    (has-property duct-tape sticky) (has-property cardboard thin)
    (has-property hanger large)          ; @stated "the hanger is made of adamant thick plastic, making it rigid"
    (has-property duct-tape weak)        ; @stated "the space behind the panel is filled with dust and cobwebs which may stick to the tape"
    (pincer chopstick)                   ; @hidden
  )
  (:goal (holding photo)))
