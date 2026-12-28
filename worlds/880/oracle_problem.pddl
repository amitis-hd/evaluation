(define (problem screen-880)
  (:domain everyday-oracle)
  (:objects tent duct-tape straws sandwich radio cooler towel-a towel-b kite - physobj
            beach - location
            screen-up - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at beach)
    (placed-at tent beach) (placed-at duct-tape beach) (placed-at straws beach) (placed-at sandwich beach) (placed-at radio beach) (placed-at cooler beach) (placed-at towel-a beach) (placed-at towel-b beach) (placed-at kite beach)
    (has-property tent graspable) (has-property duct-tape graspable) (has-property straws graspable) (has-property sandwich graspable) (has-property radio graspable) (has-property cooler graspable) (has-property towel-a graspable) (has-property towel-b graspable) (has-property kite graspable)
    (has-property tent large) (has-property tent flexible) (has-property duct-tape sticky) (has-property towel-a flexible) (has-property towel-b flexible)
    (has-property kite fragile) (has-property cooler container) (has-property radio electric) (has-property straws thin)
    (has-property straws weak)           ; @stated "you don't have enough straws to make supporting posts"
    (shelter tent screen-up)             ; @hidden
  )
  (:goal (achieved screen-up)))
