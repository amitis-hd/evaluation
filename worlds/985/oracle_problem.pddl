(define (problem sawdust-985)
  (:domain everyday-oracle)
  (:objects bucket leaf-blower drill masking-tape broom cardboard hose garbage-bag dustpan sawdust - physobj
            garage - location
            sawdust-gone - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garage)
    (placed-at bucket garage) (placed-at leaf-blower garage) (placed-at drill garage) (placed-at masking-tape garage) (placed-at broom garage) (placed-at cardboard garage) (placed-at hose garage) (placed-at garbage-bag garage) (placed-at dustpan garage) (placed-at sawdust garage)
    (has-property bucket graspable) (has-property leaf-blower graspable) (has-property drill graspable) (has-property masking-tape graspable) (has-property broom graspable) (has-property cardboard graspable) (has-property hose graspable) (has-property garbage-bag graspable) (has-property dustpan graspable)
    (has-property cardboard flexible) (has-property cardboard thin) (has-property dustpan container) (has-property bucket container)
    (has-property leaf-blower electric) (has-property drill electric) (has-property masking-tape sticky) (has-property garbage-bag container)
    (has-property sawdust granular)      ; @stated "a pile of sawdust"
    (in-state broom broken)              ; @stated "The broom bristles are worn out"
    (scrapes cardboard sawdust sawdust-gone)   ; @hidden
    (pan dustpan)                        ; @hidden
    (blows-about leaf-blower sawdust)    ; @hidden
  )
  (:goal (and (achieved sawdust-gone) (not (in-state sawdust broken)))))
