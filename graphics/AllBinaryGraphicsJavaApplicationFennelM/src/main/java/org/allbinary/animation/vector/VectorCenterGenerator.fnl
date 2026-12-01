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
;; package org.allbinary.animation.vector
(var VectorCenterGenerator {})
(tset package.loaded "org.allbinary.animation.vector.VectorCenterGenerator" VectorCenterGenerator)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var GraphicItemInterface (java_lazy "org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface"))
(var LinesGraphicItem (java_lazy "org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem"))
(var Points (java_lazy "org.allbinary.graphics.j2me.workarea.tools.Points"))
(var BasicGraphicsPipeline (java_lazy "org.allbinary.graphics.pipeline.BasicGraphicsPipeline"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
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
(set VectorCenterGenerator.__index VectorCenterGenerator)
(set VectorCenterGenerator.className "VectorCenterGenerator")
(set VectorCenterGenerator.javaClassName "org.allbinary.animation.vector.VectorCenterGenerator")
(fn VectorCenterGenerator._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.minX (. (require "java.lang.Integer") "MAX_VALUE"))
  (set self.minY (. (require "java.lang.Integer") "MAX_VALUE"))
  (set self.maxX (. (require "java.lang.Integer") "MIN_VALUE"))
  (set self.maxY (. (require "java.lang.Integer") "MIN_VALUE"))
  (set self.dx 0)
  (set self.dy 0)
  (if (= self.width nil)
    (do
      (set self.width 0)))
  (if (= self.height nil)
    (do
      (set self.height 0))))
(fn VectorCenterGenerator._jinit [self]
  (VectorCenterGenerator._init_fields self)
  self)
(fn VectorCenterGenerator.new [...]
  (var self (setmetatable {} VectorCenterGenerator))
  (VectorCenterGenerator._jinit self ...)
  self)
(fn VectorCenterGenerator.calculate [self hashMap]
  (var graphicItemArray (: (hashMap:keySet) "toArray"))
  (var size (or graphicItemArray.n (length graphicItemArray)))
  (for [index 0 (- size 1)]
    (var item (hashMap:get (. graphicItemArray (+ index 1))))
    (if (rawequal (item:getName) (LinesGraphicItem.getStaticName))
      (do
        (self:getInstance (: (item:getPointsInterface) "getPoints")))))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "minX: ") ((. (require "allbinary_java") "to_string") self.minX))) ((. (require "allbinary_java") "to_string") " minY: "))) ((. (require "allbinary_java") "to_string") self.minY))) ((. (require "allbinary_java") "to_string") " maxX: "))) ((. (require "allbinary_java") "to_string") self.maxX))) ((. (require "allbinary_java") "to_string") " maxY: "))) ((. (require "allbinary_java") "to_string") self.maxY)) self self.commonStrings.GET_INSTANCE)
  (self:setWidth (- self.maxX self.minX))
  (self:setHeight (- self.maxY self.minY))
  (var max (self:getWidth))
  (if (> (self:getHeight) max)
    (do
      (set max (self:getHeight))))
  (var middle (java_idiv max 2))
  (var commonLabels (CommonLabels.getInstance))
  (var s (tostring (: (: (: (: (: (: (: (: (StringMaker.new) "append" commonLabels.WIDTH_LABEL) "appendint" (self:getWidth)) "append" commonLabels.HEIGHT_LABEL) "appendint" (self:getHeight)) "append" " max: ") "appendint" max) "append" " middle: ") "appendint" middle)))
  (self.logUtil:putF s self self.commonStrings.GET_INSTANCE)
  (var currentMiddleX (+ self.minX (java_idiv (self:getWidth) 2)))
  (var currentMiddleY (+ self.minY (java_idiv (self:getHeight) 2)))
  (set self.dx (- middle currentMiddleX))
  (set self.dy (- middle currentMiddleY)))
(fn VectorCenterGenerator.transform [self hashMap]
  (self:calculate hashMap)
  (self.logUtil:putF (tostring (: (: (: (: (StringMaker.new) "append" " dx: ") "appendint" self.dx) "append" " dy: ") "appendint" self.dy)) self self.commonStrings.GET_INSTANCE)
  (var graphicItemArray (: (hashMap:keySet) "toArray"))
  (var size (or graphicItemArray.n (length graphicItemArray)))
  (for [index 0 (- size 1)]
    (var item (hashMap:get (. graphicItemArray (+ index 1))))
    (var list_jf (VectorCenterGenerator.translate (: (item:getPointsInterface) "getPoints") self.dx self.dy))
    (var newPoints (Points.new))
    (newPoints:addPoints list_jf)
    (item:setPointsInterface newPoints)))
(fn VectorCenterGenerator.getInstance [self pointVector]
  (var (try_ok try_error try_value) (pcall (fn []
      (var size (pointVector:size))
      (for [index 0 (- size 1)]
        (var point (pointVector:get index))
        (if (< (point:getX) self.minX)
          (do
            (set self.minX (point:getX))))
        (if (> (point:getX) self.maxX)
          (do
            (set self.maxX (point:getX))))
        (if (< (point:getY) self.minY)
          (do
            (set self.minY (point:getY))))
        (if (> (point:getY) self.maxY)
          (do
            (set self.maxY (point:getY))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.GET_INSTANCE e)
      (error e 0))))
(fn VectorCenterGenerator.translate [list_jf x y]
  (var graphicsPipe (BasicGraphicsPipeline.new list_jf))
  (graphicsPipe:createMatrix)
  (graphicsPipe:translate x y)
  (graphicsPipe:getMatrix))
(fn VectorCenterGenerator.getWidth [self]
  self.width)
(fn VectorCenterGenerator.setWidth [self width]
  (set self.width width))
(fn VectorCenterGenerator.getHeight [self]
  self.height)
(fn VectorCenterGenerator.setHeight [self height]
  (set self.height height))
VectorCenterGenerator

