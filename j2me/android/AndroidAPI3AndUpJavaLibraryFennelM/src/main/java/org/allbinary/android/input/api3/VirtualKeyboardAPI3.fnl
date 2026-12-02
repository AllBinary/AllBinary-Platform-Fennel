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
;; package org.allbinary.android.input.api3
(var VirtualKeyboardAPI3 {})
(tset package.loaded "org.allbinary.android.input.api3.VirtualKeyboardAPI3" VirtualKeyboardAPI3)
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
(var Activity (java_lazy "android.app.Activity"))
(var VirtualKeyboard (require "org.allbinary.android.input.VirtualKeyboard"))
(var VirtualKeyboardEvent (java_lazy "org.allbinary.input.event.VirtualKeyboardEvent"))
(var VirtualKeyboardEventHandler (java_lazy "org.allbinary.input.event.VirtualKeyboardEventHandler"))
(var VirtualKeyboardEventListenerInterface (java_lazy "org.allbinary.input.event.VirtualKeyboardEventListenerInterface"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var HideVirtualKeyboardRunnable (java_lazy "org.allbinary.android.input.api3.HideVirtualKeyboardRunnable"))
(var ShowVirtualKeyboardRunnable (java_lazy "org.allbinary.android.input.api3.ShowVirtualKeyboardRunnable"))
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
(set VirtualKeyboardAPI3.__index VirtualKeyboardAPI3)
(set VirtualKeyboardAPI3.className "VirtualKeyboardAPI3")
(set VirtualKeyboardAPI3.javaClassName "org.allbinary.android.input.api3.VirtualKeyboardAPI3")
(setmetatable VirtualKeyboardAPI3 {"__index" VirtualKeyboard})
(set VirtualKeyboardAPI3.java_implements " VirtualKeyboardEventListenerInterface ")
(do
  (set VirtualKeyboardAPI3.java_interfaces (fn []
      [VirtualKeyboardEventListenerInterface])))
(fn VirtualKeyboardAPI3._init_fields [self]
  (if (= self.virtualKeyboard nil)
    (do
      (set self.virtualKeyboard false)))
  (if (= self.activity nil)
    (do
      (set self.activity nil)))
  (if (= self.showVirtualKeyboardRunnable nil)
    (do
      (set self.showVirtualKeyboardRunnable nil)))
  (if (= self.hideVirtualKeyboardRunnable nil)
    (do
      (set self.hideVirtualKeyboardRunnable nil))))
(fn VirtualKeyboardAPI3._jinit [self activity]
  (java_super_init VirtualKeyboard self)
  (VirtualKeyboardAPI3._init_fields self)
  (set self.activity activity)
  (set self.showVirtualKeyboardRunnable (ShowVirtualKeyboardRunnable.new self.activity))
  (set self.hideVirtualKeyboardRunnable (HideVirtualKeyboardRunnable.new self.activity))
  (var virtualKeyboardEventHandler (VirtualKeyboardEventHandler.getInstance))
  (virtualKeyboardEventHandler:removeAllListeners)
  (virtualKeyboardEventHandler:addListenerInterface self)
  self)
(fn VirtualKeyboardAPI3.new [...]
  (var self (setmetatable {} VirtualKeyboardAPI3))
  (VirtualKeyboardAPI3._jinit self ...)
  self)
(fn VirtualKeyboardAPI3.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(do
  (java_overload VirtualKeyboardAPI3 "onEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject"))))))
(fn VirtualKeyboardAPI3.onVirtualKeyboardEvent [self virtualKeyboardEvent]
  (var isShow (virtualKeyboardEvent:getSource))
  (if isShow
    (do
      (self:showVirtualKeyboard))
    (do
      (self:hideVirtualKeyboard))))
(do
  (java_overload VirtualKeyboardAPI3 "onVirtualKeyboardEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "VirtualKeyboardEvent"))))))
(fn VirtualKeyboardAPI3.forceHide [self]
  (self:hideVirtualKeyboard)
  (values))
(java_overload VirtualKeyboardAPI3 "forceHide" 0)
(fn VirtualKeyboardAPI3.hide [self]
  (if self.virtualKeyboard
    (do
      (self:forceHide))))
(java_overload VirtualKeyboardAPI3 "hide" 0)
(fn VirtualKeyboardAPI3.showVirtualKeyboard [self]
  (self.activity:runOnUiThread self.showVirtualKeyboardRunnable)
  (set self.virtualKeyboard true))
(java_overload VirtualKeyboardAPI3 "showVirtualKeyboard" 0)
(fn VirtualKeyboardAPI3.hideVirtualKeyboard [self]
  (self.activity:runOnUiThread self.hideVirtualKeyboardRunnable)
  (set self.virtualKeyboard false))
(java_overload VirtualKeyboardAPI3 "hideVirtualKeyboard" 0)
(set VirtualKeyboardAPI3.MAX_API (. (require "java.lang.Integer") "MAX_VALUE"))
(set VirtualKeyboardAPI3.MIN_API 3)
VirtualKeyboardAPI3

