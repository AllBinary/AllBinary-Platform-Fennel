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
;; package org.allbinary.game.displayable
(var RepaintBehavior {})
(tset package.loaded "org.allbinary.game.displayable.RepaintBehavior" RepaintBehavior)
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
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var OpenGLFeatureFactory (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var NullRunnable (java_lazy "org.allbinary.thread.NullRunnable"))
(var RepaintRunnable (java_lazy "org.allbinary.game.displayable.RepaintRunnable"))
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
(set RepaintBehavior.__index RepaintBehavior)
(set RepaintBehavior.className "RepaintBehavior")
(set RepaintBehavior.javaClassName "org.allbinary.game.displayable.RepaintBehavior")
(fn RepaintBehavior._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.NAME "RepaintBehavior"))
(fn RepaintBehavior._jinit [self]
  (RepaintBehavior._init_fields self)
  self)
(fn RepaintBehavior.new []
  (RepaintBehavior._jinit (setmetatable {} RepaintBehavior)))
(fn RepaintBehavior.getInstance []
  RepaintBehavior.instance_f)
(fn RepaintBehavior.repaint [self canvas] nil)
(fn RepaintBehavior.onChangeRepaint [self canvas]
  (var features (Features.getInstance))
  (var openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
  (if (features:isFeature openGLFeatureFactory.OPENGL)
    (do
      (: (DisplayInfoSingleton.getInstance) "process"))
    (do
      (var thread ((. (require "java.lang.Thread") "new") (RepaintRunnable.new canvas) self.NAME))
      (thread:start))))
(set RepaintBehavior.instance_f (RepaintBehavior.new))
RepaintBehavior

