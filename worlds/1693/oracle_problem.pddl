(define (problem steam-1693)
  (:domain everyday-oracle)
  (:objects pot-b foil grater lid colander whisk pot-a - physobj
            kitchen - location
            steam-ready - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at pot-b kitchen) (placed-at foil kitchen) (placed-at grater kitchen) (placed-at lid kitchen) (placed-at colander kitchen) (placed-at whisk kitchen) (placed-at pot-a kitchen)
    (has-property pot-b graspable) (has-property foil graspable) (has-property grater graspable) (has-property lid graspable) (has-property colander graspable) (has-property whisk graspable)
    (has-property pot-a container) (has-property pot-b container) (has-property foil flexible) (has-property foil metal) (has-property grater metal) (has-property grater rigid)
    (has-property lid rigid)
    (has-property colander wobbly)       ; @stated "a circular colander with irregular large holes making it unstable"
    (rack grater) (rack-when-modified foil) (lid-of lid)   ; @hidden
    (steam-goal pot-a steam-ready)       ; @hidden
  )
  (:goal (achieved steam-ready)))
