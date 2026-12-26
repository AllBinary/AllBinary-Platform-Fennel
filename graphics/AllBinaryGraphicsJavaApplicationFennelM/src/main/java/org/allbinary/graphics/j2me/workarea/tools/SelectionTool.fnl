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
(set SelectionTool.__index SelectionTool)
(set SelectionTool.className "SelectionTool")
(set SelectionTool.javaClassName "org.allbinary.graphics.j2me.workarea.tools.SelectionTool")
(set SelectionTool.java_implements " GraphicItemInterface ")
(do
  (set SelectionTool.java_interfaces (fn []
      [GraphicItemInterface])))
(fn SelectionTool._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pSelectionTool (CommonStrings.getInstance))
  (if (= self.canvasJPanel_pSelectionTool nil)
    (do
      (set self.canvasJPanel_pSelectionTool nil)))
  (set self.active_pSelectionTool true)
  (if (= self.controlIdDown_pSelectionTool nil)
    (do
      (set self.controlIdDown_pSelectionTool false)))
  (set self.rectColor_pSelectionTool (Color.new ((. (require "allbinary_java") "number_value") (. (BasicColorFactory.getInstance) "RED") "intValue")))
  (set self.startPoint_pSelectionTool (. (PointFactory.getInstance) "ZERO_ZERO"))
  (set self.endPoint_pSelectionTool self.startPoint_pSelectionTool))
(fn SelectionTool._jinit [self canvasJPanel]
  (SelectionTool._init_fields self)
  (set self.canvasJPanel_pSelectionTool canvasJPanel)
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
  self.active_pSelectionTool)
(fn SelectionTool.deactivate [self] nil)
(fn SelectionTool.activate [self] nil)
(fn SelectionTool.setFulcrumPoint [self point] nil)
(fn SelectionTool.translate [self x y] nil)
(fn SelectionTool.setRotate [self theta]
  (var theta theta)
  (set theta (+ theta 0.0)))
(fn SelectionTool.addRotate [self theta]
  (var theta theta)
  (set theta (+ theta 0.0)))
(fn SelectionTool.setAngle [self angle]
  (var angle angle)
  (set angle (+ angle 0.0)))
(fn SelectionTool.addAngle [self angle]
  (var angle angle)
  (set angle (+ angle 0.0)))
(fn SelectionTool.getAngle [self]
  0.0)
(fn SelectionTool.makeSelection [self]
  (var xRect (self:getXRect))
  (var xRect2 (- (band (+ (+ (- (band (+ (pick-values 1 (math.abs (- (band (+ (- (self.endPoint_pSelectionTool:getX) (self.startPoint_pSelectionTool:getX)) 0x80000000) 0xFFFFFFFF) 0x80000000))) 0x80000000) 0xFFFFFFFF) 0x80000000) xRect) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var yRect (self:getYRect))
  (var yRect2 (- (band (+ (+ (- (band (+ (pick-values 1 (math.abs (- (band (+ (- (self.endPoint_pSelectionTool:getY) (self.startPoint_pSelectionTool:getY)) 0x80000000) 0xFFFFFFFF) 0x80000000))) 0x80000000) 0xFFFFFFFF) 0x80000000) yRect) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var hashMap (self.canvasJPanel_pSelectionTool:getGraphicItemHashMap))
  (var graphicItemArray (: (hashMap:keySet) "toArray"))
  (var size (or graphicItemArray.n (length graphicItemArray)))
  (for [index 0 (- size 1)]
    (var item (hashMap:get (. graphicItemArray (+ index 1))))
    (if (rawequal (item:getName) (LinesGraphicItem.getStaticName))
      (do
        (if (RectangleCollisionPointUtil.allPointsInsideCell xRect yRect xRect2 yRect2 (: (item:getPointsInterface) "getPoints") (self.canvasJPanel_pSelectionTool:getXPixelsPerWorkAreaPixel) (self.canvasJPanel_pSelectionTool:getYPixelsPerWorkAreaPixel))
          (do
            (item:setColor Color.YELLOW)
            (item:activate)) (not self.controlIdDown_pSelectionTool)
          (do
            (item:setColor Color.WHITE)
            (item:deactivate)))))))
(fn SelectionTool.getXRect [self]
  (var xDiff (- (band (+ (- (self.endPoint_pSelectionTool:getX) (self.startPoint_pSelectionTool:getX)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var xRect (self.startPoint_pSelectionTool:getX))
  (if (< xDiff 0)
    (do
      (set xRect (self.endPoint_pSelectionTool:getX))))
  xRect)
(fn SelectionTool.getYRect [self]
  (var yDiff (- (band (+ (- (self.endPoint_pSelectionTool:getY) (self.startPoint_pSelectionTool:getY)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var yRect (self.startPoint_pSelectionTool:getY))
  (if (< yDiff 0)
    (do
      (set yRect (self.endPoint_pSelectionTool:getY))))
  yRect)
(fn SelectionTool.paint [self g canvasAngle dimension x y]
  (g:setColor self.rectColor_pSelectionTool)
  (var xRect (self:getXRect))
  (var width (- (band (+ (pick-values 1 (math.abs (- (band (+ (- (self.endPoint_pSelectionTool:getX) (self.startPoint_pSelectionTool:getX)) 0x80000000) 0xFFFFFFFF) 0x80000000))) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var yRect (self:getYRect))
  (var height (- (band (+ (pick-values 1 (math.abs (- (band (+ (- (self.endPoint_pSelectionTool:getY) (self.startPoint_pSelectionTool:getY)) 0x80000000) 0xFFFFFFFF) 0x80000000))) 0x80000000) 0xFFFFFFFF) 0x80000000))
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
  (self.logUtil:putF self.commonStrings_pSelectionTool.START self (. (MouseStrings.getInstance) "MOUSE_PRESSED"))
  (set self.startPoint_pSelectionTool (: (PointFactory.getInstance) "createXY" (mouseEvent:getX) (mouseEvent:getY)))
  (set self.endPoint_pSelectionTool self.startPoint_pSelectionTool))
(fn SelectionTool.mouseReleased [self mouseEvent xPixelsPerCell yPixelsPerCell]
  (self.logUtil:putF self.commonStrings_pSelectionTool.START self (. (MouseStrings.getInstance) "MOUSE_RELEASED"))
  (set self.endPoint_pSelectionTool (: (PointFactory.getInstance) "createXY" (mouseEvent:getX) (mouseEvent:getY)))
  (set self.active_pSelectionTool false)
  (self:makeSelection)
  (values))
(fn SelectionTool.mouseDragged [self mouseEvent xPixelsPerCell yPixelsPerCell]
  (set self.endPoint_pSelectionTool (: (PointFactory.getInstance) "createXY" (mouseEvent:getX) (mouseEvent:getY))))
(fn SelectionTool.keyPressed [self keyEvent]
  (if (rawequal (keyEvent:getKeyCode) keyEvent.VK_CONTROL)
    (do
      (set self.controlIdDown_pSelectionTool true))))
(fn SelectionTool.keyReleased [self keyEvent]
  (if (rawequal (keyEvent:getKeyCode) keyEvent.VK_CONTROL)
    (do
      (set self.controlIdDown_pSelectionTool false))))
(fn SelectionTool.keyTyped [self keyEvent] nil)
(fn SelectionTool.duplicate [self]
  nil)
(set SelectionTool.NAME "Selection Tool")
SelectionTool

