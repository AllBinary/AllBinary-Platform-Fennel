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
;; package org.allbinary.business.advertisement
(var BottomLimiter {})
(tset package.loaded "org.allbinary.business.advertisement.BottomLimiter" BottomLimiter)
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
(var GameAdState (java_lazy "org.allbinary.game.GameAdState"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var GameAdStateFactory (java_lazy "org.allbinary.business.advertisement.GameAdStateFactory"))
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
(set BottomLimiter.__index BottomLimiter)
(set BottomLimiter.className "BottomLimiter")
(set BottomLimiter.javaClassName "org.allbinary.business.advertisement.BottomLimiter")
(fn BottomLimiter._init_fields [self]
  (if (= self.bottom nil)
    (do
      (set self.bottom 0)))
  (if (= self.deltaY nil)
    (do
      (set self.deltaY 0)))
  (if (= self.lower nil)
    (do
      (set self.lower 0)))
  (if (= self.higher nil)
    (do
      (set self.higher 0))))
(fn BottomLimiter.getInstance []
  BottomLimiter.instance_f)
(fn BottomLimiter._jinit [self]
  (BottomLimiter._init_fields self)
  self)
(fn BottomLimiter.new [...]
  (var self (setmetatable {} BottomLimiter))
  (BottomLimiter._jinit self ...)
  self)
(fn BottomLimiter.init [self lower higher]
  (set self.lower lower)
  (set self.higher higher))
(fn BottomLimiter.update [self]
  (var displayInfo (DisplayInfoSingleton.getInstance))
  (var gameAdState (: (GameAdStateFactory.getInstance) "getCurrentInstance"))
  (if (gameAdState:isShowingAt)
    (do
      (set self.deltaY self.higher))
    (do
      (set self.deltaY self.lower)))
  (set self.bottom (- (displayInfo:getLastHeight) self.deltaY)))
(fn BottomLimiter.getDeltaY [self]
  self.deltaY)
(fn BottomLimiter.getBottom [self]
  self.bottom)
(set BottomLimiter.instance_f (BottomLimiter.new))
BottomLimiter

