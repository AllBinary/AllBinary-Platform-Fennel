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
;; package org.allbinary.graphics
(var ScreenListenerHandler {})
(tset package.loaded "org.allbinary.graphics.ScreenListenerHandler" ScreenListenerHandler)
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
(var ScreenEmptyListener (java_lazy "org.allbinary.graphics.ScreenEmptyListener"))
(var ScreenListenerInterface (java_lazy "org.allbinary.graphics.ScreenListenerInterface"))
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
(set ScreenListenerHandler.__index ScreenListenerHandler)
(set ScreenListenerHandler.className "ScreenListenerHandler")
(set ScreenListenerHandler.javaClassName "org.allbinary.graphics.ScreenListenerHandler")
(fn ScreenListenerHandler._init_fields [self]
  (set self.screenListenerInterface (ScreenEmptyListener.new)))
(fn ScreenListenerHandler._jinit [self]
  (ScreenListenerHandler._init_fields self)
  self)
(fn ScreenListenerHandler.new []
  (ScreenListenerHandler._jinit (setmetatable {} ScreenListenerHandler)))
(fn ScreenListenerHandler.getInstance []
  ScreenListenerHandler.instance_f)
(fn ScreenListenerHandler.setListener [self screenListenerInterface]
  (set self.screenListenerInterface screenListenerInterface))
(fn ScreenListenerHandler.fireWithState [self isFullScreen]
  (self.screenListenerInterface:onFullScreen isFullScreen)
  (values))
(fn ScreenListenerHandler.fire [self]
  (self.screenListenerInterface:onFullScreenDisplay)
  (values))
(set ScreenListenerHandler.instance_f (ScreenListenerHandler.new))
ScreenListenerHandler

