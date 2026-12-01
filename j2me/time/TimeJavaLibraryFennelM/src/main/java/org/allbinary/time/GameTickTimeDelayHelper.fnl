;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.time
(var GameTickTimeDelayHelper {})
(tset package.loaded "org.allbinary.time.GameTickTimeDelayHelper" GameTickTimeDelayHelper)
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
(set GameTickTimeDelayHelper.__index GameTickTimeDelayHelper)
(set GameTickTimeDelayHelper.className "GameTickTimeDelayHelper")
(set GameTickTimeDelayHelper.javaClassName "org.allbinary.time.GameTickTimeDelayHelper")
(fn GameTickTimeDelayHelper._init_fields [self]
  (if (= self.timeDelta nil)
    (do
      (set self.timeDelta 0)))
  (if (= self.startTime nil)
    (do
      (set self.startTime 0)))
  (if (= self.lastStartTime nil)
    (do
      (set self.lastStartTime 0))))
(fn GameTickTimeDelayHelper._jinit [self startTime]
  (GameTickTimeDelayHelper._init_fields self)
  (set self.startTime startTime)
  (set self.lastStartTime 0)
  self)
(fn GameTickTimeDelayHelper.new [...]
  (var self (setmetatable {} GameTickTimeDelayHelper))
  (GameTickTimeDelayHelper._jinit self ...)
  self)
(fn GameTickTimeDelayHelper.setStartTime [self]
  (set self.startTime ((. (require "java.lang.System") "currentTimeMillis")))
  self.startTime)
(fn GameTickTimeDelayHelper.loop [self]
  (if (rawequal self.lastStartTime (. (require "java.lang.Long") "MIN_VALUE"))
    (do
      (set self.timeDelta 0))
    (do
      (set self.timeDelta (- ((. (require "java.lang.System") "currentTimeMillis")) self.lastStartTime)))))
(fn GameTickTimeDelayHelper.getTimeFromStart [self]
  (- self.startTime self.lastStartTime))
GameTickTimeDelayHelper

