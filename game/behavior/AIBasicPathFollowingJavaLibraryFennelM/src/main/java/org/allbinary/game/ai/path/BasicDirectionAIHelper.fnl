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
;; package org.allbinary.game.ai.path
(var BasicDirectionAIHelper {})
(tset package.loaded "org.allbinary.game.ai.path.BasicDirectionAIHelper" BasicDirectionAIHelper)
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
(var Canvas (java_lazy "javax.microedition.lcdui.Canvas"))
(var Direction (java_lazy "org.allbinary.direction.Direction"))
(var DirectionFactory (java_lazy "org.allbinary.direction.DirectionFactory"))
(var AngleIncrementInfo (java_lazy "org.allbinary.math.AngleIncrementInfo"))
(var AngleInfo (java_lazy "org.allbinary.math.AngleInfo"))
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
(set BasicDirectionAIHelper.__index BasicDirectionAIHelper)
(set BasicDirectionAIHelper.className "BasicDirectionAIHelper")
(set BasicDirectionAIHelper.javaClassName "org.allbinary.game.ai.path.BasicDirectionAIHelper")
(fn BasicDirectionAIHelper._init_fields [self]
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.angleInfo nil)
    (do
      (set self.angleInfo nil))))
(fn BasicDirectionAIHelper._jinit [self name angleInfo]
  (BasicDirectionAIHelper._init_fields self)
  (set self.name_f name)
  (set self.angleInfo angleInfo)
  self)
(fn BasicDirectionAIHelper.new [...]
  (var self (setmetatable {} BasicDirectionAIHelper))
  (BasicDirectionAIHelper._jinit self ...)
  self)
(fn BasicDirectionAIHelper.turnAI [self frame]
  (var keyDirection (- 1))
  (var directionAngle (: (self.angleInfo:getAngleIncrementInfo) "getFrameAngle" frame))
  (var angle (self.angleInfo:getAngle))
  (var degrees (math.abs (- directionAngle angle)))
  (if (< degrees 180)
    (do
      (if (> angle directionAngle)
        (do
          (set keyDirection Canvas.LEFT)) (< angle directionAngle)
        (do
          (set keyDirection Canvas.RIGHT))))
    (do
      (if (> angle directionAngle)
        (do
          (set keyDirection Canvas.RIGHT)) (< angle directionAngle)
        (do
          (set keyDirection Canvas.LEFT)))))
  keyDirection)
(fn BasicDirectionAIHelper.getAIKeyPressed [self frame]
  (var angle (java_int (: (self.angleInfo:getAngleIncrementInfo) "getFrameAngle" ((. (require "allbinary_java") "number_value") frame "intValue"))))
  (if (not (rawequal (self.angleInfo:getAngle) angle))
    (do
      (self:turnAI ((. (require "allbinary_java") "number_value") frame "intValue")))
    (do
      Canvas.UP)))
(fn BasicDirectionAIHelper.getAIKeyPressedFromDirection [self geographicMapDirectionData]
  (var keyDirection (- 1))
  (var angleIncrementInfo (self.angleInfo:getAngleIncrementInfo))
  (var directionFactory (DirectionFactory.getInstance))
  (if (rawequal geographicMapDirectionData directionFactory.DOWN)
    (do
      (set keyDirection (self:getAIKeyPressed angleIncrementInfo.DOWN_FRAME))) (rawequal geographicMapDirectionData directionFactory.UP)
    (do
      (set keyDirection (self:getAIKeyPressed angleIncrementInfo.UP_FRAME))) (rawequal geographicMapDirectionData directionFactory.LEFT)
    (do
      (set keyDirection (self:getAIKeyPressed angleIncrementInfo.LEFT_FRAME))) (rawequal geographicMapDirectionData directionFactory.RIGHT)
    (do
      (set keyDirection (self:getAIKeyPressed angleIncrementInfo.RIGHT_FRAME))))
  keyDirection)
(fn BasicDirectionAIHelper.getAngleInfoP [self]
  self.angleInfo)
(fn BasicDirectionAIHelper.getName [self]
  self.name_f)
BasicDirectionAIHelper

