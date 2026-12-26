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
(set VectorCenterGenerator.__index VectorCenterGenerator)
(set VectorCenterGenerator.className "VectorCenterGenerator")
(set VectorCenterGenerator.javaClassName "org.allbinary.animation.vector.VectorCenterGenerator")
(fn VectorCenterGenerator._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pVectorCenterGenerator (CommonStrings.getInstance))
  (set self.minX (. (require "java.lang.Integer") "MAX_VALUE"))
  (set self.minY (. (require "java.lang.Integer") "MAX_VALUE"))
  (set self.maxX (. (require "java.lang.Integer") "MIN_VALUE"))
  (set self.maxY (. (require "java.lang.Integer") "MIN_VALUE"))
  (set self.dx_pVectorCenterGenerator 0)
  (set self.dy_pVectorCenterGenerator 0)
  (if (= self.width_pVectorCenterGenerator nil)
    (do
      (set self.width_pVectorCenterGenerator 0)))
  (if (= self.height_pVectorCenterGenerator nil)
    (do
      (set self.height_pVectorCenterGenerator 0))))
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
  (self.logUtil:putF (.. "minX: " (.. ((. (require "allbinary_java") "to_string") self.minX) (.. " minY: " (.. ((. (require "allbinary_java") "to_string") self.minY) (.. " maxX: " (.. ((. (require "allbinary_java") "to_string") self.maxX) (.. " maxY: " ((. (require "allbinary_java") "to_string") self.maxY)))))))) self self.commonStrings_pVectorCenterGenerator.GET_INSTANCE)
  (self:setWidth (- (band (+ (- self.maxX self.minX) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (self:setHeight (- (band (+ (- self.maxY self.minY) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var max (self:getWidth))
  (if (> (self:getHeight) max)
    (do
      (set max (self:getHeight))))
  (var middle (java_idiv max 2))
  (var commonLabels (CommonLabels.getInstance))
  (var s ((. (require "allbinary_java") "to_string") (: (: (: (: (: (: (: (: (StringMaker.new) "append" commonLabels.WIDTH_LABEL) "appendint" (self:getWidth)) "append" commonLabels.HEIGHT_LABEL) "appendint" (self:getHeight)) "append" " max: ") "appendint" max) "append" " middle: ") "appendint" middle)))
  (self.logUtil:putF s self self.commonStrings_pVectorCenterGenerator.GET_INSTANCE)
  (var currentMiddleX (- (band (+ (+ self.minX (java_idiv (self:getWidth) 2)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var currentMiddleY (- (band (+ (+ self.minY (java_idiv (self:getHeight) 2)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.dx_pVectorCenterGenerator (- (band (+ (- middle currentMiddleX) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.dy_pVectorCenterGenerator (- (band (+ (- middle currentMiddleY) 0x80000000) 0xFFFFFFFF) 0x80000000)))
(fn VectorCenterGenerator.transform [self hashMap]
  (self:calculate hashMap)
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" " dx: ") "appendint" self.dx_pVectorCenterGenerator) "append" " dy: ") "appendint" self.dy_pVectorCenterGenerator)) self self.commonStrings_pVectorCenterGenerator.GET_INSTANCE)
  (var graphicItemArray (: (hashMap:keySet) "toArray"))
  (var size (or graphicItemArray.n (length graphicItemArray)))
  (for [index 0 (- size 1)]
    (var item (hashMap:get (. graphicItemArray (+ index 1))))
    (var list_jf (VectorCenterGenerator.translate (: (item:getPointsInterface) "getPoints") self.dx_pVectorCenterGenerator self.dy_pVectorCenterGenerator))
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
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pVectorCenterGenerator.EXCEPTION self self.commonStrings_pVectorCenterGenerator.GET_INSTANCE e)
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn VectorCenterGenerator.translate [list_jf x y]
  (var graphicsPipe (BasicGraphicsPipeline.new list_jf))
  (graphicsPipe:createMatrix)
  (graphicsPipe:translate x y)
  (graphicsPipe:getMatrix))
(fn VectorCenterGenerator.getWidth [self]
  self.width_pVectorCenterGenerator)
(fn VectorCenterGenerator.setWidth [self width]
  (set self.width_pVectorCenterGenerator width))
(fn VectorCenterGenerator.getHeight [self]
  self.height_pVectorCenterGenerator)
(fn VectorCenterGenerator.setHeight [self height]
  (set self.height_pVectorCenterGenerator height))
VectorCenterGenerator

