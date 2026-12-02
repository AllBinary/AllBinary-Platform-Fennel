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
(var LayerProcessor {})
(tset package.loaded "org.allbinary.layer.LayerProcessor" LayerProcessor)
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
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LayerProcessorInterface (require "org.allbinary.layer.LayerProcessorInterface"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var LayerManager (java_lazy "org.allbinary.layer.LayerManager"))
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
(set LayerProcessor.__index LayerProcessor)
(set LayerProcessor.className "LayerProcessor")
(set LayerProcessor.javaClassName "org.allbinary.layer.LayerProcessor")
(set LayerProcessor.java_implements " LayerProcessorInterface ")
(do
  (set LayerProcessor.java_interfaces (fn []
      [LayerProcessorInterface])))
(fn LayerProcessor._init_fields [self]
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.layerManager nil)
    (do
      (set self.layerManager nil))))
(fn LayerProcessor._jinit [self layerManager]
  (LayerProcessor._init_fields self)
  (set self.layerManager layerManager)
  self)
(fn LayerProcessor.new [...]
  (var self (setmetatable {} LayerProcessor))
  (LayerProcessor._jinit self ...)
  self)
(fn LayerProcessor.processAt [self allBinaryLayerManager layerInterface index]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(fn LayerProcessor.isProcessorLayer [self layerInterface]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(fn LayerProcessor.getLayerManager [self]
  self.layerManager)
(fn LayerProcessor.process [self allBinaryLayerManager]
  (var layerManager (self:getLayerManager))
  (var size (layerManager:getSize))
  (for [index 0 (- size 1)]
    (self:processAt allBinaryLayerManager (layerManager:getLayerAt index) index)))
LayerProcessor

