;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2003 AllBinary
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
;; package org.allbinary.game.input
(var RTSLayerFormFactory {})
(tset package.loaded "org.allbinary.game.input.RTSLayerFormFactory" RTSLayerFormFactory)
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
(var RTSLayer (java_lazy "org.allbinary.game.layer.RTSLayer"))
(var ScrollSelectionForm (java_lazy "org.allbinary.graphics.form.ScrollSelectionForm"))
(var RTSLayerFormFactoryInterface (require "org.allbinary.game.input.RTSLayerFormFactoryInterface"))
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
(set RTSLayerFormFactory.__index RTSLayerFormFactory)
(set RTSLayerFormFactory.className "RTSLayerFormFactory")
(set RTSLayerFormFactory.javaClassName "org.allbinary.game.input.RTSLayerFormFactory")
(set RTSLayerFormFactory.java_implements " RTSLayerFormFactoryInterface ")
(do
  (set RTSLayerFormFactory.java_interfaces (fn []
      [RTSLayerFormFactoryInterface])))
(fn RTSLayerFormFactory._jinit [self]
  self)
(fn RTSLayerFormFactory.new []
  (RTSLayerFormFactory._jinit (setmetatable {} RTSLayerFormFactory)))
(fn RTSLayerFormFactory.getInstance [self rtsLayer]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
RTSLayerFormFactory

