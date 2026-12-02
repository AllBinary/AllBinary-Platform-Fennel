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
;; package org.allbinary.game.displayable.canvas
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var BufferedGameCanvasPaintHelper {})
(tset package.loaded "org.allbinary.game.displayable.canvas.BufferedGameCanvasPaintHelper" BufferedGameCanvasPaintHelper)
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
(var Canvas (java_lazy "javax.microedition.lcdui.Canvas"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var NullCanvas (java_lazy "javax.microedition.lcdui.NullCanvas"))
(var NullImage (java_lazy "javax.microedition.lcdui.NullImage"))
(var Anchor (java_lazy "org.allbinary.graphics.Anchor"))
(var MyCanvas (java_lazy "org.allbinary.graphics.displayable.MyCanvas"))
(var ProcessPaintable (require "org.allbinary.graphics.paint.ProcessPaintable"))
(var CircularIndexUtil (java_lazy "org.allbinary.util.CircularIndexUtil"))
(var AllBinaryGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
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
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_14 false)
  (var jf_val_14 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_14]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_14 true) (set jf_val_14 true))))))
          (if jf_ret_14 jf_val_14
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_16 false)
  (var jf_val_16 nil)
  (var class class)
  (while (and (not jf_ret_16) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_16 true) (set jf_val_16 true)))
    (when (not jf_ret_16)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_16 true) (set jf_val_16 true)))
      (when (not jf_ret_16)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_16]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_16 true) (set jf_val_16 true))))))
        (when (not jf_ret_16)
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
  (if jf_ret_16 jf_val_16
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
(set BufferedGameCanvasPaintHelper.__index BufferedGameCanvasPaintHelper)
(set BufferedGameCanvasPaintHelper.className "BufferedGameCanvasPaintHelper")
(set BufferedGameCanvasPaintHelper.javaClassName "org.allbinary.game.displayable.canvas.BufferedGameCanvasPaintHelper")
(setmetatable BufferedGameCanvasPaintHelper {"__index" ProcessPaintable})
(fn BufferedGameCanvasPaintHelper._init_fields [self]
  (set self.gameCanvas NullCanvas.NULL_CANVAS)
  (set self.offScreenImage (java_new_array nil BufferedGameCanvasPaintHelper.MAX_IMAGES))
  (set self.previousImage NullImage.NULL_IMAGE)
  (set self.circularIndexUtil (CircularIndexUtil.createInstance BufferedGameCanvasPaintHelper.MAX_IMAGES))
  (set self.drawCircularIndexUtil (CircularIndexUtil.createInstanceAt (- BufferedGameCanvasPaintHelper.MAX_IMAGES 1) BufferedGameCanvasPaintHelper.MAX_IMAGES))
  (set self.anchor Anchor.TOP_LEFT))
(fn BufferedGameCanvasPaintHelper._jinit [self gameCanvas]
  (java_super_init ProcessPaintable self)
  (BufferedGameCanvasPaintHelper._init_fields self)
  (error ((. (require "java.lang.Exception") "new") "No Longer Used") 0)
  self)
(fn BufferedGameCanvasPaintHelper.new [...]
  (var self (setmetatable {} BufferedGameCanvasPaintHelper))
  (BufferedGameCanvasPaintHelper._jinit self ...)
  self)
(fn BufferedGameCanvasPaintHelper.process [self]
  (var myCanvas self.gameCanvas)
  (myCanvas:draw (: (. self.offScreenImage (+ (self.circularIndexUtil:getIndex) 1)) "getGraphics"))
  (self.circularIndexUtil:next)
  (self.drawCircularIndexUtil:next)
  (values))
(java_overload BufferedGameCanvasPaintHelper "process" 0)
(fn BufferedGameCanvasPaintHelper.paint [self graphics]
  (set self.previousImage (. self.offScreenImage (+ (self.drawCircularIndexUtil:getIndex) 1)))
  (graphics:drawImage self.previousImage 0 0 self.anchor)
  (values))
(do
  (java_overload BufferedGameCanvasPaintHelper "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(set BufferedGameCanvasPaintHelper.MAX_IMAGES 4)
BufferedGameCanvasPaintHelper

