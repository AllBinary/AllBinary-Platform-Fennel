;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.game.ag.life
(var Life {})
(tset package.loaded "org.allbinary.game.ag.life.Life" Life)
(require "java.lang.String")
(fn java_lazy [name]
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (. (require name) key)) "__newindex" (fn [_ key value]
      (tset (require name) key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var LifeInterface (require "org.allbinary.game.ag.life.LifeInterface"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
(fn java_idiv [a b]
  (var q (/ a b))
  (if (< q 0)
    (do
      (math.ceil q))
    (do
      (math.floor q))))
(fn java_int [value]
  (if (= (type value) "string")
    (do
      (var (ok code) (pcall utf8.codepoint value))
      (if (and ok (not= code nil))
        (do
          code)
        (do
          (or (string.byte value) 0))))
    (do
      (if (< value 0)
        (do
          (math.tointeger (math.ceil value)))
        (do
          (math.tointeger (math.floor value)))))))
(set Life.__index Life)
(set Life.className "Life")
(set Life.javaClassName "org.allbinary.game.ag.life.Life")
(set Life.java_implements " LifeInterface ")
(do
  (set Life.java_interfaces (fn []
      [LifeInterface])))
(fn Life._init_fields [self]
  (if (= self.lives nil)
    (do
      (set self.lives 0)))
  (if (= self.startLives nil)
    (do
      (set self.startLives 0)))
  (if (= self.maxlives nil)
    (do
      (set self.maxlives 0))))
(fn Life.createLife []
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (Life.new 0 0))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error ((. (require "java.lang.RuntimeException") "new")) 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn Life._jinit [self lives maxlives]
  (Life._init_fields self)
  (set self.maxlives maxlives)
  (if (> lives self.maxlives)
    (do
      (error ((. (require "java.lang.Exception") "new") "To Many Lives") 0)))
  (set self.lives lives)
  (set self.startLives lives)
  self)
(fn Life.new [...]
  (var self (setmetatable {} Life))
  (Life._jinit self ...)
  self)
(fn Life.get [self]
  self.lives)
(tset Life "set" (fn [self lives]
  (set self.lives lives)))
(fn Life.reset [self]
  (set self.lives self.startLives))
(fn Life.add [self lives]
  (if (not (pick-values 1 (self:reachedLimit)))
    (do
      (if (<= (+ self.lives lives) (self:getMaxlives))
        (do
          (set self.lives (+ self.lives lives)))
        (do
          (set self.lives (self:getMaxlives)))))))
(fn Life.isAlive [self]
  (if (<= self.lives 0)
    (do
      false)
    (do
      true)))
(fn Life.getMaxlives [self]
  self.maxlives)
(fn Life.reachedLimit [self]
  (if (or (> self.lives self.maxlives) (< self.lives 0))
    (do
      true)
    (do
      false)))
(fn Life.deaths [self lives]
  (if (not (pick-values 1 (self:reachedLimit)))
    (do
      (if (>= (- self.lives lives) 0)
        (do
          (set self.lives (- self.lives lives)))
        (do
          (set self.lives 0))))))
(fn Life.getStartLives [self]
  self.startLives)
(fn Life.setStartLives [self startLives]
  (set self.startLives startLives))
(set Life.NO_LIFE (Life.createLife))
Life

