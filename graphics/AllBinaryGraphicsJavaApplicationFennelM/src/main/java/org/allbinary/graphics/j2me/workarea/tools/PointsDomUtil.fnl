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
;; package org.allbinary.graphics.j2me.workarea.tools
(var PointsDomUtil {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.tools.PointsDomUtil" PointsDomUtil)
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
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var WorkAreaJPanel (java_lazy "org.allbinary.graphics.j2me.workarea.WorkAreaJPanel"))
(var CanvasDom (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.CanvasDom"))
(var PositionStrings (java_lazy "org.allbinary.math.PositionStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var PointsUtil (java_lazy "org.allbinary.graphics.j2me.workarea.tools.PointsUtil"))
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
(set PointsDomUtil.__index PointsDomUtil)
(set PointsDomUtil.className "PointsDomUtil")
(set PointsDomUtil.javaClassName "org.allbinary.graphics.j2me.workarea.tools.PointsDomUtil")
(fn PointsDomUtil._init_fields [self]
  (set self.LINES "lines")
  (set self.POINTONE "pointOne")
  (set self.POINTTWO "pointTwo")
  (set self.ROTATEDPOINTONE_pPointsDomUtil "rotatedPointOne")
  (set self.ROTATEDPOINTTWO_pPointsDomUtil "rotatedPointTwo")
  (set self.LINE_pPointsDomUtil "line"))
(fn PointsDomUtil._jinit [self]
  (PointsDomUtil._init_fields self)
  self)
(fn PointsDomUtil.new []
  (PointsDomUtil._jinit (setmetatable {} PointsDomUtil)))
(fn PointsDomUtil.getInstance []
  PointsDomUtil.instance_f)
(fn PointsDomUtil.toDom [self canvasDom pointVector]
  (var tempPointVector (: (PointsUtil.getInstance) "doTransforms" pointVector (canvasDom:getAngle) (: (PointFactory.getInstance) "createXY" (: (canvasDom:getDimension) "getWidth") (: (canvasDom:getDimension) "getHeight"))))
  (var document (WorkAreaJPanel.getDocument))
  (var linesNode (document:createElement self.LINES))
  (var size2 (tempPointVector:size))
  (var size (pointVector:size))
  (var firstPoint nil)
  (var rotatedFirstPoint nil)
  (var index 0)
  (if (and (< index size) (< index size2))
    (do
      (set rotatedFirstPoint (tempPointVector:get index))
      (set firstPoint (pointVector:get index))
      (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  (while (and (< index size) (< index size2))
    (var lineNode (document:createElement self.LINE_pPointsDomUtil))
    (var rotatedSecondPoint (tempPointVector:get index))
    (var secondPoint (pointVector:get index))
    (var pointOneNode (self:getPointNode firstPoint self.POINTONE))
    (var pointTwoNode (self:getPointNode secondPoint self.POINTTWO))
    (var rotatedPointOneNode (self:getPointNode rotatedFirstPoint self.ROTATEDPOINTONE_pPointsDomUtil))
    (var rotatedPointTwoNode (self:getPointNode rotatedSecondPoint self.ROTATEDPOINTTWO_pPointsDomUtil))
    (lineNode:appendChild pointOneNode)
    (lineNode:appendChild pointTwoNode)
    (lineNode:appendChild rotatedPointOneNode)
    (lineNode:appendChild rotatedPointTwoNode)
    (set firstPoint secondPoint)
    (set rotatedFirstPoint rotatedSecondPoint)
    (linesNode:appendChild lineNode)
    (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  linesNode)
(fn PointsDomUtil.getPointNode [self point pointName]
  (var document (WorkAreaJPanel.getDocument))
  (var pointNode (document:createElement pointName))
  (var xNode (document:createElement (. (PositionStrings.getInstance) "X")))
  (var xTextNode (document:createTextNode ((. (require "java.lang.Integer") "toString") (point:getX))))
  (xNode:appendChild xTextNode)
  (var yNode (document:createElement (. (PositionStrings.getInstance) "Y")))
  (var yTextNode (document:createTextNode ((. (require "java.lang.Integer") "toString") (point:getY))))
  (yNode:appendChild yTextNode)
  (pointNode:appendChild xNode)
  (pointNode:appendChild yNode)
  pointNode)
(set PointsDomUtil.instance_f (PointsDomUtil.new))
PointsDomUtil

