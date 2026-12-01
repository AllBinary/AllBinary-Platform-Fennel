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
;; package org.allbinary.graphics.opengles.renderer
(var EmulatorCustomRenderer {})
(tset package.loaded "org.allbinary.graphics.opengles.renderer.EmulatorCustomRenderer" EmulatorCustomRenderer)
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
(var EGLConfig (java_lazy "javax.microedition.khronos.egl.EGLConfig"))
(var GL10 (java_lazy "javax.microedition.khronos.opengles.GL10"))
(var InitEmulatorFactory (java_lazy "org.allbinary.emulator.InitEmulatorFactory"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var RendererStrings (java_lazy "org.allbinary.graphics.opengles.renderer.RendererStrings"))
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
(fn java_sleep [milliseconds]
  (var finish (+ (os.clock) (/ milliseconds 1000)))
  (while (< (os.clock) finish) nil))
(set EmulatorCustomRenderer.__index EmulatorCustomRenderer)
(set EmulatorCustomRenderer.className "EmulatorCustomRenderer")
(set EmulatorCustomRenderer.javaClassName "org.allbinary.graphics.opengles.renderer.EmulatorCustomRenderer")
(fn EmulatorCustomRenderer._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.renderStrings (RendererStrings.getInstance)))
(fn EmulatorCustomRenderer._jinit [self]
  (EmulatorCustomRenderer._init_fields self)
  self)
(fn EmulatorCustomRenderer.new []
  (EmulatorCustomRenderer._jinit (setmetatable {} EmulatorCustomRenderer)))
(fn EmulatorCustomRenderer.onSurfaceCreated [self gl eglConfig]
  (self.logUtil:putF self.commonStrings.START self self.renderStrings.ON_SURFACE_CREATED)
  (var initEmulatorFactory (InitEmulatorFactory.getInstance))
  (if (not (pick-values 1 (initEmulatorFactory:isInitEmulator)))
    (do
      (var (try_ok try_error try_value) (pcall (fn []
      (var WAIT_FOR_EMULATOR "Waiting on Emulator Initialization")
      (while (not (pick-values 1 (initEmulatorFactory:isInitEmulator)))
        (PreLogUtil.put WAIT_FOR_EMULATOR self self.renderStrings.ON_SURFACE_CREATED)
        ((. (require "java.lang.Thread") "sleep") 180)))))
      (if (not try_ok)
        (do
          (var e try_error)
          (if (not= (type e) "table")
            (do
              (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
          (self.logUtil:put self.commonStrings.EXCEPTION self self.renderStrings.ON_SURFACE_CREATED e))))))
EmulatorCustomRenderer

