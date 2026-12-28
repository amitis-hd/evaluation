(define (problem prints-1836)
  (:domain everyday-oracle)
  (:objects paint toy cardboard ladder ski-poles newspaper path - physobj
            path-edge - location
            prints-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at path-edge)
    (placed-at paint path-edge) (placed-at toy path-edge) (placed-at cardboard path-edge) (placed-at ladder path-edge) (placed-at ski-poles path-edge) (placed-at newspaper path-edge)
    (has-property paint graspable) (has-property toy graspable) (has-property cardboard graspable) (has-property ladder graspable) (has-property ski-poles graspable) (has-property newspaper graspable)
    (placed-at path path-edge) (has-property ski-poles long) (has-property ski-poles sharp) (has-property cardboard flexible)
    (has-property paint rigid)           ; @stated "a tub of paint which is thick and drying up"
    (has-property toy small)             ; @stated "a toy of the animal which is too small and lacks detail"
    (has-property cardboard weak)        ; @stated "a cardboard box which is slightly wet"
    (has-property ladder short)          ; @stated "a metal ladder which is too short"
    (stamp cardboard) (fresh-snow path) (print-goal path prints-made)   ; @hidden
  )
  (:goal (and (achieved prints-made) (not (in-state path broken)))))
