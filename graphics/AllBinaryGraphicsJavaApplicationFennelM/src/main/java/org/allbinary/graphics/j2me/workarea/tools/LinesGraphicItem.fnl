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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var LinesGraphicItem {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem" LinesGraphicItem)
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
(var Color (java_lazy "java.awt.Color"))
(var Graphics2D (java_lazy "java.awt.Graphics2D"))
(var BasicStroke (java_lazy "java.awt.BasicStroke"))
(var Graphics (java_lazy "java.awt.Graphics"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var DefaultMutableTreeNode (java_lazy "javax.swing.tree.DefaultMutableTreeNode"))
(var MutableTreeNode (java_lazy "javax.swing.tree.MutableTreeNode"))
(var DomHelper (java_lazy "org.allbinary.dom.DomHelper"))
(var GameInputStrings (java_lazy "org.allbinary.game.input.GameInputStrings"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var StatusFactory (java_lazy "org.allbinary.graphics.j2me.StatusFactory"))
(var CanvasDom (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.CanvasDom"))
(var IntegerDimension (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension"))
(var BasicGraphicsPipeline (java_lazy "org.allbinary.graphics.pipeline.BasicGraphicsPipeline"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PositionStrings (java_lazy "org.allbinary.math.PositionStrings"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var KeyEvent (java_lazy "java.awt.event.KeyEvent"))
(var MouseEvent (java_lazy "java.awt.event.MouseEvent"))
(var GraphicItemInterface (require "org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface"))
(var Points (java_lazy "org.allbinary.graphics.j2me.workarea.tools.Points"))
(var PointsDomUtil (java_lazy "org.allbinary.graphics.j2me.workarea.tools.PointsDomUtil"))
(var PointsUtil (java_lazy "org.allbinary.graphics.j2me.workarea.tools.PointsUtil"))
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
(set LinesGraphicItem.__index LinesGraphicItem)
(set LinesGraphicItem.className "LinesGraphicItem")
(set LinesGraphicItem.javaClassName "org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem")
(set LinesGraphicItem.java_implements " GraphicItemInterface ")
(do
  (set LinesGraphicItem.java_interfaces (fn []
      [GraphicItemInterface])))
(fn LinesGraphicItem._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.gameInputStrings (GameInputStrings.getInstance))
  (if (= self.treeNode nil)
    (do
      (set self.treeNode nil)))
  (if (= self.pointTreeNodeVector nil)
    (do
      (set self.pointTreeNodeVector nil)))
  (if (= self.currentMousePoint nil)
    (do
      (set self.currentMousePoint nil)))
  (if (= self.fulcrumPoint nil)
    (do
      (set self.fulcrumPoint nil)))
  (set self.active false)
  (set self.theta 0.0)
  (set self.color (Color.new ((. (require "allbinary_java") "number_value") (. (BasicColorFactory.getInstance) "WHITE") "intValue")))
  (if (= self.points nil)
    (do
      (set self.points nil))))
(fn LinesGraphicItem._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (LinesGraphicItem._new0 self ...)) (= count 1)
    (do
      (LinesGraphicItem._new1 self ...))
    (do
      (error (.. "No constructor of LinesGraphicItem takes " (.. count " arguments")))
      (values))))
(fn LinesGraphicItem.new [...]
  (var self (setmetatable {} LinesGraphicItem))
  (LinesGraphicItem._jinit self ...)
  self)
(fn LinesGraphicItem._new0 [self]
  (LinesGraphicItem._init_fields self)
  (set self.points (Points.new))
  (var (try_ok try_error try_value) (pcall (fn []
      (self:init)
      (set self.active true))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e)))
  self)
(fn LinesGraphicItem._new1 [self linesNode]
  (LinesGraphicItem._init_fields self)
  (set self.points (Points.new))
  (self:init)
  (set self.active false)
  (var lineNodes (: (DomHelper.getInstance) "getWithoutTextNodes" (linesNode:getChildNodes)))
  (var numberOfLines (lineNodes:size))
  (for [index 0 (- numberOfLines 1)]
    (var lineNode (lineNodes:get index))
    (var pointNodes (: (DomHelper.getInstance) "getWithoutTextNodes" (lineNode:getChildNodes)))
    (var pointOneNode (: (DomHelper.getInstance) "searchNodeList" (. (PointsDomUtil.getInstance) "POINTONE") pointNodes))
    (self:addPoint (pointOneNode:getChildNodes))
    (if (rawequal index (- numberOfLines 1))
      (do
        (var pointTwoNode (: (DomHelper.getInstance) "searchNodeList" (. (PointsDomUtil.getInstance) "POINTTWO") pointNodes))
        (self:addPoint (pointTwoNode:getChildNodes)))))
  (if (rawequal numberOfLines 0)
    (do
      (error ((. (require "java.lang.Exception") "new") "Lines node does not contain a line") 0)))
  self)
(fn LinesGraphicItem.init [self]
  (set self.treeNode (DefaultMutableTreeNode.new (+ (. (PointsDomUtil.getInstance) "LINES") LinesGraphicItem.item)))
  (set LinesGraphicItem.item (+ LinesGraphicItem.item 1))
  (self.points:init)
  (set self.pointTreeNodeVector (BasicArrayListD.new))
  (set self.fulcrumPoint (: (PointFactory.getInstance) "createXY" 0 0)))
(fn LinesGraphicItem.translate [self x y]
  (: (StatusFactory.getInstance) "setStatus" (.. ((. (require "allbinary_java") "to_string") "Translating: ") ((. (require "allbinary_java") "to_string") (self.points:getPoints))))
  (var basicGraphicsPipeline (BasicGraphicsPipeline.new (self.points:getPoints)))
  (basicGraphicsPipeline:translate x y)
  (set self.points (Points.new))
  (self.points:addPoints (basicGraphicsPipeline:getMatrix))
  (values))
(fn LinesGraphicItem.setRotate [self theta]
  (var theta theta)
  (while (> theta (* 2 (. (require "java.lang.Math") "PI")))
    (set theta (- theta (* 2 (. (require "java.lang.Math") "PI")))))
  (while (< theta 0.0)
    (set theta (+ theta (* 2 (. (require "java.lang.Math") "PI")))))
  (set self.theta theta))
(fn LinesGraphicItem.addRotate [self theta]
  (self:setRotate (+ self.theta theta))
  (values))
(fn LinesGraphicItem.setAngle [self angle]
  (self:setRotate (math.rad angle))
  (values))
(fn LinesGraphicItem.addAngle [self angle]
  (self:setRotate (+ self.theta (math.rad angle)))
  (values))
(fn LinesGraphicItem.getTreeNode [self]
  self.treeNode)
(fn LinesGraphicItem.getName [self]
  LinesGraphicItem.NAME)
(fn LinesGraphicItem.getStaticName []
  LinesGraphicItem.NAME)
(fn LinesGraphicItem.addPoint_j1_1 [self pointNodes]
  (var list_jf (: (DomHelper.getInstance) "getWithoutTextNodes" pointNodes))
  (var xNode (: (DomHelper.getInstance) "searchNodeList" (. (PositionStrings.getInstance) "X") list_jf))
  (var xTextNode (xNode:getFirstChild))
  (var xInteger (xTextNode:getNodeValue))
  (var yNode (: (DomHelper.getInstance) "searchNodeList" (. (PositionStrings.getInstance) "Y") list_jf))
  (var yTextNode (yNode:getFirstChild))
  (var yInteger (yTextNode:getNodeValue))
  (var point (: (PointFactory.getInstance) "createXY" ((. (require "allbinary_java") "number_value") xInteger "intValue") ((. (require "allbinary_java") "number_value") yInteger "intValue")))
  (self:addPoint point)
  (values))
(fn LinesGraphicItem.addPoint_j1_2 [self point]
  (: (self.points:getPoints) "add" point)
  (self.logUtil:putF (tostring point) self "addPoint")
  (self.pointTreeNodeVector:add (DefaultMutableTreeNode.new (tostring point)))
  (self.treeNode:add (self.pointTreeNodeVector:get (- (self.pointTreeNodeVector:size) 1)))
  (values))
(fn LinesGraphicItem.addPoint [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:addPoint_j1 ...))
    (do
      (error (.. "No method addPoint takes " (.. count " arguments")))
      (values))))
(set LinesGraphicItem.addPoint__jdispatcher LinesGraphicItem.addPoint)
(fn LinesGraphicItem.addPoint_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "NodeList")))
    (do
      (LinesGraphicItem.addPoint_j1_1 self ...))
    (do
      (LinesGraphicItem.addPoint_j1_2 self ...))))
(fn LinesGraphicItem.removePoint [self]
  (var point nil)
  (if (> (self.points:getSize) 0)
    (do
      (var lastPoint (- (self.points:getSize) 1))
      (set point (: (self.points:getPoints) "removeAt" lastPoint))
      (var index (- (self.pointTreeNodeVector:size) 1))
      (if (> index 0)
        (do
          (self.treeNode:remove (self.pointTreeNodeVector:get index))
          (self.pointTreeNodeVector:remove index)))))
  point)
(fn LinesGraphicItem.isActive [self]
  self.active)
(fn LinesGraphicItem.deactivate [self]
  (set self.active false))
(fn LinesGraphicItem.activate [self]
  (set self.active true))
(fn LinesGraphicItem.duplicatePoints [self list_jf]
  (var size (list_jf:size))
  (for [index 0 (- size 1)]
    (var point (list_jf:get index))
    (if (not (rawequal point nil))
      (do
        (: (self.points:getPoints) "add" (: (PointFactory.getInstance) "createXY" (point:getX) (point:getY)))
        (self.pointTreeNodeVector:add (DefaultMutableTreeNode.new (tostring point)))
        (self.treeNode:add (self.pointTreeNodeVector:get (- (self.pointTreeNodeVector:size) 1)))))))
(fn LinesGraphicItem.duplicate [self]
  (var linesGraphicItem (LinesGraphicItem.new))
  (linesGraphicItem:duplicatePoints (self.points:getPoints))
  (linesGraphicItem:deactivate)
  linesGraphicItem)
(fn LinesGraphicItem.getAngle [self]
  (math.deg self.theta))
(fn LinesGraphicItem.setFulcrumPoint [self point]
  (set self.fulcrumPoint point))
(fn LinesGraphicItem.paint [self g canvasAngle dimension x y]
  (var (try_ok try_error try_value) (pcall (fn []
      (var graphics g)
      (graphics:setColor (self:getColor))
      (graphics:setStroke (BasicStroke.new x))
      (if (and (self:isActive) (not (rawequal self.currentMousePoint nil)))
        (do
          (: (self.points:getPoints) "add" self.currentMousePoint)))
      (var tempPointVector (: (PointsUtil.getInstance) "doTransforms" (self.points:getPoints) canvasAngle (: (PointFactory.getInstance) "createXY" (dimension:getWidth) (dimension:getHeight))))
      (if (and (self:isActive) (not (rawequal self.currentMousePoint nil)))
        (do
          (set self.currentMousePoint (: (self.points:getPoints) "removeAt" (- (self.points:getSize) 1)))))
      (var size (tempPointVector:size))
      (var firstPoint nil)
      (if (> size 0)
        (do
          (set firstPoint (tempPointVector:get 0))))
      (for [index 1 (- size 1)]
        (var secondPoint (tempPointVector:get index))
        (graphics:drawLine (- (* (firstPoint:getX) x) (pick-values 1 (java_idiv x 4))) (- (* (firstPoint:getY) y) (pick-values 1 (java_idiv y 4))) (- (* (secondPoint:getX) x) (pick-values 1 (java_idiv x 4))) (- (* (secondPoint:getY) y) (pick-values 1 (java_idiv y 4))))
        (set firstPoint secondPoint)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "mouseMoved" e))))
(fn LinesGraphicItem.toDom [self canvasDom]
  (: (PointsDomUtil.getInstance) "toDom" canvasDom (self.points:getPoints)))
(fn LinesGraphicItem.isValid [self]
  (self.points:isValid))
(fn LinesGraphicItem.getPointsInterface [self]
  self.points)
(fn LinesGraphicItem.setPointsInterface [self points]
  (set self.points points))
(fn LinesGraphicItem.getColor [self]
  self.color)
(fn LinesGraphicItem.setColor [self color]
  (set self.color color))
(fn LinesGraphicItem.mouseClicked [self mouseEvent x y]
  (var (try_ok try_error try_value) (pcall (fn []
      (var mousePoint (: (PointFactory.getInstance) "createXY" (. (mouseEvent:getPoint) "x") (. (mouseEvent:getPoint) "y")))
      (if (rawequal (band (mouseEvent:getModifiers) mouseEvent.BUTTON1_MASK) mouseEvent.BUTTON1_MASK)
        (do
          (var point (: (PointFactory.getInstance) "createXY" (/ (mousePoint:getX) x) (/ (mousePoint:getY) y)))
          (: (StatusFactory.getInstance) "setStatus" (.. ((. (require "allbinary_java") "to_string") "Line Point Added: ") ((. (require "allbinary_java") "to_string") (tostring point))))
          (self:addPoint point)) (rawequal (band (mouseEvent:getModifiers) mouseEvent.BUTTON3_MASK) mouseEvent.BUTTON3_MASK)
        (do
          (: (StatusFactory.getInstance) "setStatus" "Line Point Removed")
          (self:removePoint)))
      (set self.currentMousePoint mousePoint))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "mouseMoved" e))))
(fn LinesGraphicItem.mouseEntered [self mouseEvent] nil)
(fn LinesGraphicItem.mouseExited [self mouseEvent] nil)
(fn LinesGraphicItem.mousePressed [self mouseEvent xPixelsPerCell yPixelsPerCell] nil)
(fn LinesGraphicItem.mouseReleased [self mouseEvent xPixelsPerCell yPixelsPerCell] nil)
(fn LinesGraphicItem.mouseDragged [self mouseEvent xPixelsPerCell yPixelsPerCell] nil)
(fn LinesGraphicItem.mouseMoved [self mouseEvent x y]
  (var (try_ok try_error try_value) (pcall (fn []
      (var mousePoint (: (PointFactory.getInstance) "createXY" (. (mouseEvent:getPoint) "x") (. (mouseEvent:getPoint) "y")))
      (var point (: (PointFactory.getInstance) "createXY" (/ (mousePoint:getX) x) (/ (mousePoint:getY) y)))
      (set self.currentMousePoint point))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "mouseMoved" e))))
(fn LinesGraphicItem.keyPressed [self keyEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      (var keyCode (keyEvent:getKeyCode))
      (if (rawequal keyCode keyEvent.VK_ESCAPE)
        (do
          (: (StatusFactory.getInstance) "setStatus" "Deactivated")
          (self:deactivate)) (rawequal keyCode keyEvent.VK_UP)
        (do
          (self:translate 0 (- 1))) (rawequal keyCode keyEvent.VK_DOWN)
        (do
          (self:translate 0 1)) (rawequal keyCode keyEvent.VK_LEFT)
        (do
          (self:translate (- 1) 0)) (rawequal keyCode keyEvent.VK_RIGHT)
        (do
          (self:translate 1 0))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.gameInputStrings.KEY_PRESSED e))))
(fn LinesGraphicItem.keyReleased [self keyEvent] nil)
(fn LinesGraphicItem.keyTyped [self keyEvent] nil)
(set LinesGraphicItem.RECT "rect")
(set LinesGraphicItem.ARC "arc")
(set LinesGraphicItem.STRING "string")
(set LinesGraphicItem.CHAR "char")
(set LinesGraphicItem.IMAGE "image")
(set LinesGraphicItem.item 0)
(set LinesGraphicItem.NAME "Line Tool")
LinesGraphicItem

