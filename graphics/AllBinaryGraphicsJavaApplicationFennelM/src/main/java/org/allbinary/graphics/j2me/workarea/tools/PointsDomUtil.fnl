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
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var WorkAreaJPanel (java_lazy "org.allbinary.graphics.j2me.workarea.WorkAreaJPanel"))
(var CanvasDom (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.CanvasDom"))
(var PositionStrings (java_lazy "org.allbinary.math.PositionStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var PointsUtil (java_lazy "org.allbinary.graphics.j2me.workarea.tools.PointsUtil"))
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
(set PointsDomUtil.__index PointsDomUtil)
(set PointsDomUtil.className "PointsDomUtil")
(set PointsDomUtil.javaClassName "org.allbinary.graphics.j2me.workarea.tools.PointsDomUtil")
(fn PointsDomUtil._init_fields [self]
  (set self.LINES "lines")
  (set self.POINTONE "pointOne")
  (set self.POINTTWO "pointTwo")
  (set self.ROTATEDPOINTONE "rotatedPointOne")
  (set self.ROTATEDPOINTTWO "rotatedPointTwo")
  (set self.LINE "line"))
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
      (set index (+ index 1))))
  (while (and (< index size) (< index size2))
    (var lineNode (document:createElement self.LINE))
    (var rotatedSecondPoint (tempPointVector:get index))
    (var secondPoint (pointVector:get index))
    (var pointOneNode (self:getPointNode firstPoint self.POINTONE))
    (var pointTwoNode (self:getPointNode secondPoint self.POINTTWO))
    (var rotatedPointOneNode (self:getPointNode rotatedFirstPoint self.ROTATEDPOINTONE))
    (var rotatedPointTwoNode (self:getPointNode rotatedSecondPoint self.ROTATEDPOINTTWO))
    (lineNode:appendChild pointOneNode)
    (lineNode:appendChild pointTwoNode)
    (lineNode:appendChild rotatedPointOneNode)
    (lineNode:appendChild rotatedPointTwoNode)
    (set firstPoint secondPoint)
    (set rotatedFirstPoint rotatedSecondPoint)
    (linesNode:appendChild lineNode)
    (set index (+ index 1)))
  linesNode)
(fn PointsDomUtil.getPointNode [self point pointName]
  (var document (WorkAreaJPanel.getDocument))
  (var pointNode (document:createElement pointName))
  (var xNode (document:createElement (. (PositionStrings.getInstance) "X")))
  (var xTextNode (document:createTextNode (tostring (point:getX))))
  (xNode:appendChild xTextNode)
  (var yNode (document:createElement (. (PositionStrings.getInstance) "Y")))
  (var yTextNode (document:createTextNode (tostring (point:getY))))
  (yNode:appendChild yTextNode)
  (pointNode:appendChild xNode)
  (pointNode:appendChild yNode)
  pointNode)
(set PointsDomUtil.instance_f (PointsDomUtil.new))
PointsDomUtil

