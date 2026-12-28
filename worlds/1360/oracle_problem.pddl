(define (problem angle-1360)
  (:domain everyday-oracle)
  (:objects chisel ruler set-square pencil mirror wood-glue compass wood - physobj
            workshop - location
            wood-cut - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at workshop)
    (placed-at chisel workshop) (placed-at ruler workshop) (placed-at set-square workshop) (placed-at pencil workshop) (placed-at mirror workshop) (placed-at wood-glue workshop) (placed-at compass workshop) (placed-at wood workshop)
    (has-property chisel graspable) (has-property ruler graspable) (has-property set-square graspable) (has-property pencil graspable) (has-property mirror graspable) (has-property wood-glue graspable) (has-property compass graspable)
    (has-property chisel sharp) (has-property chisel metal) (has-property ruler rigid) (has-property set-square rigid) (has-property mirror fragile)
    (has-property wood-glue sticky)
    (has-property pencil blunt)          ; @stated "the pencil lead is broken with no sharpener available"
    (marker pencil) (guide set-square) (guide compass)   ; @hidden
    (cuts chisel wood wood-cut)          ; @hidden
  )
  (:goal (achieved wood-cut)))
