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
(var ThreadPool {})
(tset package.loaded "org.allbinary.thread.ThreadPool" ThreadPool)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var NullRunnable (java_lazy "org.allbinary.thread.NullRunnable"))
(var PooledThread (java_lazy "org.allbinary.thread.PooledThread"))
(var PriorityRunnable (java_lazy "org.allbinary.thread.PriorityRunnable"))
(var ThreadObjectUtil (java_lazy "org.allbinary.thread.ThreadObjectUtil"))
(var ThreadPoolStrings (java_lazy "org.allbinary.thread.ThreadPoolStrings"))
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
(set ThreadPool.__index ThreadPool)
(set ThreadPool.className "ThreadPool")
(set ThreadPool.javaClassName "org.allbinary.thread.ThreadPool")
(fn ThreadPool._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.NULL_RUNNABLE (NullRunnable.getInstance))
  (set self.threadPoolStrings (ThreadPoolStrings.getInstance))
  (set self.threadObjectUtil (ThreadObjectUtil.getInstance))
  (if (= self.poolName nil)
    (do
      (set self.poolName nil)))
  (if (= self.priority nil)
    (do
      (set self.priority 0)))
  (set self.isAlive false)
  (set self.taskQueue (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))
  (if (= self.threadID nil)
    (do
      (set self.threadID 0)))
  (if (= self.numThreads nil)
    (do
      (set self.numThreads 0)))
  (if (= self.runningTask nil)
    (do
      (set self.runningTask false))))
(fn ThreadPool._jinit [self poolName numThreads priority]
  (ThreadPool._init_fields self)
  (set self.poolName poolName)
  (set self.priority priority)
  (set self.numThreads numThreads)
  self)
(fn ThreadPool.new [...]
  (var self (setmetatable {} ThreadPool))
  (ThreadPool._jinit self ...)
  self)
(fn ThreadPool.init [self]
  (if (not self.isAlive)
    (do
      (set self.isAlive true)
      (set self.taskQueue (BasicArrayListD.new))
      (var pooledThread nil)
      (for [i 0 (- self.numThreads 1)]
        (set pooledThread (PooledThread.new self))
        (pooledThread:setPriority self.priority)
        (pooledThread:start)))))
(fn ThreadPool.runAPriorityTask [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn ThreadPool.runTaskWithPriority [self task]
  (do
    (if (not self.isAlive)
      (do
        (self:init)))
    (if (not (rawequal task nil))
      (do
        (var size (self.taskQueue:size))
        (var runnable nil)
        (var lowerPriorityRunnable self.threadObjectUtil.NULL_PRIORITY_RUNNABLE)
        (var jf_brk_20 false)
        (for [index 0 (- size 1) &until jf_brk_20]
          (set runnable (self.taskQueue:get index))
          (if (> (runnable:getPriority) (task:getPriority))
            (do
              (set lowerPriorityRunnable runnable)
              (set jf_brk_20 true))))
        (if (rawequal lowerPriorityRunnable self.threadObjectUtil.NULL_PRIORITY_RUNNABLE)
          (do
            (self.taskQueue:add task))
          (do
            (var index (self.taskQueue:indexOf lowerPriorityRunnable))
            (self.taskQueue:addAt index task)))
        ((. (require "java.lang.Thread") "signal") self)))))
(fn ThreadPool.runTask [self task]
  (do
    (if (not self.isAlive)
      (do
        (self:init)))
    (if (not (rawequal task nil))
      (do
        (self.taskQueue:add task)
        ((. (require "java.lang.Thread") "signal") self)))))
(fn ThreadPool.getTask [self]
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (do
    (while (and (not jf_ret_22) (rawequal (self.taskQueue:size) 0))
      (if (not self.isAlive)
        (do
          (set jf_ret_22 true) (set jf_val_22 self.NULL_RUNNABLE)))
      (when (not jf_ret_22)
        ((. (require "java.lang.Thread") "waitOn") self)))
    (if jf_ret_22 jf_val_22
      (do
      (var runnable (self.taskQueue:removeAt 0))
      runnable))))
(fn ThreadPool.clear [self]
  (do
    (if self.isAlive
      (do
        (self.taskQueue:clear)))))
(fn ThreadPool.close [self]
  (do
    (if self.isAlive
      (do
        (set self.isAlive false)
        (self.taskQueue:clear)))))
(fn ThreadPool.join [self]
  (do
    (set self.isAlive false)
    (self.taskQueue:clear)
    ((. (require "java.lang.Thread") "signal") self true)))
(fn ThreadPool.isBusy [self]
  (if (not self.isAlive)
    (do
      false)
    (do
      (if (> (self.taskQueue:size) 0)
        (do
          true)
        (do
          (if self.runningTask
            (do
              true)
            (do
              false)))))))
(fn ThreadPool.threadStarted [self] nil)
(fn ThreadPool.threadStopped [self]
  (if (rawequal self.numThreads 1)
    (do
      (set self.isAlive false)
      (self.taskQueue:clear))))
(fn ThreadPool.startTask [self task] nil)
(fn ThreadPool.completedTask [self task] nil)
(fn ThreadPool.createName [self]
  (tostring (: (: (: (StringMaker.new) "append" self.poolName) "append" ThreadPool.ROOT_NAME) "appendint" ((fn []
      (var value self.threadID)
      (set self.threadID (+ value 1))
      value)))))
(set ThreadPool.ROOT_NAME "-PooledThread-")
(set ThreadPool.NORMAL_PRIORITY (. (require "java.lang.Thread") "NORM_PRIORITY"))
ThreadPool

