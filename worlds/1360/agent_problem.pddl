(define (problem angle-1360)
  (:domain everyday-agent)
  (:objects chisel ruler set-square pencil mirror wood-glue compass wood - physobj
            workshop - location
            wood-cut - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at workshop)
    (placed-at chisel workshop) (placed-at ruler workshop) (placed-at set-square workshop) (placed-at pencil workshop) (placed-at mirror workshop) (placed-at wood-glue workshop) (placed-at compass workshop) (placed-at wood workshop)
    (has-property pencil blunt)          ; @stated "the pencil lead is broken with no sharpener available"
  )
  (:goal (achieved wood-cut)))
