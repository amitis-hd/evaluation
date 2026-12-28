(define (problem prints-1836)
  (:domain everyday-agent)
  (:objects paint toy cardboard ladder ski-poles newspaper path - physobj
            path-edge - location
            prints-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at path-edge)
    (placed-at paint path-edge) (placed-at toy path-edge) (placed-at cardboard path-edge) (placed-at ladder path-edge) (placed-at ski-poles path-edge) (placed-at newspaper path-edge)
    (placed-at path path-edge)
    (has-property paint rigid)           ; @stated "a tub of paint which is thick and drying up"
    (has-property toy small)             ; @stated "a toy of the animal which is too small and lacks detail"
    (has-property cardboard weak)        ; @stated "a cardboard box which is slightly wet"
    (has-property ladder short)          ; @stated "a metal ladder which is too short"
  )
  (:goal (and (achieved prints-made) (not (in-state path broken)))))
