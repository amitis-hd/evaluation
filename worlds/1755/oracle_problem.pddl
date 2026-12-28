(define (problem garage-1755)
  (:domain everyday-oracle)
  (:objects mirror glass candle bucket foil phone - physobj
            garage - location
            work-lit - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garage)
    (placed-at mirror garage) (placed-at glass garage) (placed-at candle garage) (placed-at bucket garage) (placed-at foil garage) (placed-at phone garage)
    (has-property mirror graspable) (has-property glass graspable) (has-property candle graspable) (has-property bucket graspable) (has-property foil graspable) (has-property phone graspable)
    (has-property foil flexible) (has-property foil metal) (has-property phone electric) (has-property candle soft)
    (has-property mirror small)          ; @stated "a narrow mirror with a small reflective surface"
    (has-property glass porous)          ; @stated "a piece of opaque glass"
    (in-state bucket broken)             ; @stated "a rusty interior that fails to reflect light"
    (in-state foil folded)               ; @stated "some crumpled tin foil"
    (has-property phone weak)            ; @stated "a phone with a dim flashlight function"
    (reflector-when-modified foil) (light-source phone) (light-goal work-lit)   ; @hidden
  )
  (:goal (achieved work-lit)))
