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
;; package org.allbinary.graphics.j2me.workarea.canvas
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CanvasDom {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.canvas.CanvasDom" CanvasDom)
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
(var VectorCenterGenerator (java_lazy "org.allbinary.animation.vector.VectorCenterGenerator"))
(var DomHelper (java_lazy "org.allbinary.dom.DomHelper"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var GraphicsStrings (java_lazy "org.allbinary.graphics.GraphicsStrings"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var WorkAreaJPanel (java_lazy "org.allbinary.graphics.j2me.workarea.WorkAreaJPanel"))
(var GraphicItemFactory (java_lazy "org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory"))
(var GraphicItemInterface (java_lazy "org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface"))
(var LinesGraphicItem (java_lazy "org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var CanvasJPanel (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel"))
(var Grid (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.Grid"))
(var IntegerDimension (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_13 jf_val_13
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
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
(set CanvasDom.__index CanvasDom)
(set CanvasDom.className "CanvasDom")
(set CanvasDom.javaClassName "org.allbinary.graphics.j2me.workarea.canvas.CanvasDom")
(fn CanvasDom._init_fields [self]
  (set self.graphicsStrings_pCanvasDom (GraphicsStrings.getInstance))
  (if (= self.graphicItemHashMap_pCanvasDom nil)
    (do
      (set self.graphicItemHashMap_pCanvasDom nil)))
  (if (= self.angle_pCanvasDom nil)
    (do
      (set self.angle_pCanvasDom 0.0)))
  (if (= self.dimension_pCanvasDom nil)
    (do
      (set self.dimension_pCanvasDom nil)))
  (if (= self.grid_pCanvasDom nil)
    (do
      (set self.grid_pCanvasDom nil))))
(fn CanvasDom._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (CanvasDom._new1 self ...))
    (do
      (error (.. "No constructor of CanvasDom takes " (.. count " arguments")))
      (values))))
(fn CanvasDom.new [...]
  (var self (setmetatable {} CanvasDom))
  (CanvasDom._jinit self ...)
  self)
(fn CanvasDom._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "Node")))
    (do
      (CanvasDom._new1_1 self ...))
    (do
      (CanvasDom._new1_2 self ...))))
(fn CanvasDom._new1_1 [self canvasNode]
  (CanvasDom._init_fields self)
  (set self.grid_pCanvasDom (Grid.new))
  (set self.grid_pCanvasDom.grid (: (PointFactory.getInstance) "createXY" 0 0))
  (set self.dimension_pCanvasDom (IntegerDimension.new 0 0))
  (var name (canvasNode:getNodeName))
  (if (rawequal (or (or (and (< name CanvasDom.FRAME) (- 1)) (and (> name CanvasDom.FRAME) 1)) 0) 0)
    (do
      (set self.graphicItemHashMap_pCanvasDom (: (StdUtil.getInstance) "createHashMap"))
      (var angleNode (: (DomHelper.getInstance) "searchNodeList" CanvasDom.ROTATE (canvasNode:getChildNodes)))
      (var angleTextNode (angleNode:getFirstChild))
      (var angle (+ (angleTextNode:getNodeValue) 0.0))
      (self:setAngle angle)
      (var sizeNode (: (DomHelper.getInstance) "searchNodeList" CanvasDom.SIZE (canvasNode:getChildNodes)))
      (var xNode (: (DomHelper.getInstance) "searchNodeList" CanvasDom.X (sizeNode:getChildNodes)))
      (var xTextNode (xNode:getFirstChild))
      (var x ((. (require "allbinary_java") "number_value") (xTextNode:getNodeValue) "intValue"))
      (var yNode (: (DomHelper.getInstance) "searchNodeList" CanvasDom.Y (sizeNode:getChildNodes)))
      (var yTextNode (yNode:getFirstChild))
      (var y ((. (require "allbinary_java") "number_value") (yTextNode:getNodeValue) "intValue"))
      (self:setWorkArea x y)
      (var zoomNode (: (DomHelper.getInstance) "searchNodeList" CanvasDom.ZOOM (canvasNode:getChildNodes)))
      (var zoomTextNode (zoomNode:getFirstChild))
      (self.grid_pCanvasDom:setZoom ((. (require "allbinary_java") "number_value") (zoomTextNode:getNodeValue) "intValue"))
      (var gridNode (: (DomHelper.getInstance) "searchNodeList" CanvasDom.GRID (canvasNode:getChildNodes)))
      (var gridSizeNode (: (DomHelper.getInstance) "searchNodeList" CanvasDom.SIZE (gridNode:getChildNodes)))
      (var gridXNode (: (DomHelper.getInstance) "searchNodeList" CanvasDom.X (gridSizeNode:getChildNodes)))
      (var gridXTextNode (gridXNode:getFirstChild))
      (var gridX ((. (require "allbinary_java") "number_value") (gridXTextNode:getNodeValue) "intValue"))
      (var gridYNode (: (DomHelper.getInstance) "searchNodeList" CanvasDom.Y (gridSizeNode:getChildNodes)))
      (var gridYTextNode (gridYNode:getFirstChild))
      (var gridY ((. (require "allbinary_java") "number_value") (gridYTextNode:getNodeValue) "intValue"))
      (self:setGrid gridX gridY)
      (var enableNode (: (DomHelper.getInstance) "searchNodeList" CanvasDom.ENABLED (gridNode:getChildNodes)))
      (var enableTextNode (enableNode:getFirstChild))
      (self.grid_pCanvasDom:showGrid (enableTextNode:getNodeValue))
      (var possibleNode (: (DomHelper.getInstance) "searchNodeList" CanvasDom.POSSIBLE (gridNode:getChildNodes)))
      (var possibleTextNode (possibleNode:getFirstChild))
      (set self.grid_pCanvasDom.isGridPossible_f (possibleTextNode:getNodeValue))
      (var graphicItemNodeList (: (DomHelper.getInstance) "getChildrenWithoutTextNodes" CanvasDom.GRAPHICITEMS (canvasNode:getChildNodes)))
      (if (not (rawequal graphicItemNodeList nil))
        (do
          (set self.graphicItemHashMap_pCanvasDom (: (GraphicItemFactory.getInstance) "getInstance" graphicItemNodeList)))))
    (do
      (error ((. (require "java.lang.Exception") "new") (.. "Frame Element Not Found but Found: " ((. (require "allbinary_java") "to_string") name))) 0)))
  self)
(fn CanvasDom._new1_2 [self canvasJPanel]
  (CanvasDom._init_fields self)
  (set self.angle_pCanvasDom (canvasJPanel:getAngle))
  (set self.graphicItemHashMap_pCanvasDom (canvasJPanel:getGraphicItemHashMap))
  (set self.dimension_pCanvasDom (canvasJPanel:getCanvasDimension))
  (set self.grid_pCanvasDom (Grid.new (canvasJPanel:getGrid)))
  (set self.angle_pCanvasDom (canvasJPanel:getAngle))
  self)
(fn CanvasDom.getAngle [self]
  self.angle_pCanvasDom)
(fn CanvasDom.getGraphicItemHashMap [self]
  self.graphicItemHashMap_pCanvasDom)
(fn CanvasDom.setAngle [self angle]
  (var angle angle)
  (set angle (+ angle 0.0))
  (set self.angle_pCanvasDom angle))
(fn CanvasDom.setWorkArea [self x y]
  (self:setDimension (IntegerDimension.new x y))
  (values))
(fn CanvasDom.setGrid [self gridX gridY]
  (set self.grid_pCanvasDom.grid (: (PointFactory.getInstance) "createXY" gridX gridY)))
(fn CanvasDom.getPointNode [self point pointName]
  (var document (WorkAreaJPanel.getDocument))
  (var pointNode (document:createElement pointName))
  (var xNode (document:createElement CanvasDom.X))
  (var xTextNode (document:createTextNode ((. (require "java.lang.Integer") "toString") (point:getX))))
  (xNode:appendChild xTextNode)
  (var yNode (document:createElement CanvasDom.Y))
  (var yTextNode (document:createTextNode ((. (require "java.lang.Integer") "toString") (point:getY))))
  (yNode:appendChild yTextNode)
  (pointNode:appendChild xNode)
  (pointNode:appendChild yNode)
  pointNode)
(fn CanvasDom.toDom [self]
  (var document (WorkAreaJPanel.getDocument))
  (var frameNode (document:createElement CanvasDom.FRAME))
  (var angleNode (document:createElement CanvasDom.ROTATE))
  (var angleTextNode (document:createTextNode ((. (require "allbinary_java") "to_string") (self:getAngle))))
  (angleNode:appendChild angleTextNode)
  (var sizeNode (self:getPointNode (: (PointFactory.getInstance) "createXY" (: (self:getDimension) "getWidth") (: (self:getDimension) "getHeight")) CanvasDom.SIZE))
  (var zoomNode (document:createElement CanvasDom.ZOOM))
  (var zoomTextNode (document:createTextNode ((. (require "allbinary_java") "to_string") (: (self:getGrid) "getZoom"))))
  (zoomNode:appendChild zoomTextNode)
  (var gridNode (document:createElement CanvasDom.GRID))
  (var gridSizeNode (self:getPointNode (. (self:getGrid) "grid") CanvasDom.SIZE))
  (gridNode:appendChild gridSizeNode)
  (var enableNode (document:createElement CanvasDom.ENABLED))
  (var enableTextNode (document:createTextNode ((. (require "allbinary_java") "to_string") (: (self:getGrid) "isGridOn"))))
  (enableNode:appendChild enableTextNode)
  (gridNode:appendChild enableNode)
  (var possibleNode (document:createElement CanvasDom.POSSIBLE))
  (var possibleTextNode (document:createTextNode ((. (require "allbinary_java") "to_string") (: (self:getGrid) "isGridPossible"))))
  (possibleNode:appendChild possibleTextNode)
  (gridNode:appendChild possibleNode)
  (var realSizeNode (document:createElement CanvasDom.REAL_SIZE))
  (var vectorCenterGenerator (VectorCenterGenerator.new))
  (vectorCenterGenerator:calculate (self:getGraphicItemHashMap))
  (var widthNode (document:createElement self.graphicsStrings_pCanvasDom.WIDTH))
  (var widthTextNode (document:createTextNode ((. (require "java.lang.Integer") "toString") (vectorCenterGenerator:getWidth))))
  (widthNode:appendChild widthTextNode)
  (realSizeNode:appendChild widthNode)
  (var heightNode (document:createElement self.graphicsStrings_pCanvasDom.HEIGHT))
  (var heightTextNode (document:createTextNode ((. (require "java.lang.Integer") "toString") (vectorCenterGenerator:getHeight))))
  (heightNode:appendChild heightTextNode)
  (realSizeNode:appendChild heightNode)
  (frameNode:appendChild angleNode)
  (frameNode:appendChild sizeNode)
  (frameNode:appendChild zoomNode)
  (frameNode:appendChild gridNode)
  (frameNode:appendChild realSizeNode)
  (var graphicItemNode (document:createElement CanvasDom.GRAPHICITEMS))
  (var graphicItemArray (: (: (self:getGraphicItemHashMap) "keySet") "toArray"))
  (var size (or graphicItemArray.n (length graphicItemArray)))
  (for [index 0 (- size 1)]
    (var item (self.graphicItemHashMap_pCanvasDom:get (. graphicItemArray (+ index 1))))
    (if (rawequal (item:getName) (LinesGraphicItem.getStaticName))
      (do
        (if (item:isValid)
          (do
            (graphicItemNode:appendChild (item:toDom self)))))))
  (frameNode:appendChild graphicItemNode)
  frameNode)
(fn CanvasDom.getDimension [self]
  self.dimension_pCanvasDom)
(fn CanvasDom.setDimension [self dimension]
  (set self.dimension_pCanvasDom dimension))
(fn CanvasDom.getGrid [self]
  self.grid_pCanvasDom)
(set CanvasDom.FRAME "frame")
(set CanvasDom.ROTATE "rotate")
(set CanvasDom.SIZE "size")
(set CanvasDom.X "X")
(set CanvasDom.Y "Y")
(set CanvasDom.ZOOM "zoom")
(set CanvasDom.GRID "grid")
(set CanvasDom.ENABLED "enabled")
(set CanvasDom.POSSIBLE "possible")
(set CanvasDom.GRAPHICITEMS "graphicItems")
(set CanvasDom.REAL_SIZE "realSize")
CanvasDom

