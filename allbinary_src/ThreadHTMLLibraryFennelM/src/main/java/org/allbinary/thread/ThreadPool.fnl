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
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var NullRunnable (java_lazy "org.allbinary.thread.NullRunnable"))
(var PriorityRunnable (java_lazy "org.allbinary.thread.PriorityRunnable"))
(var ThreadObjectUtil (java_lazy "org.allbinary.thread.ThreadObjectUtil"))
(var ThreadPoolStrings (java_lazy "org.allbinary.thread.ThreadPoolStrings"))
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
  (if (= self.isAlive nil)
    (do
      (set self.isAlive false)))
  (set self.taskQueue (BasicArrayListD.new))
  (if (= self.numThreads nil)
    (do
      (set self.numThreads 0)))
  (if (= self.runningTask nil)
    (do
      (set self.runningTask false)))
  (set self.currentPriorityRunnable self.threadObjectUtil.NULL_PRIORITY_RUNNABLE))
(fn ThreadPool._jinit [self poolName numThreads priority]
  (ThreadPool._init_fields self)
  self)
(fn ThreadPool.new [...]
  (var self (setmetatable {} ThreadPool))
  (ThreadPool._jinit self ...)
  self)
(fn ThreadPool.runAPriorityTask [self]
  (if (not (pick-values 1 (self.currentPriorityRunnable:isDone)))
    (do
      (self.currentPriorityRunnable:run)
      (values))
    (do
      (var runnable (self:getTask))
      (if (rawequal runnable self.NULL_RUNNABLE)
        (do
          (values))
        (do
          (set self.currentPriorityRunnable runnable)
          (if (not (pick-values 1 (rawequal self.currentPriorityRunnable self.threadObjectUtil.NULL_PRIORITY_RUNNABLE)))
            (do
              (self.currentPriorityRunnable:reset)
              (self.currentPriorityRunnable:run))))))))
(fn ThreadPool.runATask [self]
  (var runnable (self:getTask))
  (if (not (rawequal runnable nil))
    (do
      (runnable:run))))
(fn ThreadPool.init [self]
  (if (not self.isAlive)
    (do
      (set self.isAlive true)
      (set self.taskQueue (BasicArrayListD.new)))))
(fn ThreadPool.runTaskWithPriority [self task]
  (if (not self.isAlive)
    (do
      (self:init)))
  (if (not (rawequal task nil))
    (do
      (var size (self.taskQueue:size))
      (var runnable nil)
      (var lowerPriorityRunnable self.threadObjectUtil.NULL_PRIORITY_RUNNABLE)
      (var jf_brk_15 false)
      (for [index 0 (- size 1) &until jf_brk_15]
        (set runnable (self.taskQueue:get index))
        (if (> (runnable:getPriority) (task:getPriority))
          (do
            (set lowerPriorityRunnable runnable)
            (set jf_brk_15 true))))
      (if (rawequal lowerPriorityRunnable self.threadObjectUtil.NULL_PRIORITY_RUNNABLE)
        (do
          (self.taskQueue:add task))
        (do
          (var index (self.taskQueue:indexOf lowerPriorityRunnable))
          (self.taskQueue:addAt index task))))))
(fn ThreadPool.runTask [self task]
  (if (not self.isAlive)
    (do
      (self:init)))
  (if (not (rawequal task nil))
    (do
      (self.taskQueue:add task))))
(fn ThreadPool.getTask [self]
  (if (self.taskQueue:isEmpty)
    (do
      self.NULL_RUNNABLE)
    (do
      (self.taskQueue:removeAt 0))))
(fn ThreadPool.clear [self]
  (self.taskQueue:clear)
  (values))
(fn ThreadPool.close [self]
  (if self.isAlive
    (do
      (set self.isAlive false)
      (self.taskQueue:clear)
      (set self.currentPriorityRunnable self.threadObjectUtil.NULL_PRIORITY_RUNNABLE))))
(fn ThreadPool.join [self]
  (set self.isAlive false)
  (self.taskQueue:clear)
  (set self.currentPriorityRunnable self.threadObjectUtil.NULL_PRIORITY_RUNNABLE))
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
      (self.taskQueue:clear)
      (set self.currentPriorityRunnable self.threadObjectUtil.NULL_PRIORITY_RUNNABLE))))
(fn ThreadPool.startTask [self task] nil)
(fn ThreadPool.completedTask [self task] nil)
(set ThreadPool.NORMAL_PRIORITY 5)
ThreadPool

