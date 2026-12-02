;; Generated Code Do Not Modify
;; package org.allbinary.graphics
(var OpenGLBitmap {})
(tset package.loaded "org.allbinary.graphics.OpenGLBitmap" OpenGLBitmap)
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
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var DisposalUtil (java_lazy "org.allbinary.DisposalUtil"))
(var PlatformBitmapBase (require "org.allbinary.platform.graphics.PlatformBitmapBase"))
(var SwtImmutableImage (java_lazy "org.microemu.device.swt.SwtImmutableImage"))
(var SwtMutableImage (java_lazy "org.microemu.device.swt.SwtMutableImage"))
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
(set OpenGLBitmap.__index OpenGLBitmap)
(set OpenGLBitmap.className "OpenGLBitmap")
(set OpenGLBitmap.javaClassName "org.allbinary.graphics.OpenGLBitmap")
(setmetatable OpenGLBitmap {"__index" PlatformBitmapBase})
(fn OpenGLBitmap._init_fields [self]
  (if (= self.image nil)
    (do
      (set self.image nil))))
(fn OpenGLBitmap._jinit [self bitmap]
  (java_super_init PlatformBitmapBase self)
  (OpenGLBitmap._init_fields self)
  (set self.image bitmap)
  self)
(fn OpenGLBitmap.new [...]
  (var self (setmetatable {} OpenGLBitmap))
  (OpenGLBitmap._jinit self ...)
  self)
(fn OpenGLBitmap.getImage [self]
  self.image)
(java_overload OpenGLBitmap "getImage" 0)
(fn OpenGLBitmap.getDepth [self]
  (if (self.image:isMutable)
    (do
      (var mutableImage self.image)
      (mutableImage:getDepth))
    (do
      (var immutableImage self.image)
      (immutableImage:getDepth))))
(java_overload OpenGLBitmap "getDepth" 0)
(fn OpenGLBitmap.getPixels [self pixels offset stride x y width height]
  (if (self.image:isMutable)
    (do
      (var mutableImage self.image)
      (mutableImage:getRGB pixels offset stride x y width height))
    (do
      (var immutableImage self.image)
      (immutableImage:getRGB pixels offset stride x y width height))))
(do
  (java_overload OpenGLBitmap "getPixels" 7 (fn [java_a1 java_a2 java_a3 java_a4 java_a5 java_a6 java_a7]
      (and (and (and (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (or (= java_a1.jt nil) (= java_a1.jt "I"))) (or (= (. java_a1 1) nil) (= (math.type (. java_a1 1)) "integer"))))) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number")) (= (type java_a5) "number")) (= (type java_a6) "number")) (= (type java_a7) "number")))))
(fn OpenGLBitmap.setPixels [self pixels offset stride x y width height]
  (self.image:setRGB2 pixels offset height x y width height)
  (values))
(do
  (java_overload OpenGLBitmap "setPixels" 7 (fn [java_a1 java_a2 java_a3 java_a4 java_a5 java_a6 java_a7]
      (and (and (and (and (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (or (= java_a1.jt nil) (= java_a1.jt "I"))) (or (= (. java_a1 1) nil) (= (math.type (. java_a1 1)) "integer"))))) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number")) (= (type java_a5) "number")) (= (type java_a6) "number")) (= (type java_a7) "number")))))
(fn OpenGLBitmap.getWidth [self]
  (self.image:getWidth))
(java_overload OpenGLBitmap "getWidth" 0)
(fn OpenGLBitmap.getHeight [self]
  (self.image:getHeight))
(java_overload OpenGLBitmap "getHeight" 0)
(fn OpenGLBitmap.recycle [self]
  (: (DisposalUtil.getInstance) "disposeImage" self.image)
  (values))
(java_overload OpenGLBitmap "recycle" 0)
OpenGLBitmap

