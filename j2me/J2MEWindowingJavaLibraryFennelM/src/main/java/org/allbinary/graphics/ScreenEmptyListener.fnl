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
(var ScreenEmptyListener {})
(tset package.loaded "org.allbinary.graphics.ScreenEmptyListener" ScreenEmptyListener)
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
(var ScreenListenerInterface (require "org.allbinary.graphics.ScreenListenerInterface"))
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
(set ScreenEmptyListener.__index ScreenEmptyListener)
(set ScreenEmptyListener.className "ScreenEmptyListener")
(set ScreenEmptyListener.javaClassName "org.allbinary.graphics.ScreenEmptyListener")
(set ScreenEmptyListener.java_implements " ScreenListenerInterface ")
(do
  (set ScreenEmptyListener.java_interfaces (fn []
      [ScreenListenerInterface])))
(fn ScreenEmptyListener._jinit [self]
  self)
(fn ScreenEmptyListener.new []
  (ScreenEmptyListener._jinit (setmetatable {} ScreenEmptyListener)))
(fn ScreenEmptyListener.onFullScreen [self isFullScreen] nil)
(fn ScreenEmptyListener.onFullScreenDisplay [self] nil)
ScreenEmptyListener

