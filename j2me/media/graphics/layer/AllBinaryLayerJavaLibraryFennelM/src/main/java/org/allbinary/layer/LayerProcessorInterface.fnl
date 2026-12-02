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
;; package org.allbinary.layer
(var LayerProcessorInterface {})
(tset package.loaded "org.allbinary.layer.LayerProcessorInterface" LayerProcessorInterface)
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
(var BasicLayerProcessorInterface (require "org.allbinary.layer.BasicLayerProcessorInterface"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var LayerManager (java_lazy "org.allbinary.layer.LayerManager"))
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
(set LayerProcessorInterface.__index LayerProcessorInterface)
(set LayerProcessorInterface.className "LayerProcessorInterface")
(set LayerProcessorInterface.javaClassName "org.allbinary.layer.LayerProcessorInterface")
(setmetatable LayerProcessorInterface {"__index" BasicLayerProcessorInterface})
(do
  (set LayerProcessorInterface.java_interfaces (fn []
      [BasicLayerProcessorInterface])))
(fn LayerProcessorInterface.getLayerManager [self]
  (error "abstract method getLayerManager")
  (values))
(fn LayerProcessorInterface.processAt [self allBinaryLayerManager layerInterface index]
  (error "abstract method processAt")
  (values))
(fn LayerProcessorInterface.isProcessorLayer [self layerInterface]
  (error "abstract method isProcessorLayer")
  (values))
LayerProcessorInterface

