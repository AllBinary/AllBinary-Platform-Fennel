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
;; package org.allbinary.midlet
(var ExitRunnable {})
(tset package.loaded "org.allbinary.midlet.ExitRunnable" ExitRunnable)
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
(var NullCanvas (java_lazy "javax.microedition.lcdui.NullCanvas"))
(var Processor (java_lazy "org.allbinary.canvas.Processor"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Runnable (require "java.lang.Runnable"))
(var AllBinaryMidlet (java_lazy "org.allbinary.midlet.AllBinaryMidlet"))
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
(set ExitRunnable.__index ExitRunnable)
(set ExitRunnable.className "ExitRunnable")
(set ExitRunnable.javaClassName "org.allbinary.midlet.ExitRunnable")
(set ExitRunnable.java_implements " Runnable ")
(do
  (set ExitRunnable.java_interfaces (fn []
      [Runnable])))
(fn ExitRunnable._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.midlet nil)
    (do
      (set self.midlet nil)))
  (if (= self.processor nil)
    (do
      (set self.processor nil)))
  (if (= self.isProgress nil)
    (do
      (set self.isProgress false))))
(fn ExitRunnable._jinit [self midlet processor isProgress]
  (ExitRunnable._init_fields self)
  (set self.midlet midlet)
  (set self.isProgress isProgress)
  (set self.processor processor)
  self)
(fn ExitRunnable.new [...]
  (var self (setmetatable {} ExitRunnable))
  (ExitRunnable._jinit self ...)
  self)
(fn ExitRunnable.run [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START_RUNNABLE self self.commonStrings.RUN)
      (self.midlet:destroyAppInRunnable false self.isProgress)
      (self.midlet:setDisplay NullCanvas.NULL_CANVAS)
      (self.midlet:notifyDestroyed)
      (self.logUtil:putF self.commonStrings.END_RUNNABLE self self.commonStrings.RUN)
      (self.processor:process)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.RUN e)
      (var (try_ok try_error try_value) (pcall (fn []
      (self.processor:process)
      (values))))
      (if (not try_ok)
        (do
          (var e2 try_error)
          (if (not= (type e2) "table")
            (do
              (set e2 ((. (require "java.lang.RuntimeException") "new") (tostring e2)))))
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.RUN e))))))
ExitRunnable

