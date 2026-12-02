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
(var LayerManagerLogging {})
(tset package.loaded "org.allbinary.layer.LayerManagerLogging" LayerManagerLogging)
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
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var LayerManagerLoggingBase (require "org.allbinary.layer.LayerManagerLoggingBase"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var LayerManager (java_lazy "org.allbinary.layer.LayerManager"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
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
  (if jf_ret_8 jf_val_8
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
(set LayerManagerLogging.__index LayerManagerLogging)
(set LayerManagerLogging.className "LayerManagerLogging")
(set LayerManagerLogging.javaClassName "org.allbinary.layer.LayerManagerLogging")
(setmetatable LayerManagerLogging {"__index" LayerManagerLoggingBase})
(fn LayerManagerLogging._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.stringBuilder (StringMaker.new))
  (set self.APPEND "append")
  (set self.APPEND_ " append: ")
  (set self._AT_ " at: ")
  (set self.ATTEMPT_REMOVE_ " Remove Attempt: ")
  (set self.REMOVE_ " Remove: ")
  (set self.REMOVE "remove")
  (set self.DID_NOT_REMOVE " Did not remove: ")
  (set self.CLEAR " Clear List"))
(fn LayerManagerLogging._jinit [self]
  (java_super_init LayerManagerLoggingBase self)
  (LayerManagerLogging._init_fields self)
  self)
(fn LayerManagerLogging.new []
  (LayerManagerLogging._jinit (setmetatable {} LayerManagerLogging)))
(fn LayerManagerLogging.getInstance []
  LayerManagerLogging.instance_f)
(fn LayerManagerLogging.append [self layerInterface]
  (self.stringBuilder:delete 0 (: self.stringBuilder "length"))
  (self.logUtil:putF (tostring (: (: (self.stringBuilder:appendint (java_int (: (TsUtil.getInstance) "hashCode" self))) "append" self.APPEND_) "append" (layerInterface:getName))) self self.APPEND)
  (values))
(do
  (java_overload LayerManagerLogging "append" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayer"))))))
(fn LayerManagerLogging.appendAt [self layerInterface index]
  (self.stringBuilder:delete 0 (: self.stringBuilder "length"))
  (self.logUtil:putF (tostring (: (: (: (: (self.stringBuilder:appendint (java_int (: (TsUtil.getInstance) "hashCode" self))) "append" self.APPEND_) "append" (layerInterface:getName)) "append" self._AT_) "appendint" index)) self self.APPEND)
  (values))
(do
  (java_overload LayerManagerLogging "appendAt" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayer"))) (= (type java_a2) "number")))))
(fn LayerManagerLogging.remove [self layerInterface]
  (if (rawequal layerInterface nil)
    (do
      (self.stringBuilder:delete 0 (: self.stringBuilder "length"))
      (self.logUtil:putF (tostring (: (: (self.stringBuilder:appendint (java_int (: (TsUtil.getInstance) "hashCode" self))) "append" self.ATTEMPT_REMOVE_) "append" (: (StringUtil.getInstance) "toString" layerInterface))) self self.REMOVE))
    (do
      (self.stringBuilder:delete 0 (: self.stringBuilder "length"))
      (self.logUtil:putF (tostring (: (: (self.stringBuilder:appendint (java_int (: (TsUtil.getInstance) "hashCode" self))) "append" self.ATTEMPT_REMOVE_) "append" (layerInterface:getName))) self self.REMOVE))))
(do
  (java_overload LayerManagerLogging "remove" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayer"))))))
(fn LayerManagerLogging.removeResult [self layerManager layerInterface result]
  (if (rawequal layerInterface nil)
    (do
      (self.stringBuilder:delete 0 (: self.stringBuilder "length"))
      (self.logUtil:putF (tostring (: (: (self.stringBuilder:appendint (java_int (: (TsUtil.getInstance) "hashCode" self))) "append" self.REMOVE_) "append" (: (StringUtil.getInstance) "toString" layerInterface))) self self.REMOVE)) result
    (do
      (if LayerManagerLogging.removeFailed
        (do
          (self.stringBuilder:delete 0 (: self.stringBuilder "length"))
          (self.logUtil:putF (tostring (: (: (self.stringBuilder:appendint (java_int (: (TsUtil.getInstance) "hashCode" self))) "append" self.REMOVE_) "append" (layerInterface:getName))) self self.REMOVE))))
    (do
      (self.stringBuilder:delete 0 (: self.stringBuilder "length"))
      (self.logUtil:putF (tostring (: (: (self.stringBuilder:appendint (java_int (: (TsUtil.getInstance) "hashCode" self))) "append" self.DID_NOT_REMOVE) "append" (layerInterface:getName))) self self.REMOVE)
      (set LayerManagerLogging.removeFailed true))))
(do
  (java_overload LayerManagerLogging "removeResult" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "LayerManager"))) (or (= java_a2 nil) (java_is java_a2 "AllBinaryLayer"))) (= (type java_a3) "boolean")))))
(fn LayerManagerLogging.log [self layerManager]
  (self.stringBuilder:delete 0 (: self.stringBuilder "length"))
  (var size (layerManager:getSize))
  (var commonSeps (CommonSeps.getInstance))
  (: (self.stringBuilder:append (string.format "%x" (: (TsUtil.getInstance) "hashCode" layerManager))) "append" commonSeps.COLON_SEP)
  (: (self.stringBuilder:appendint size) "append" commonSeps.COLON_SEP)
  (var allBinaryLayer nil)
  (for [index 0 (- size 1)]
    (set allBinaryLayer (pick-values 1 (layerManager:getLayerAt index)))
    (: (self.stringBuilder:append (allBinaryLayer:getName)) "append" commonSeps.COMMA))
  (self.logUtil:putF (tostring self.stringBuilder) self self.REMOVE)
  (values))
(do
  (java_overload LayerManagerLogging "log" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "LayerManager"))))))
(fn LayerManagerLogging.clear [self]
  (self.stringBuilder:delete 0 (: self.stringBuilder "length"))
  (self.logUtil:putF (tostring (: (self.stringBuilder:appendint (java_int (: (TsUtil.getInstance) "hashCode" self))) "append" self.CLEAR)) self self.CLEAR)
  (values))
(java_overload LayerManagerLogging "clear" 0)
(set LayerManagerLogging.instance_f (LayerManagerLogging.new))
(set LayerManagerLogging.removeFailed false)
LayerManagerLogging

