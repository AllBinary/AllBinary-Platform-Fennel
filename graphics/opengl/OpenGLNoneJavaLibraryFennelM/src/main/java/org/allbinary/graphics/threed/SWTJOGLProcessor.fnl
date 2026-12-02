;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.graphics.threed
(var SWTJOGLProcessor {})
(tset package.loaded "org.allbinary.graphics.threed.SWTJOGLProcessor" SWTJOGLProcessor)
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
(var Font (java_lazy "javax.microedition.lcdui.Font"))
(var MIDlet (java_lazy "javax.microedition.midlet.MIDlet"))
(var Runnable (require "java.lang.Runnable"))
(var RatioProcessor (java_lazy "org.allbinary.graphics.threed.RatioProcessor"))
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
(set SWTJOGLProcessor.__index SWTJOGLProcessor)
(set SWTJOGLProcessor.className "SWTJOGLProcessor")
(set SWTJOGLProcessor.javaClassName "org.allbinary.graphics.threed.SWTJOGLProcessor")
(set SWTJOGLProcessor.java_implements " Runnable ")
(do
  (set SWTJOGLProcessor.java_interfaces (fn []
      [Runnable])))
(fn SWTJOGLProcessor._jinit [self]
  self)
(fn SWTJOGLProcessor.new []
  (SWTJOGLProcessor._jinit (setmetatable {} SWTJOGLProcessor)))
(fn SWTJOGLProcessor.getInstance []
  SWTJOGLProcessor.instance_f)
(fn SWTJOGLProcessor.init [self display comp] nil)
(fn SWTJOGLProcessor.isHolderCreated [self]
  true)
(fn SWTJOGLProcessor.setRenderer [self renderer] nil)
(fn SWTJOGLProcessor.isJOGL [self]
  false)
(fn SWTJOGLProcessor.createSurface [self] nil)
(fn SWTJOGLProcessor.onSurfaceCreated [self] nil)
(fn SWTJOGLProcessor.onSurfaceChangedForEvent [self event] nil)
(fn SWTJOGLProcessor.onSurfaceChanged [self] nil)
(fn SWTJOGLProcessor.onSurfaceChangedWH [self width height] nil)
(fn SWTJOGLProcessor.addListener [self] nil)
(fn SWTJOGLProcessor.addListeners [self midlet] nil)
(fn SWTJOGLProcessor.run [self] nil)
(fn SWTJOGLProcessor.clear [self] nil)
(fn SWTJOGLProcessor.setCustom [self width height ratio] nil)
(fn SWTJOGLProcessor.setRatioProcessor [self ratioProcessor] nil)
(fn SWTJOGLProcessor.isPortraitRatioProcessor [self]
  true)
(fn SWTJOGLProcessor.charWidth [self font ch]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn SWTJOGLProcessor.charsWidth [self font ch offset length_jf]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn SWTJOGLProcessor.stringWidth [self font str]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn SWTJOGLProcessor.substringWidth [self font str offset len]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(set SWTJOGLProcessor.instance_f (SWTJOGLProcessor.new))
SWTJOGLProcessor

