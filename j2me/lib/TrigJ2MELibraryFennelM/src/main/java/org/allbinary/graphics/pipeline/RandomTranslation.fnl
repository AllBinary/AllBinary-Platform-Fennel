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
(var RandomTranslation {})
(tset package.loaded "org.allbinary.graphics.pipeline.RandomTranslation" RandomTranslation)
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
(set RandomTranslation.__index RandomTranslation)
(set RandomTranslation.className "RandomTranslation")
(set RandomTranslation.javaClassName "org.allbinary.graphics.pipeline.RandomTranslation")
(fn RandomTranslation._jinit [self]
  self)
(fn RandomTranslation.new []
  (RandomTranslation._jinit (setmetatable {} RandomTranslation)))
(fn RandomTranslation.getInstance [vector howMuch]
  (var myRandomFactory (MyRandomFactory.getInstance))
  (var x (- (myRandomFactory:getNextInt howMuch)))
  (var y (myRandomFactory:getNextInt howMuch))
  (var graphicsPipe (BasicGraphicsPipeline.new vector))
  (graphicsPipe:createMatrix)
  (graphicsPipe:translate x y)
  (graphicsPipe:getMatrix))
RandomTranslation

