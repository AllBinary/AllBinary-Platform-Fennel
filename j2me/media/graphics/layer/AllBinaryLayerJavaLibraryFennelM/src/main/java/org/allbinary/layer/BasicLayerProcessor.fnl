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
(var BasicLayerProcessor {})
(tset package.loaded "org.allbinary.layer.BasicLayerProcessor" BasicLayerProcessor)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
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
(set BasicLayerProcessor.__index BasicLayerProcessor)
(set BasicLayerProcessor.className "BasicLayerProcessor")
(set BasicLayerProcessor.javaClassName "org.allbinary.layer.BasicLayerProcessor")
(fn BasicLayerProcessor._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (tset self "list" (BasicArrayListD.new)))
(fn BasicLayerProcessor._jinit [self]
  (BasicLayerProcessor._init_fields self)
  self)
(fn BasicLayerProcessor.new [...]
  (var self (setmetatable {} BasicLayerProcessor))
  (BasicLayerProcessor._jinit self ...)
  self)
(fn BasicLayerProcessor.add [self layerInterface]
  (if (not (pick-values 1 (: (. self "list") "contains" layerInterface)))
    (do
      (: (. self "list") "add" layerInterface))))
(fn BasicLayerProcessor.process [self allBinaryLayerManager]
  (error ((. (require "java.lang.Exception") "new") (. (CommonStrings.getInstance) "NOT_IMPLEMENTED")) 0)
  (values))
(fn BasicLayerProcessor.getList [self]
  (. self "list"))
(set BasicLayerProcessor.NULL_LAYER_PROCESSOR (BasicLayerProcessor.new))
BasicLayerProcessor

