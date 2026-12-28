; Ground truth for: squeeze lemons onto seafood with a short-tined fork, a plastic bag
; and a water bottle with a small opening.
(define (domain lemon-oracle)
  (:requirements :strips :typing :negative-preconditions :disjunctive-preconditions :conditional-effects)
  (:types fruit utensil food surface - object
          container - utensil)
  (:predicates
    (whole ?f - fruit) (ruptured ?f - fruit) (halved ?f - fruit) (softened ?f - fruit)
    (juice-spent ?f - fruit)
    (on-surface ?x - object ?s - surface)
    (inside ?f - fruit ?c - container)
    (sharp-points ?u - utensil) (rigid ?u - utensil) (cylindrical ?u - utensil) (has-blade ?u - utensil)
    (flexible ?c - container) (wide-opening ?c - container) (intact ?c - container)
    (has-hole ?c - container) (juice-in ?c - container)
    (juice-on ?x - food) (seeds-on ?x - food)
    (juice-on-surface ?s - surface))

  (:action roll-by-hand
    :parameters (?f - fruit ?s - surface)
    :precondition (and (whole ?f) (on-surface ?f ?s))
    :effect (softened ?f))

  (:action roll-with
    :parameters (?f - fruit ?u - utensil ?s - surface)
    :precondition (and (whole ?f) (on-surface ?f ?s) (rigid ?u) (cylindrical ?u))
    :effect (softened ?f))

  (:action pierce
    :parameters (?f - fruit ?u - utensil)
    :precondition (and (sharp-points ?u) (not (juice-spent ?f)))
    :effect (ruptured ?f))

  (:action cut-in-half
    :parameters (?f - fruit ?u - utensil)
    :precondition (and (whole ?f) (has-blade ?u))
    :effect (and (halved ?f) (ruptured ?f) (not (whole ?f))))

  ; HIDDEN: twisting a fork only reams a lemon that has been cut open, not a pierced one
  (:action ream-over
    :parameters (?f - fruit ?u - utensil ?x - food)
    :precondition (and (halved ?f) (rigid ?u) (sharp-points ?u) (not (juice-spent ?f)))
    :effect (and (juice-on ?x) (seeds-on ?x) (juice-spent ?f)))

  ; HIDDEN: a firm lemon with a few fork holes gives almost nothing by hand
  (:action squeeze-by-hand-over
    :parameters (?f - fruit ?s - surface ?x - food)
    :precondition (and (on-surface ?f ?s) (ruptured ?f) (not (juice-spent ?f))
                       (or (halved ?f) (softened ?f)))
    :effect (and (juice-on ?x) (seeds-on ?x) (juice-spent ?f)))

  (:action put-in
    :parameters (?f - fruit ?c - container ?s - surface)
    :precondition (and (on-surface ?f ?s) (wide-opening ?c) (intact ?c))
    :effect (and (inside ?f ?c) (not (on-surface ?f ?s))))

  ; HIDDEN: if the bag already has a hole, the juice leaks onto the table
  (:action press-with
    :parameters (?c - container ?f - fruit ?u - utensil ?s - surface)
    :precondition (and (inside ?f ?c) (flexible ?c) (intact ?c) (rigid ?u) (on-surface ?c ?s)
                       (ruptured ?f) (not (juice-spent ?f)))
    :effect (and (juice-spent ?f)
                 (when (has-hole ?c) (juice-on-surface ?s))
                 (when (not (has-hole ?c)) (juice-in ?c))))

  ; HIDDEN: hands alone only work on a softened or halved lemon, and leak like press-with
  (:action press-by-hand
    :parameters (?c - container ?f - fruit ?s - surface)
    :precondition (and (inside ?f ?c) (flexible ?c) (intact ?c) (on-surface ?c ?s)
                       (ruptured ?f) (not (juice-spent ?f)) (or (halved ?f) (softened ?f)))
    :effect (and (juice-spent ?f)
                 (when (has-hole ?c) (juice-on-surface ?s))
                 (when (not (has-hole ?c)) (juice-in ?c))))

  (:action poke-hole
    :parameters (?c - container ?u - utensil)
    :precondition (and (sharp-points ?u) (flexible ?c) (intact ?c))
    :effect (has-hole ?c))

  (:action pour-through-hole
    :parameters (?c - container ?x - food)
    :precondition (and (juice-in ?c) (has-hole ?c))
    :effect (and (juice-on ?x) (not (juice-in ?c))))

  (:action pour-out
    :parameters (?c - container ?x - food)
    :precondition (and (juice-in ?c) (wide-opening ?c))
    :effect (and (juice-on ?x) (seeds-on ?x) (not (juice-in ?c)))))
