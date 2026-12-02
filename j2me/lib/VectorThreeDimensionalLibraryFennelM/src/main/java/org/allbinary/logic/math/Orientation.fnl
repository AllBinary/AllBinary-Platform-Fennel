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
;; package org.allbinary.logic.math
(var Orientation {})
(tset package.loaded "org.allbinary.logic.math.Orientation" Orientation)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var BasicDecimal (java_lazy "org.allbinary.logic.math.BasicDecimal"))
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
(set Orientation.__index Orientation)
(set Orientation.className "Orientation")
(set Orientation.javaClassName "org.allbinary.logic.math.Orientation")
(fn Orientation._init_fields [self]
  (set self.yaw (BasicDecimal.new 0))
  (set self.pitch (BasicDecimal.new 0))
  (set self.roll (BasicDecimal.new 0)))
(fn Orientation.getInstance [yaw pitch roll]
  (Orientation.SINGLETON.yaw:setint yaw)
  (Orientation.SINGLETON.pitch:setint pitch)
  (Orientation.SINGLETON.roll:setint roll)
  Orientation.SINGLETON)
(fn Orientation._jinit [self yaw pitch roll]
  (Orientation._init_fields self)
  (self.yaw:setint yaw)
  (self.pitch:setint pitch)
  (self.roll:setint roll)
  self)
(fn Orientation.new [...]
  (var self (setmetatable {} Orientation))
  (Orientation._jinit self ...)
  self)
(fn Orientation.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Y: ")
  (stringBuffer:append (tostring self.yaw))
  (stringBuffer:append " P: ")
  (stringBuffer:append (tostring self.pitch))
  (stringBuffer:append " R: ")
  (stringBuffer:append (tostring self.roll))
  (tostring stringBuffer))
(do
  (set Orientation.__tostring (fn [self]
      (self:toString))))
(set Orientation.NONE (Orientation.new 0 0 0))
(set Orientation.SINGLETON (Orientation.new 0 0 0))
Orientation

