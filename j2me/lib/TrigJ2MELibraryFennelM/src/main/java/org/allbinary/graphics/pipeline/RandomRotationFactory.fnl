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
;; package org.allbinary.graphics.pipeline
(var RandomRotationFactory {})
(tset package.loaded "org.allbinary.graphics.pipeline.RandomRotationFactory" RandomRotationFactory)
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
(var MyRandomFactory (java_lazy "org.allbinary.game.rand.MyRandomFactory"))
(var AngleFactory (java_lazy "org.allbinary.math.AngleFactory"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicGraphicsPipeline (java_lazy "org.allbinary.graphics.pipeline.BasicGraphicsPipeline"))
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
(set RandomRotationFactory.__index RandomRotationFactory)
(set RandomRotationFactory.className "RandomRotationFactory")
(set RandomRotationFactory.javaClassName "org.allbinary.graphics.pipeline.RandomRotationFactory")
(fn RandomRotationFactory._init_fields [self]
  (set self.myRandomFactory (MyRandomFactory.getInstance))
  (set self.angleFactory (AngleFactory.getInstance)))
(fn RandomRotationFactory._jinit [self]
  (RandomRotationFactory._init_fields self)
  self)
(fn RandomRotationFactory.new []
  (RandomRotationFactory._jinit (setmetatable {} RandomRotationFactory)))
(fn RandomRotationFactory.getInstance []
  RandomRotationFactory.instance_f)
(fn RandomRotationFactory.getInstanceList [self vector howMuch]
  (var graphicsPipe (BasicGraphicsPipeline.new vector))
  (graphicsPipe:createMatrix)
  (graphicsPipe:rotateToAngle (self.angleFactory:getAt (self:getNextRandomAngle howMuch)))
  (graphicsPipe:getMatrix))
(fn RandomRotationFactory.getNextRandomAngle [self howMuch]
  (self.myRandomFactory:getNextInt (* howMuch 10)))
(set RandomRotationFactory.instance_f (RandomRotationFactory.new))
RandomRotationFactory

