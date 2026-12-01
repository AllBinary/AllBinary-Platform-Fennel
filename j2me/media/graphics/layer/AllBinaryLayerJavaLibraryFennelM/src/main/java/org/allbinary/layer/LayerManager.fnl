;; Generated Code Do Not Modify
;; package org.allbinary.layer
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var LayerManager {})
(tset package.loaded "org.allbinary.layer.LayerManager" LayerManager)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var ABSystemWrapper (java_lazy "org.allbinary.logic.ABSystemWrapper"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var Layer (java_lazy "org.allbinary.layer.Layer"))
(var LayerManagerLoggingBase (java_lazy "org.allbinary.layer.LayerManagerLoggingBase"))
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
(set LayerManager.__index LayerManager)
(set LayerManager.className "LayerManager")
(set LayerManager.javaClassName "org.allbinary.layer.LayerManager")
(fn LayerManager._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.systemWrapper (ABSystemWrapper.getInstance))
  (set self.tsUtil (TsUtil.getInstance))
  (if (= self.layerManagerLogging nil)
    (do
      (set self.layerManagerLogging nil)))
  (tset self "list" (BasicArrayListD.new))
  (set self.anyType (SynchObject.new)))
(fn LayerManager._jinit [self layerManagerLogging]
  (LayerManager._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (set self.layerManagerLogging layerManagerLogging)
  self)
(fn LayerManager.new [...]
  (var self (setmetatable {} LayerManager))
  (LayerManager._jinit self ...)
  self)
(fn LayerManager.contains [self layerInterface]
  (: (. self "list") "contains" layerInterface))
(fn LayerManager.update [self layerInterface]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var had (: (. self "list") "remove" layerInterface))
  (if had
    (do
      (var nextLayerInterface nil)
      (var size (: (. self "list") "size"))
      (for [index 0 (- size 1) &until jf_ret_12]
        (set nextLayerInterface (: (. self "list") "get" index))
        (if (> (layerInterface:getZP) (nextLayerInterface:getZP))
          (do
            (: (. self "list") "addAt" index layerInterface)
            (set jf_ret_12 true))))
      (if jf_ret_12 jf_val_12
        (do
        (: (. self "list") "add" layerInterface)
        (values))))
    (values)))
(fn LayerManager.insert [self layerInterface]
  (var jf_ret_14 false)
  (var jf_val_14 nil)
  (var nextLayerInterface nil)
  (var size (: (. self "list") "size"))
  (for [index 0 (- size 1) &until jf_ret_14]
    (set nextLayerInterface (: (. self "list") "get" index))
    (if (> (layerInterface:getZP) (nextLayerInterface:getZP))
      (do
        (self:appendAt layerInterface index)
        (set jf_ret_14 true))))
  (if jf_ret_14 jf_val_14
    (do
    (self:append layerInterface)
    (values))))
(fn LayerManager.append [self layerInterface]
  (self.layerManagerLogging:append layerInterface)
  (: (. self "list") "add" layerInterface)
  (values))
(fn LayerManager.appendAt [self layerInterface index]
  (self.layerManagerLogging:appendAt layerInterface index)
  (: (. self "list") "addAt" index layerInterface)
  (values))
(fn LayerManager.remove [self layerInterface]
  (do
    (self.layerManagerLogging:remove layerInterface)
    (var result (: (. self "list") "remove" layerInterface))
    (self.layerManagerLogging:removeResult self layerInterface result)))
(fn LayerManager.getLayerAt [self index]
  (. (. (. self "list") "objectArray") (+ index 1)))
(fn LayerManager.getSize [self]
  (: (. self "list") "size"))
(fn LayerManager.cleanup [self]
  (do
    (: (. self "list") "clear")
    (self.layerManagerLogging:clear)
    (self.tsUtil:gc)
    (self.tsUtil:gc)))
(fn LayerManager.paint [self g x y]
  (do
    (var comp nil)
    (do
      (var index (: (. self "list") "size"))
      (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
        (set comp (. (. (. self "list") "objectArray") (+ index 1)))
        (if (and (not (rawequal comp nil)) (comp:isVisible))
          (do
            (comp:paint g)))))))
LayerManager

