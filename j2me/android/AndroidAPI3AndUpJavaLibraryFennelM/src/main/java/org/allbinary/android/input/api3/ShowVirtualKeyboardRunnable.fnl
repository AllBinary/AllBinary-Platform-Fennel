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
(var ShowVirtualKeyboardRunnable {})
(tset package.loaded "org.allbinary.android.input.api3.ShowVirtualKeyboardRunnable" ShowVirtualKeyboardRunnable)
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
(var Context (java_lazy "android.content.Context"))
(var View (java_lazy "android.view.View"))
(var InputMethodManager (java_lazy "android.view.inputmethod.InputMethodManager"))
(var ViewCompositeInterface (java_lazy "org.allbinary.android.activity.ViewCompositeInterface"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Runnable (require "java.lang.Runnable"))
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
(set ShowVirtualKeyboardRunnable.__index ShowVirtualKeyboardRunnable)
(set ShowVirtualKeyboardRunnable.className "ShowVirtualKeyboardRunnable")
(set ShowVirtualKeyboardRunnable.javaClassName "org.allbinary.android.input.api3.ShowVirtualKeyboardRunnable")
(set ShowVirtualKeyboardRunnable.java_implements " Runnable ")
(do
  (set ShowVirtualKeyboardRunnable.java_interfaces (fn []
      [Runnable])))
(fn ShowVirtualKeyboardRunnable._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.activity nil)
    (do
      (set self.activity nil))))
(fn ShowVirtualKeyboardRunnable._jinit [self activity]
  (ShowVirtualKeyboardRunnable._init_fields self)
  (set self.activity activity)
  self)
(fn ShowVirtualKeyboardRunnable.new [...]
  (var self (setmetatable {} ShowVirtualKeyboardRunnable))
  (ShowVirtualKeyboardRunnable._jinit self ...)
  self)
(fn ShowVirtualKeyboardRunnable.run [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var inputMethodManager (self.activity:getSystemService Context.INPUT_METHOD_SERVICE))
      (var viewCompositeInterface self.activity)
      (if (rawequal viewCompositeInterface nil)
        (do
          (ForcedLogUtil.log "Activity Null" self)))
      (var view (viewCompositeInterface:getView))
      (inputMethodManager:toggleSoftInputFromWindow (view:getWindowToken) InputMethodManager.SHOW_FORCED 0)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self commonStrings.RUN e))))
ShowVirtualKeyboardRunnable

