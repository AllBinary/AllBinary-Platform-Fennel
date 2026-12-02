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
;; package org.allbinary.image.opengles
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var OpenGLESGL11ExtImage {})
(tset package.loaded "org.allbinary.image.opengles.OpenGLESGL11ExtImage" OpenGLESGL11ExtImage)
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
(var GL (java_lazy "javax.microedition.khronos.opengles.GL"))
(var GL10 (java_lazy "javax.microedition.khronos.opengles.GL10"))
(var GL11 (java_lazy "javax.microedition.khronos.opengles.GL11"))
(var GL11Ext (java_lazy "javax.microedition.khronos.opengles.GL11Ext"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var DisplayChangeEvent (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEvent"))
(var OpenGLLogUtil (java_lazy "org.allbinary.graphics.opengles.OpenGLLogUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PlatformBitmapBaseFactory (java_lazy "org.allbinary.platform.graphics.PlatformBitmapBaseFactory"))
(var PlatformTextureBaseFactory (java_lazy "org.allbinary.platform.opengles.PlatformTextureBaseFactory"))
(var OpenGLESImage (require "org.allbinary.image.opengles.OpenGLESImage"))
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
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_20) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_20 true) (set jf_val_20 method)))
    (when (not jf_ret_20)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_20 true) (set jf_val_20 method)))
      (when (not jf_ret_20)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_20 jf_val_20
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
(set OpenGLESGL11ExtImage.__index OpenGLESGL11ExtImage)
(set OpenGLESGL11ExtImage.className "OpenGLESGL11ExtImage")
(set OpenGLESGL11ExtImage.javaClassName "org.allbinary.image.opengles.OpenGLESGL11ExtImage")
(setmetatable OpenGLESGL11ExtImage {"__index" OpenGLESImage})
(fn OpenGLESGL11ExtImage._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.a nil)
    (do
      (set self.a 0)))
  (if (= self.rectangle nil)
    (do
      (set self.rectangle nil))))
(fn OpenGLESGL11ExtImage._jinit [self image bitmapFactory textureFactory]
  (java_super_init OpenGLESImage self image bitmapFactory textureFactory)
  (OpenGLESGL11ExtImage._init_fields self)
  (self:onDisplayChangeEvent (. (DisplayInfoSingleton.getInstance) "displayChangeEvent"))
  (set self.rectangle {"jt" "I" 1 0 2 (self:getHeight) 3 (self:getWidth) 4 (- (self:getHeight))})
  self)
(fn OpenGLESGL11ExtImage.new [...]
  (var self (setmetatable {} OpenGLESGL11ExtImage))
  (OpenGLESGL11ExtImage._jinit self ...)
  self)
(fn OpenGLESGL11ExtImage.onDisplayChangeEvent [self displayChangeEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self "onResize")
      (set self.a (- (: (DisplayInfoSingleton.getInstance) "getLastHeight") (self:getHeight))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "onResize" e))))
(do
  (java_overload OpenGLESGL11ExtImage "onDisplayChangeEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "DisplayChangeEvent"))))))
(tset OpenGLESGL11ExtImage "set" (fn [self gl]
  (self:onDisplayChangeEvent (. (DisplayInfoSingleton.getInstance) "displayChangeEvent"))
  (var gl11 gl)
  (if ((java_super OpenGLESImage "initTexture" 1) self gl11)
    (do
      (self.textureFactory:load gl11 GL10.GL_TEXTURE_2D 0 self 0 true)
      (gl11:glTexParameteriv GL10.GL_TEXTURE_2D GL11Ext.GL_TEXTURE_CROP_RECT_OES self.rectangle 0)
      (gl11:glDisable GL10.GL_TEXTURE_2D)
      (: (OpenGLLogUtil.getInstance) "logError" gl11 self)))))
(do
  (java_overload OpenGLESGL11ExtImage "set" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GL"))))))
(fn OpenGLESGL11ExtImage.draw [self gl x y z]
  (gl:glEnable GL10.GL_TEXTURE_2D)
  (gl:glBindTexture GL10.GL_TEXTURE_2D self.openGLESImageProperties.textureID)
  (var gl11Ext gl)
  (gl11Ext:glDrawTexfOES (+ x 0.0) (+ (- self.a y) 0.0) (+ z 0.0) (+ (self:getWidth) 0.0) (+ (self:getHeight) 0.0))
  (gl:glDisable GL10.GL_TEXTURE_2D)
  (values))
(do
  (java_overload OpenGLESGL11ExtImage "draw" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "GL10"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "number")))))
OpenGLESGL11ExtImage

