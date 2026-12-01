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
(var ThreadFactoryUtil {})
(tset package.loaded "org.allbinary.thread.ThreadFactoryUtil" ThreadFactoryUtil)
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
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var RunnableCanvas (java_lazy "org.allbinary.canvas.RunnableCanvas"))
(var AllBinaryGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
(var DemoCanvas (java_lazy "org.allbinary.game.displayable.canvas.DemoCanvas"))
(var GameCanvasRunnableInterface (java_lazy "org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface"))
(var RunnableCanvasSingleThreadStartRunnable (java_lazy "org.allbinary.game.displayable.canvas.RunnableCanvasSingleThreadStartRunnable"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ABRunnable (java_lazy "org.allbinary.thread.ABRunnable"))
(var PrimaryThreadPool (java_lazy "org.allbinary.thread.PrimaryThreadPool"))
(var ThreadPool (java_lazy "org.allbinary.thread.ThreadPool"))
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
(set ThreadFactoryUtil.__index ThreadFactoryUtil)
(set ThreadFactoryUtil.className "ThreadFactoryUtil")
(set ThreadFactoryUtil.javaClassName "org.allbinary.thread.ThreadFactoryUtil")
(fn ThreadFactoryUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn ThreadFactoryUtil._jinit [self]
  (ThreadFactoryUtil._init_fields self)
  self)
(fn ThreadFactoryUtil.new []
  (ThreadFactoryUtil._jinit (setmetatable {} ThreadFactoryUtil)))
(fn ThreadFactoryUtil.getInstance []
  ThreadFactoryUtil.instance_f)
(fn ThreadFactoryUtil.getInstanceGameCanvasRunnable [self runnable]
  (self:getInstanceType runnable (runnable:getType)))
(fn ThreadFactoryUtil.getInstanceForRunnable [self runnable]
  (self:getInstanceType runnable (runnable:getType)))
(fn ThreadFactoryUtil.getInstanceType [self runnable type]
  (var commonStrings (CommonStrings.getInstance))
  (if (J2MEUtil.isHTML)
    (do
      (if (or (rawequal type DemoCanvas.TYPE) (rawequal type AllBinaryGameCanvas.TYPE))
        (do
          (var demoGameSingleThreadStartRunnable (RunnableCanvasSingleThreadStartRunnable.new runnable))
          (PreLogUtil.put (tostring (: (: (StringMaker.new) "append" "Using Pseudo Thread for DemoCanvas/AllBinaryGameCanvas under PlayN/HTML5: ") "append" (: (StringUtil.getInstance) "toString" runnable))) self commonStrings.CONSTRUCTOR)
          (var primaryThreadPool (PrimaryThreadPool.getInstance))
          (primaryThreadPool:runTask demoGameSingleThreadStartRunnable))
        (do
          (PreLogUtil.put (tostring (: (: (StringMaker.new) "append" "Using Pseudo Thread for Runnable under PlayN/HTML5: ") "append" (: (StringUtil.getInstance) "toString" runnable))) self commonStrings.CONSTRUCTOR)
          (var primaryThreadPool (PrimaryThreadPool.getInstance))
          (primaryThreadPool:runTask runnable)))))
  (var thread ((. (require "java.lang.Thread") "new") runnable (tostring runnable)))
  (self.logUtil:putF (tostring thread) self commonStrings.CONSTRUCTOR)
  thread)
(fn ThreadFactoryUtil.start [self thread]
  (thread:start)
  (values))
(set ThreadFactoryUtil.instance_f (ThreadFactoryUtil.new))
ThreadFactoryUtil

