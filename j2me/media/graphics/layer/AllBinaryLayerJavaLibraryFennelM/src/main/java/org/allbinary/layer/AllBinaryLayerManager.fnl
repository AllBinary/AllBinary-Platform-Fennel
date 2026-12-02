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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AllBinaryLayerManager {})
(tset package.loaded "org.allbinary.layer.AllBinaryLayerManager" AllBinaryLayerManager)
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
(var LayerManagerEvent (java_lazy "org.allbinary.layer.event.LayerManagerEvent"))
(var LayerManagerEventHandler (java_lazy "org.allbinary.layer.event.LayerManagerEventHandler"))
(var LayerManager (require "org.allbinary.layer.LayerManager"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var LayerManagerNoDebug (java_lazy "org.allbinary.layer.LayerManagerNoDebug"))
(var LayerProcessor (java_lazy "org.allbinary.layer.LayerProcessor"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_11 jf_val_11
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(fn java_super [class name count]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_20) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_20 true) (set jf_val_20 method)))
    (when (not jf_ret_20)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_20 true) (set jf_val_20 method)))
      (when (not jf_ret_20)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_20 jf_val_20
    (do
    (. class name))))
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
(set AllBinaryLayerManager.__index AllBinaryLayerManager)
(set AllBinaryLayerManager.className "AllBinaryLayerManager")
(set AllBinaryLayerManager.javaClassName "org.allbinary.layer.AllBinaryLayerManager")
(setmetatable AllBinaryLayerManager {"__index" LayerManager})
(fn AllBinaryLayerManager._init_fields [self]
  (set self.layerManagerEventHandler (LayerManagerEventHandler.getInstance))
  (set self.createLayerManagerEvent (LayerManagerEvent.new self self.layerManagerEventHandler.CREATE))
  (set self.deleteLayerManagerEvent (LayerManagerEvent.new self self.layerManagerEventHandler.DELETE))
  (set self.basicLayerProcessorArray (java_new_array nil 0)))
(fn AllBinaryLayerManager._jinit [self]
  (java_super_init LayerManager self (LayerManagerNoDebug.getInstance))
  (AllBinaryLayerManager._init_fields self)
  self)
(fn AllBinaryLayerManager.new [...]
  (var self (setmetatable {} AllBinaryLayerManager))
  (AllBinaryLayerManager._jinit self ...)
  self)
(fn AllBinaryLayerManager.getLayerProcessorArray [self]
  self.basicLayerProcessorArray)
(java_overload AllBinaryLayerManager "getLayerProcessorArray" 0)
(fn AllBinaryLayerManager.setLayerProcessorArray [self layerProcessorArray]
  (set self.basicLayerProcessorArray layerProcessorArray))
(do
  (java_overload AllBinaryLayerManager "setLayerProcessorArray" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))))))
(fn AllBinaryLayerManager.log [self]
  (var size (or self.basicLayerProcessorArray.n (length self.basicLayerProcessorArray)))
  (for [index 0 (- size 1)]
    (var layerProcessorInterface (. self.basicLayerProcessorArray (+ index 1)))))
(java_overload AllBinaryLayerManager "log" 0)
(fn AllBinaryLayerManager.append [self layerInterface]
  (if (not (pick-values 1 (self:contains layerInterface)))
    (do
      (self:appendProcessors layerInterface)
      ((java_super LayerManager "append" 1) self layerInterface))))
(do
  (java_overload AllBinaryLayerManager "append" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayer"))))))
(fn AllBinaryLayerManager.appendAt [self layerInterface index]
  (if (not (pick-values 1 (self:contains layerInterface)))
    (do
      (self:appendProcessors layerInterface)
      ((java_super LayerManager "appendAt" 2) self layerInterface index))))
(do
  (java_overload AllBinaryLayerManager "appendAt" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayer"))) (= (type java_a2) "number")))))
(fn AllBinaryLayerManager.appendProcessors [self layerInterface]
  (self.createLayerManagerEvent:setLayerInterface layerInterface)
  (self.layerManagerEventHandler:fireEvent self.createLayerManagerEvent)
  (var layerProcessorInterface nil)
  (do
    (var index (or self.basicLayerProcessorArray.n (length self.basicLayerProcessorArray)))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (set layerProcessorInterface (. self.basicLayerProcessorArray (+ index 1)))
      (if (layerProcessorInterface:isProcessorLayer layerInterface)
        (do
          (: (layerProcessorInterface:getLayerManager) "append" layerInterface))))))
(do
  (java_overload AllBinaryLayerManager "appendProcessors" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayer"))))))
(fn AllBinaryLayerManager.remove [self layerInterface]
  (self.deleteLayerManagerEvent:setLayerInterface layerInterface)
  (self.layerManagerEventHandler:fireDeleteEvent self.deleteLayerManagerEvent)
  (var layerProcessorInterface nil)
  (do
    (var index (or self.basicLayerProcessorArray.n (length self.basicLayerProcessorArray)))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (set layerProcessorInterface (. self.basicLayerProcessorArray (+ index 1)))
      (: (layerProcessorInterface:getLayerManager) "remove" layerInterface)))
  ((java_super LayerManager "remove" 1) self layerInterface)
  (values))
(do
  (java_overload AllBinaryLayerManager "remove" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayer"))))))
(fn AllBinaryLayerManager.process [self]
  (var layerProcessorInterface nil)
  (var size (or self.basicLayerProcessorArray.n (length self.basicLayerProcessorArray)))
  (for [index 0 (- size 1)]
    (set layerProcessorInterface (. self.basicLayerProcessorArray (+ index 1)))
    (layerProcessorInterface:process self)))
(java_overload AllBinaryLayerManager "process" 0)
(fn AllBinaryLayerManager.cleanup [self]
  (var layerProcessorInterface nil)
  (var size (or self.basicLayerProcessorArray.n (length self.basicLayerProcessorArray)))
  (for [index 0 (- size 1)]
    (set layerProcessorInterface (. self.basicLayerProcessorArray (+ index 1)))
    (: (layerProcessorInterface:getLayerManager) "cleanup"))
  ((java_super LayerManager "cleanup" 0) self)
  (values))
(java_overload AllBinaryLayerManager "cleanup" 0)
AllBinaryLayerManager

