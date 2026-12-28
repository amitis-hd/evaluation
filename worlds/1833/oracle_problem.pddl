(define (problem swing-1833)
  (:domain everyday-oracle)
  (:objects extension-cord bucket broomstick dust-pan tarp hairdryer swing - physobj
            playground - location
            swing-clear - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at playground)
    (placed-at extension-cord playground) (placed-at bucket playground) (placed-at broomstick playground) (placed-at dust-pan playground) (placed-at tarp playground) (placed-at hairdryer playground) (placed-at swing playground)
    (has-property extension-cord graspable) (has-property bucket graspable) (has-property broomstick graspable) (has-property dust-pan graspable) (has-property tarp graspable) (has-property hairdryer graspable)
    (has-property broomstick long) (has-property hairdryer electric) (has-property dust-pan rigid)
    (has-property extension-cord short)  ; @stated "an extension cord that is too short"
    (in-state bucket broken)             ; @stated "a plastic bucket with a small hole at the bottom"
    (has-property broomstick flexible)   ; @stated "a long broomstick that is somewhat flexible"
    (in-state tarp broken)               ; @stated "a large tarp that is partially ripped"
    (has-property hairdryer weak)        ; @stated "a hairdryer that only works on a low setting"
    (clears broomstick) (clears dust-pan) (clear-goal swing swing-clear)   ; @hidden
  )
  (:goal (achieved swing-clear)))
