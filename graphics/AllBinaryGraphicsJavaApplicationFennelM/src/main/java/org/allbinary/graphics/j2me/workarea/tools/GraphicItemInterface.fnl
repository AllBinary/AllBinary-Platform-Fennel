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
(var GraphicItemInterface {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface" GraphicItemInterface)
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
(var MutableTreeNode (java_lazy "javax.swing.tree.MutableTreeNode"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var CanvasDom (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.CanvasDom"))
(var IntegerDimension (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var KeyEvent (java_lazy "java.awt.event.KeyEvent"))
(var MouseEvent (java_lazy "java.awt.event.MouseEvent"))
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
(set GraphicItemInterface.__index GraphicItemInterface)
(set GraphicItemInterface.className "GraphicItemInterface")
(set GraphicItemInterface.javaClassName "org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface")
(fn GraphicItemInterface.getName [self]
  (error "abstract method getName")
  (values))
(fn GraphicItemInterface.setColor [self color]
  (error "abstract method setColor")
  (values))
(fn GraphicItemInterface.getTreeNode [self]
  (error "abstract method getTreeNode")
  (values))
(fn GraphicItemInterface.getPointsInterface [self]
  (error "abstract method getPointsInterface")
  (values))
(fn GraphicItemInterface.setPointsInterface [self points]
  (error "abstract method setPointsInterface")
  (values))
(fn GraphicItemInterface.isValid [self]
  (error "abstract method isValid")
  (values))
(fn GraphicItemInterface.isActive [self]
  (error "abstract method isActive")
  (values))
(fn GraphicItemInterface.deactivate [self]
  (error "abstract method deactivate")
  (values))
(fn GraphicItemInterface.activate [self]
  (error "abstract method activate")
  (values))
(fn GraphicItemInterface.setFulcrumPoint [self point]
  (error "abstract method setFulcrumPoint")
  (values))
(fn GraphicItemInterface.translate [self x y]
  (error "abstract method translate")
  (values))
(fn GraphicItemInterface.setRotate [self theta]
  (error "abstract method setRotate")
  (values))
(fn GraphicItemInterface.addRotate [self theta]
  (error "abstract method addRotate")
  (values))
(fn GraphicItemInterface.setAngle [self angle]
  (error "abstract method setAngle")
  (values))
(fn GraphicItemInterface.addAngle [self angle]
  (error "abstract method addAngle")
  (values))
(fn GraphicItemInterface.getAngle [self]
  (error "abstract method getAngle")
  (values))
(fn GraphicItemInterface.paint [self g canvasAngle dimension x y]
  (error "abstract method paint")
  (values))
(fn GraphicItemInterface.toDom [self canvasDom]
  (error "abstract method toDom")
  (values))
(fn GraphicItemInterface.removePoint [self]
  (error "abstract method removePoint")
  (values))
(fn GraphicItemInterface.addPoint [self point]
  (error "abstract method addPoint")
  (values))
(fn GraphicItemInterface.mouseClicked [self mouseEvent xPixelsPerCell yPixelsPerCell]
  (error "abstract method mouseClicked")
  (values))
(fn GraphicItemInterface.mouseEntered [self mouseEvent]
  (error "abstract method mouseEntered")
  (values))
(fn GraphicItemInterface.mouseExited [self mouseEvent]
  (error "abstract method mouseExited")
  (values))
(fn GraphicItemInterface.mousePressed [self mouseEvent xPixelsPerCell yPixelsPerCell]
  (error "abstract method mousePressed")
  (values))
(fn GraphicItemInterface.mouseReleased [self mouseEvent xPixelsPerCell yPixelsPerCell]
  (error "abstract method mouseReleased")
  (values))
(fn GraphicItemInterface.mouseDragged [self mouseEvent xPixelsPerCell yPixelsPerCell]
  (error "abstract method mouseDragged")
  (values))
(fn GraphicItemInterface.mouseMoved [self mouseEvent xPixelsPerCell yPixelsPerCell]
  (error "abstract method mouseMoved")
  (values))
(fn GraphicItemInterface.keyPressed [self keyEvent]
  (error "abstract method keyPressed")
  (values))
(fn GraphicItemInterface.keyReleased [self keyEvent]
  (error "abstract method keyReleased")
  (values))
(fn GraphicItemInterface.keyTyped [self keyEvent]
  (error "abstract method keyTyped")
  (values))
(fn GraphicItemInterface.duplicate [self]
  (error "abstract method duplicate")
  (values))
GraphicItemInterface

