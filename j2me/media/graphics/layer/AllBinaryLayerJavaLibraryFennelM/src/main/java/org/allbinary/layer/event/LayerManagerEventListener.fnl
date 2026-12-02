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
;; package org.allbinary.layer.event
(var LayerManagerEventListener {})
(tset package.loaded "org.allbinary.layer.event.LayerManagerEventListener" LayerManagerEventListener)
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
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var LayerManagerEventListenerInterface (require "org.allbinary.layer.event.LayerManagerEventListenerInterface"))
(var LayerManagerEvent (java_lazy "org.allbinary.layer.event.LayerManagerEvent"))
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
(set LayerManagerEventListener.__index LayerManagerEventListener)
(set LayerManagerEventListener.className "LayerManagerEventListener")
(set LayerManagerEventListener.javaClassName "org.allbinary.layer.event.LayerManagerEventListener")
(set LayerManagerEventListener.java_implements " LayerManagerEventListenerInterface ")
(do
  (set LayerManagerEventListener.java_interfaces (fn []
      [LayerManagerEventListenerInterface])))
(fn LayerManagerEventListener._jinit [self]
  self)
(fn LayerManagerEventListener.new []
  (LayerManagerEventListener._jinit (setmetatable {} LayerManagerEventListener)))
(fn LayerManagerEventListener.onEvent [self eventObject] nil)
(fn LayerManagerEventListener.onCreateLayerManagerEvent [self layerManagerEvent] nil)
(fn LayerManagerEventListener.onDeleteLayerManagerEvent [self layerManagerEvent] nil)
LayerManagerEventListener

