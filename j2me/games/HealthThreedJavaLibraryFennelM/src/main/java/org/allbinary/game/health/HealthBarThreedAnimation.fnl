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
;; package org.allbinary.game.health
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var HealthBarThreedAnimation {})
(tset package.loaded "org.allbinary.game.health.HealthBarThreedAnimation" HealthBarThreedAnimation)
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
(var GL10 (java_lazy "javax.microedition.khronos.opengles.GL10"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var ColorBufferList (java_lazy "min3d.core.ColorBufferList"))
(var Number3dBufferList (java_lazy "min3d.core.Number3dBufferList"))
(var Rectangle (java_lazy "min3d.objectPrimitives.Rectangle"))
(var Number3d (java_lazy "min3d.vos.Number3d"))
(var OpenGLESGraphics (java_lazy "org.allbinary.device.OpenGLESGraphics"))
(var Object3dProcessor (java_lazy "org.allbinary.graphics.threed.min3d.renderer.Object3dProcessor"))
(var Object3dProcessorUtil (java_lazy "org.allbinary.graphics.threed.min3d.renderer.Object3dProcessorUtil"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var ViewPositionBase (java_lazy "org.allbinary.view.ViewPositionBase"))
(var HealthBarAnimation (require "org.allbinary.game.health.HealthBarAnimation"))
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
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set HealthBarThreedAnimation.__index HealthBarThreedAnimation)
(set HealthBarThreedAnimation.className "HealthBarThreedAnimation")
(set HealthBarThreedAnimation.javaClassName "org.allbinary.game.health.HealthBarThreedAnimation")
(setmetatable HealthBarThreedAnimation {"__index" HealthBarAnimation})
(fn HealthBarThreedAnimation._init_fields [self]
  (if (= self.rectangle nil)
    (do
      (set self.rectangle nil)))
  (set self.basicColorFactory (BasicColorFactory.getInstance))
  (set self.object3dProcessor (: (Object3dProcessorUtil.getInstance) "getInstanceObject3dProcessor")))
(fn HealthBarThreedAnimation._jinit [self layerInterface location]
  (java_super_init HealthBarAnimation self layerInterface location)
  (HealthBarThreedAnimation._init_fields self)
  (set self.basicColor self.basicColorFactory.GREEN)
  (set self.colorP ((. (require "allbinary_java") "number_value") self.basicColor "intValue"))
  (set self.rectangle (Rectangle.new 0 0 1 1 self.basicColor))
  (self.rectangle:setDoubleSidedEnabled true)
  (self.rectangle:setNormalsEnabled false)
  (self.rectangle:setTexturesEnabled false)
  self)
(fn HealthBarThreedAnimation.new [...]
  (var self (setmetatable {} HealthBarThreedAnimation))
  (HealthBarThreedAnimation._jinit self ...)
  self)
(fn HealthBarThreedAnimation.updateColor [self]
  (var colorBufferList (: (self.rectangle:getVertices) "getColor4BufferList"))
  (var size (colorBufferList:size))
  (do
    (var index size)
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (: colorBufferList "set" index self.basicColor))))
(java_overload HealthBarThreedAnimation "updateColor" 0)
(fn HealthBarThreedAnimation.updateSize [self]
  (var number3dBufferList (: (self.rectangle:getVertices) "getPointsOnFacesNumber3dBufferList"))
  (var width self.x2)
  (var height (* self.thickness 2))
  (var segsH 1)
  (var segsW 1)
  (var row 0)
  (var col 0)
  (var w (+ (java_idiv width segsW) 0.0))
  (var h (+ (java_idiv height segsH) 0.0))
  (var width5 (/ (+ width 0.0) 2.0))
  (var height5 (/ (+ height 0.0) 2.0))
  (var index 0)
  (for [row 0 segsH]
    (for [col 0 segsW]
      (: number3dBufferList "set" ((fn []
      (var value index)
      (set index (+ value 1))
      value)) (- (* (+ col 0.0) w) width5) (- (* (+ row 0.0) h) height5) 0.0))))
(java_overload HealthBarThreedAnimation "updateSize" 0)
(fn HealthBarThreedAnimation.onHealthChange [self newX2]
  ((java_super HealthBarAnimation "onHealthChange" 1) self newX2)
  (self:updateColor)
  (self:updateSize)
  (values))
(do
  (java_overload HealthBarThreedAnimation "onHealthChange" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn HealthBarThreedAnimation.paintThreedXYZ [self graphics x y z]
  (var openGLESGraphics graphics)
  (var gl (openGLESGraphics:getGl10))
  (var viewPosition (self.allbinaryLayer:getViewPosition))
  (var positionNumber3d (self.rectangle:getPosition))
  (set positionNumber3d.x (- (+ (viewPosition:getX) 0.0)))
  (set positionNumber3d.z (- (+ (viewPosition:getY) 0.0)))
  (set positionNumber3d.y (+ (viewPosition:getZ) (self.allbinaryLayer:getHeight)))
  (self.object3dProcessor:drawObject gl self.rectangle)
  (values))
(do
  (java_overload HealthBarThreedAnimation "paintThreedXYZ" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number")))))
HealthBarThreedAnimation

