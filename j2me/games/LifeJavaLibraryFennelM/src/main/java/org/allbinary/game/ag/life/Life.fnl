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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set Life.__index Life)
(set Life.className "Life")
(set Life.javaClassName "org.allbinary.game.ag.life.Life")
(set Life.java_implements " LifeInterface ")
(do
  (set Life.java_interfaces (fn []
      [LifeInterface])))
(fn Life._init_fields [self]
  (if (= self.lives_pLife nil)
    (do
      (set self.lives_pLife 0)))
  (if (= self.startLives_pLife nil)
    (do
      (set self.startLives_pLife 0)))
  (if (= self.maxlives_pLife nil)
    (do
      (set self.maxlives_pLife 0))))
(fn Life.createLife []
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (Life.new (- (band (+ 0 0x8000) 0xFFFF) 0x8000) (- (band (+ 0 0x8000) 0xFFFF) 0x8000)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (error ((. (require "java.lang.RuntimeException") "new")) 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn Life._jinit [self lives maxlives]
  (Life._init_fields self)
  (set self.maxlives_pLife maxlives)
  (if (> lives self.maxlives_pLife)
    (do
      (error ((. (require "java.lang.Exception") "new") "To Many Lives") 0)))
  (set self.lives_pLife lives)
  (set self.startLives_pLife lives)
  self)
(fn Life.new [...]
  (var self (setmetatable {} Life))
  (Life._jinit self ...)
  self)
(fn Life.get [self]
  self.lives_pLife)
(tset Life "set" (fn [self lives]
  (set self.lives_pLife lives)))
(fn Life.reset [self]
  (set self.lives_pLife self.startLives_pLife))
(fn Life.add [self lives]
  (if (not (pick-values 1 (self:reachedLimit)))
    (do
      (if (<= (+ self.lives_pLife lives) (self:getMaxlives))
        (do
          (set self.lives_pLife (- (band (+ (+ self.lives_pLife lives) 0x8000) 0xFFFF) 0x8000)))
        (do
          (set self.lives_pLife (self:getMaxlives)))))))
(fn Life.isAlive [self]
  (if (<= self.lives_pLife 0)
    (do
      false)
    (do
      true)))
(fn Life.getMaxlives [self]
  self.maxlives_pLife)
(fn Life.reachedLimit [self]
  (if (or (> self.lives_pLife self.maxlives_pLife) (< self.lives_pLife 0))
    (do
      true)
    (do
      false)))
(fn Life.deaths [self lives]
  (if (not (pick-values 1 (self:reachedLimit)))
    (do
      (if (>= (- self.lives_pLife lives) 0)
        (do
          (set self.lives_pLife (- (band (+ (- self.lives_pLife lives) 0x8000) 0xFFFF) 0x8000)))
        (do
          (set self.lives_pLife 0))))))
(fn Life.getStartLives [self]
  self.startLives_pLife)
(fn Life.setStartLives [self startLives]
  (set self.startLives_pLife startLives))
(set Life.NO_LIFE (Life.createLife))
Life

