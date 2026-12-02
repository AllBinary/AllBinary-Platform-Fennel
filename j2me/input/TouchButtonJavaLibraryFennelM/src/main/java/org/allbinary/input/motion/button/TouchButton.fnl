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
;; package org.allbinary.input.motion.button
(var TouchButton {})
(tset package.loaded "org.allbinary.input.motion.button.TouchButton" TouchButton)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var FeaturedAnimationInterfaceFactoryInterfaceFactory (java_lazy "org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory"))
(var CellPosition (java_lazy "org.allbinary.graphics.CellPosition"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var RectangleFactory (java_lazy "org.allbinary.graphics.RectangleFactory"))
(var Paintable (require "org.allbinary.graphics.paint.Paintable"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var TouchButtonInput (java_lazy "org.allbinary.input.motion.button.TouchButtonInput"))
(var TouchButtonResource (java_lazy "org.allbinary.input.motion.button.TouchButtonResource"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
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
  (if jf_ret_8 jf_val_8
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
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(set TouchButton.__index TouchButton)
(set TouchButton.className "TouchButton")
(set TouchButton.javaClassName "org.allbinary.input.motion.button.TouchButton")
(setmetatable TouchButton {"__index" Paintable})
(fn TouchButton._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.touchButtonInput nil)
    (do
      (set self.touchButtonInput nil)))
  (if (= self.animationInterface nil)
    (do
      (set self.animationInterface nil)))
  (if (= self.hintAnimationInterface nil)
    (do
      (set self.hintAnimationInterface nil)))
  (if (= self.rawRectangle nil)
    (do
      (set self.rawRectangle nil)))
  (if (= self.xBorder nil)
    (do
      (set self.xBorder 0)))
  (if (= self.yBorder nil)
    (do
      (set self.yBorder 0)))
  (set self.rectangleP RectangleFactory.SINGLETON)
  (if (= self.cellPositionP nil)
    (do
      (set self.cellPositionP nil)))
  (if (= self.animationX nil)
    (do
      (set self.animationX 0)))
  (if (= self.animationY nil)
    (do
      (set self.animationY 0)))
  (if (= self.hintAnimationY nil)
    (do
      (set self.hintAnimationY 0))))
(fn TouchButton.createButton [touchButtonInput touchButtonResource rawRectangle cellPosition xBorder yBorder]
  (TouchButton.new touchButtonInput (: (: (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance) "get" touchButtonResource.RESOURCE) "getInstance" 0) (: (: (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance) "get" touchButtonResource.HINT) "getInstance" 0) rawRectangle cellPosition xBorder yBorder))
(fn TouchButton._jinit [self touchButtonInput animationInterface hintAnimationInterface rawRectangle cellPosition xBorder yBorder]
  (java_super_init Paintable self)
  (TouchButton._init_fields self)
  (set self.touchButtonInput touchButtonInput)
  (set self.animationInterface animationInterface)
  (set self.hintAnimationInterface hintAnimationInterface)
  (set self.rawRectangle rawRectangle)
  (set self.cellPositionP cellPosition)
  (set self.xBorder xBorder)
  (set self.yBorder yBorder)
  (self:updateRectangle)
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Created: ") "append" (tostring self))) self self.commonStrings.CONSTRUCTOR)
  self)
(fn TouchButton.new [...]
  (var self (setmetatable {} TouchButton))
  (TouchButton._jinit self ...)
  self)
(fn TouchButton.paintHint [self graphics]
  (self.hintAnimationInterface:paintXY graphics self.animationX self.hintAnimationY)
  (values))
(do
  (java_overload TouchButton "paintHint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn TouchButton.paint [self graphics]
  (self.animationInterface:paintXY graphics self.animationX self.animationY)
  (values))
(do
  (java_overload TouchButton "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn TouchButton.updateRectangle [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var pointFactory (PointFactory.getInstance))
      (var x (* (self.rawRectangle:getWidth) (self.cellPositionP:getColumn)))
      (var y (* (self.rawRectangle:getHeight) (self.cellPositionP:getRow)))
      (set self.rectangleP (Rectangle.new (pointFactory:createXY (+ x self.xBorder) (+ y self.yBorder)) (self.rawRectangle:getWidth) (self.rawRectangle:getHeight)))
      (var point (self.rectangleP:getPoint))
      (set self.animationX (point:getX))
      (set self.animationY (point:getY))
      (set self.hintAnimationY (- self.animationY 32)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "updateRectangle" e))))
(java_overload TouchButton "updateRectangle" 0)
(fn TouchButton.getCellPosition [self]
  self.cellPositionP)
(java_overload TouchButton "getCellPosition" 0)
(fn TouchButton.getRectangle [self]
  self.rectangleP)
(java_overload TouchButton "getRectangle" 0)
(fn TouchButton.getTouchButtonInput [self]
  self.touchButtonInput)
(java_overload TouchButton "getTouchButtonInput" 0)
(fn TouchButton.toString [self]
  (var stringBuffer (StringMaker.new))
  (var stringUtil (StringUtil.getInstance))
  (stringBuffer:append "TouchButton: ")
  (stringBuffer:append (stringUtil:toString (self:getRectangle)))
  (stringBuffer:append " CellPosition: ")
  (stringBuffer:append (stringUtil:toString self.cellPositionP))
  (stringBuffer:append " xBorder: ")
  (stringBuffer:appendint self.xBorder)
  (stringBuffer:append " yBorder: ")
  (stringBuffer:appendint self.yBorder)
  (tostring stringBuffer))
(java_overload TouchButton "toString" 0)
(do
  (set TouchButton.__tostring (fn [self]
      (self:toString))))
TouchButton

