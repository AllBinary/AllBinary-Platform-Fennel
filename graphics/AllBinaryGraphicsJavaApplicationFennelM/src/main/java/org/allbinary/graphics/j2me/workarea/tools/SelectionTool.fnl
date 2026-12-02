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
(var SelectionTool {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.tools.SelectionTool" SelectionTool)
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
(var Graphics (java_lazy "java.awt.Graphics"))
(var HashMap (java_lazy "java.util.HashMap"))
(var MutableTreeNode (java_lazy "javax.swing.tree.MutableTreeNode"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var CanvasDom (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.CanvasDom"))
(var CanvasJPanel (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel"))
(var IntegerDimension (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var RectangleCollisionPointUtil (java_lazy "org.allbinary.math.RectangleCollisionPointUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var KeyEvent (java_lazy "java.awt.event.KeyEvent"))
(var MouseEvent (java_lazy "java.awt.event.MouseEvent"))
(var GraphicItemInterface (require "org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface"))
(var LinesGraphicItem (java_lazy "org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem"))
(var MouseStrings (java_lazy "org.allbinary.graphics.j2me.workarea.tools.MouseStrings"))
(var Points (java_lazy "org.allbinary.graphics.j2me.workarea.tools.Points"))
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
(set SelectionTool.__index SelectionTool)
(set SelectionTool.className "SelectionTool")
(set SelectionTool.javaClassName "org.allbinary.graphics.j2me.workarea.tools.SelectionTool")
(set SelectionTool.java_implements " GraphicItemInterface ")
(do
  (set SelectionTool.java_interfaces (fn []
      [GraphicItemInterface])))
(fn SelectionTool._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.canvasJPanel nil)
    (do
      (set self.canvasJPanel nil)))
  (set self.active true)
  (if (= self.controlIdDown nil)
    (do
      (set self.controlIdDown false)))
  (set self.rectColor (Color.new ((. (require "allbinary_java") "number_value") (. (BasicColorFactory.getInstance) "RED") "intValue")))
  (set self.startPoint (. (PointFactory.getInstance) "ZERO_ZERO"))
  (set self.endPoint self.startPoint))
(fn SelectionTool._jinit [self canvasJPanel]
  (SelectionTool._init_fields self)
  (set self.canvasJPanel canvasJPanel)
  self)
(fn SelectionTool.new [...]
  (var self (setmetatable {} SelectionTool))
  (SelectionTool._jinit self ...)
  self)
(fn SelectionTool.setColor [self color] nil)
(fn SelectionTool.getTreeNode [self]
  nil)
(fn SelectionTool.getPointsInterface [self]
  nil)
(fn SelectionTool.setPointsInterface [self points] nil)
(fn SelectionTool.isValid [self]
  true)
(fn SelectionTool.isActive [self]
  self.active)
(fn SelectionTool.deactivate [self] nil)
(fn SelectionTool.activate [self] nil)
(fn SelectionTool.setFulcrumPoint [self point] nil)
(fn SelectionTool.translate [self x y] nil)
(fn SelectionTool.setRotate [self theta] nil)
(fn SelectionTool.addRotate [self theta] nil)
(fn SelectionTool.setAngle [self angle] nil)
(fn SelectionTool.addAngle [self angle] nil)
(fn SelectionTool.getAngle [self]
  0.0)
(fn SelectionTool.makeSelection [self]
  (var xRect (self:getXRect))
  (var xRect2 (+ (math.abs (- (self.endPoint:getX) (self.startPoint:getX))) xRect))
  (var yRect (self:getYRect))
  (var yRect2 (+ (math.abs (- (self.endPoint:getY) (self.startPoint:getY))) yRect))
  (var hashMap (self.canvasJPanel:getGraphicItemHashMap))
  (var graphicItemArray (: (hashMap:keySet) "toArray"))
  (var size (or graphicItemArray.n (length graphicItemArray)))
  (for [index 0 (- size 1)]
    (var item (hashMap:get (. graphicItemArray (+ index 1))))
    (if (rawequal (item:getName) (LinesGraphicItem.getStaticName))
      (do
        (if (RectangleCollisionPointUtil.allPointsInsideCell xRect yRect xRect2 yRect2 (: (item:getPointsInterface) "getPoints") (self.canvasJPanel:getXPixelsPerWorkAreaPixel) (self.canvasJPanel:getYPixelsPerWorkAreaPixel))
          (do
            (item:setColor Color.YELLOW)
            (item:activate)) (not self.controlIdDown)
          (do
            (item:setColor Color.WHITE)
            (item:deactivate)))))))
(fn SelectionTool.getXRect [self]
  (var xDiff (- (self.endPoint:getX) (self.startPoint:getX)))
  (var xRect (self.startPoint:getX))
  (if (< xDiff 0)
    (do
      (set xRect (self.endPoint:getX))))
  xRect)
(fn SelectionTool.getYRect [self]
  (var yDiff (- (self.endPoint:getY) (self.startPoint:getY)))
  (var yRect (self.startPoint:getY))
  (if (< yDiff 0)
    (do
      (set yRect (self.endPoint:getY))))
  yRect)
(fn SelectionTool.paint [self g canvasAngle dimension x y]
  (g:setColor self.rectColor)
  (var xRect (self:getXRect))
  (var width (math.abs (- (self.endPoint:getX) (self.startPoint:getX))))
  (var yRect (self:getYRect))
  (var height (math.abs (- (self.endPoint:getY) (self.startPoint:getY))))
  (g:drawRect xRect yRect width height)
  (values))
(fn SelectionTool.toDom [self canvasDom]
  nil)
(fn SelectionTool.removePoint [self]
  nil)
(fn SelectionTool.addPoint [self point] nil)
(fn SelectionTool.getName [self]
  SelectionTool.NAME)
(fn SelectionTool.getStaticName []
  SelectionTool.NAME)
(fn SelectionTool.mouseClicked [self mouseEvent xPixelsPerCell yPixelsPerCell] nil)
(fn SelectionTool.mouseMoved [self mouseEvent xPixelsPerCell yPixelsPerCell] nil)
(fn SelectionTool.mouseEntered [self mouseEvent] nil)
(fn SelectionTool.mouseExited [self mouseEvent] nil)
(fn SelectionTool.mousePressed [self mouseEvent xPixelsPerCell yPixelsPerCell]
  (self.logUtil:putF self.commonStrings.START self (. (MouseStrings.getInstance) "MOUSE_PRESSED"))
  (set self.startPoint (: (PointFactory.getInstance) "createXY" (mouseEvent:getX) (mouseEvent:getY)))
  (set self.endPoint self.startPoint))
(fn SelectionTool.mouseReleased [self mouseEvent xPixelsPerCell yPixelsPerCell]
  (self.logUtil:putF self.commonStrings.START self (. (MouseStrings.getInstance) "MOUSE_RELEASED"))
  (set self.endPoint (: (PointFactory.getInstance) "createXY" (mouseEvent:getX) (mouseEvent:getY)))
  (set self.active false)
  (self:makeSelection)
  (values))
(fn SelectionTool.mouseDragged [self mouseEvent xPixelsPerCell yPixelsPerCell]
  (set self.endPoint (: (PointFactory.getInstance) "createXY" (mouseEvent:getX) (mouseEvent:getY))))
(fn SelectionTool.keyPressed [self keyEvent]
  (if (rawequal (keyEvent:getKeyCode) keyEvent.VK_CONTROL)
    (do
      (set self.controlIdDown true))))
(fn SelectionTool.keyReleased [self keyEvent]
  (if (rawequal (keyEvent:getKeyCode) keyEvent.VK_CONTROL)
    (do
      (set self.controlIdDown false))))
(fn SelectionTool.keyTyped [self keyEvent] nil)
(fn SelectionTool.duplicate [self]
  nil)
(set SelectionTool.NAME "Selection Tool")
SelectionTool

