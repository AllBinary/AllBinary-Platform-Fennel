;; Generated Code Do Not Modify
;; package org.allbinary.game.input.analog
(var AnalogLocationInput {})
(tset package.loaded "org.allbinary.game.input.analog.AnalogLocationInput" AnalogLocationInput)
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
(var CustomGPoint (java_lazy "org.allbinary.graphics.CustomGPoint"))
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
(set AnalogLocationInput.__index AnalogLocationInput)
(set AnalogLocationInput.className "AnalogLocationInput")
(set AnalogLocationInput.javaClassName "org.allbinary.game.input.analog.AnalogLocationInput")
(fn AnalogLocationInput._init_fields [self]
  (if (= self.playerId nil)
    (do
      (set self.playerId 0)))
  (if (= self.customGPoint nil)
    (do
      (set self.customGPoint nil)))
  (if (= self.rz nil)
    (do
      (set self.rz 0)))
  (if (= self.rightTrigger nil)
    (do
      (set self.rightTrigger 0)))
  (if (= self.leftTrigger nil)
    (do
      (set self.leftTrigger 0))))
(fn AnalogLocationInput._jinit [self playerId]
  (AnalogLocationInput._init_fields self)
  (set self.playerId playerId)
  (set self.customGPoint (CustomGPoint.new 0 0 0))
  self)
(fn AnalogLocationInput.new [...]
  (var self (setmetatable {} AnalogLocationInput))
  (AnalogLocationInput._jinit self ...)
  self)
(fn AnalogLocationInput.getPlayerId [self]
  self.playerId)
(fn AnalogLocationInput.getCustomGPoint [self]
  self.customGPoint)
(fn AnalogLocationInput.getRz [self]
  self.rz)
(fn AnalogLocationInput.setRz [self rz]
  (set self.rz rz))
(fn AnalogLocationInput.getRightTrigger [self]
  self.rightTrigger)
(fn AnalogLocationInput.setRightTrigger [self rightTrigger]
  (set self.rightTrigger rightTrigger))
(fn AnalogLocationInput.getLeftTrigger [self]
  self.leftTrigger)
(fn AnalogLocationInput.setLeftTrigger [self leftTrigger]
  (set self.leftTrigger leftTrigger))
(set AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT (AnalogLocationInput.new (- 1)))
AnalogLocationInput

