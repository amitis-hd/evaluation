(define (problem number-839)
  (:domain everyday-agent)
  (:objects eyeliner watercolors soda-can coal pages - physobj
            library - location
            pages-numbered - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at library)
    (placed-at eyeliner library) (placed-at watercolors library) (placed-at soda-can library) (placed-at coal library) (placed-at pages library)
    (has-property soda-can sharp)        ; @stated "a cut-up soda can"
    (has-property coal large)            ; @stated "the piece of coal is too large and clumsily shaped"
    (in-state eyeliner broken)           ; @stated "the eyeliner has dried out"
  )
  (:goal (achieved pages-numbered)))
