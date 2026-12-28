(define (problem screen-880)
  (:domain everyday-agent)
  (:objects tent duct-tape straws sandwich radio cooler towel-a towel-b kite - physobj
            beach - location
            screen-up - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at beach)
    (placed-at tent beach) (placed-at duct-tape beach) (placed-at straws beach) (placed-at sandwich beach) (placed-at radio beach) (placed-at cooler beach) (placed-at towel-a beach) (placed-at towel-b beach) (placed-at kite beach)
    (has-property straws weak)           ; @stated "you don't have enough straws to make supporting posts"
  )
  (:goal (achieved screen-up)))
