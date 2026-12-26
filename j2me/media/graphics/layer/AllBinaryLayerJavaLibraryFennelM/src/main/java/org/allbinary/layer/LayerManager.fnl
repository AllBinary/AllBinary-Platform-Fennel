;; Generated Code Do Not Modify
;; package org.allbinary.layer
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var LayerManager {})
(tset package.loaded "org.allbinary.layer.LayerManager" LayerManager)
(require "java.lang.String")
(fn java_lazy [name]
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set LayerManager.__index LayerManager)
(set LayerManager.className "LayerManager")
(set LayerManager.javaClassName "org.allbinary.layer.LayerManager")
(fn LayerManager._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.systemWrapper_pLayerManager (ABSystemWrapper.getInstance))
  (set self.tsUtil_pLayerManager (TsUtil.getInstance))
  (if (= self.layerManagerLogging_pLayerManager nil)
    (do
      (set self.layerManagerLogging_pLayerManager nil)))
  (set self.list_pLayerManager (BasicArrayListD.new))
  (set self.anyType_pLayerManager (SynchObject.new)))
(fn LayerManager._jinit [self layerManagerLogging]
  (LayerManager._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (set self.layerManagerLogging_pLayerManager layerManagerLogging)
  self)
(fn LayerManager.new [...]
  (var self (setmetatable {} LayerManager))
  (LayerManager._jinit self ...)
  self)
(fn LayerManager.contains [self layerInterface]
  (self.list_pLayerManager:contains layerInterface))
(fn LayerManager.update [self layerInterface]
  (var jf_ret_19 false)
  (var jf_val_19 nil)
  (var had (self.list_pLayerManager:remove layerInterface))
  (if had
    (do
      (var nextLayerInterface nil)
      (var size (self.list_pLayerManager:size))
      (for [index 0 (- size 1) &until jf_ret_19]
        (set nextLayerInterface (self.list_pLayerManager:get index))
        (if (> (layerInterface:getZP) (nextLayerInterface:getZP))
          (do
            (self.list_pLayerManager:addAt index layerInterface)
            (set jf_ret_19 true))))
      (if jf_ret_19 jf_val_19
        (do
        (self.list_pLayerManager:add layerInterface)
        (values))))
    (values)))
(fn LayerManager.insert [self layerInterface]
  (var jf_ret_21 false)
  (var jf_val_21 nil)
  (var nextLayerInterface nil)
  (var size (self.list_pLayerManager:size))
  (for [index 0 (- size 1) &until jf_ret_21]
    (set nextLayerInterface (self.list_pLayerManager:get index))
    (if (> (layerInterface:getZP) (nextLayerInterface:getZP))
      (do
        (self:appendAt layerInterface index)
        (set jf_ret_21 true))))
  (if jf_ret_21 jf_val_21
    (do
    (self:append layerInterface)
    (values))))
(fn LayerManager.append [self layerInterface]
  (self.layerManagerLogging_pLayerManager:append layerInterface)
  (self.list_pLayerManager:add layerInterface)
  (values))
(fn LayerManager.appendAt [self layerInterface index]
  (self.layerManagerLogging_pLayerManager:appendAt layerInterface index)
  (self.list_pLayerManager:addAt index layerInterface)
  (values))
(fn LayerManager.remove [self layerInterface]
  (do
    (if (= self.anyType_pLayerManager nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self.layerManagerLogging_pLayerManager:remove layerInterface)
    (var result (self.list_pLayerManager:remove layerInterface))
    (self.layerManagerLogging_pLayerManager:removeResult self layerInterface result)))
(fn LayerManager.getLayerAt [self index]
  (. self.list_pLayerManager.objectArray (+ index 1)))
(fn LayerManager.getSize [self]
  (self.list_pLayerManager:size))
(fn LayerManager.cleanup [self]
  (do
    (if (= self.anyType_pLayerManager nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self.list_pLayerManager:clear)
    (self.layerManagerLogging_pLayerManager:clear)
    (self.tsUtil_pLayerManager:gc)
    (self.tsUtil_pLayerManager:gc)))
(fn LayerManager.paint [self g x y]
  (do
    (if (= self.anyType_pLayerManager nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var comp nil)
    (do
      (var index (self.list_pLayerManager:size))
      (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
        (set comp (. self.list_pLayerManager.objectArray (+ index 1)))
        (if (and (not (rawequal comp nil)) (comp:isVisible))
          (do
            (comp:paint g)))))))
LayerManager

