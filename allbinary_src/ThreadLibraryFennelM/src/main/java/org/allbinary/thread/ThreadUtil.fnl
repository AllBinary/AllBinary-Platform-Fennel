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
;; package org.allbinary.thread
(var ThreadUtil {})
(tset package.loaded "org.allbinary.thread.ThreadUtil" ThreadUtil)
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
(set ThreadUtil.__index ThreadUtil)
(set ThreadUtil.className "ThreadUtil")
(set ThreadUtil.javaClassName "org.allbinary.thread.ThreadUtil")
(fn ThreadUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.JOIN "join"))
(fn ThreadUtil._jinit [self]
  (ThreadUtil._init_fields self)
  self)
(fn ThreadUtil.new []
  (ThreadUtil._jinit (setmetatable {} ThreadUtil)))
(fn ThreadUtil.getInstance []
  ThreadUtil.instance_f)
(fn ThreadUtil.isRunning [self thread]
  (if (and (not (rawequal thread nil)) (thread:isAlive))
    (do
      true)
    (do
      false)))
(fn ThreadUtil.join [self thread]
  (if (: (ThreadUtil.getInstance) "isRunning" thread)
    (do
      (self.logUtil:putF "Waiting for Thread To Join/End" self self.JOIN)
      (thread:join))))
(set ThreadUtil.instance_f (ThreadUtil.new))
ThreadUtil

