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
(set ThreadPool.__index ThreadPool)
(set ThreadPool.className "ThreadPool")
(set ThreadPool.javaClassName "org.allbinary.thread.ThreadPool")
(fn ThreadPool._init_fields [self]
  (set self.lockObject {})
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.NULL_RUNNABLE (NullRunnable.getInstance))
  (set self.threadPoolStrings (ThreadPoolStrings.getInstance))
  (set self.threadObjectUtil (ThreadObjectUtil.getInstance))
  (if (= self.poolName_pThreadPool nil)
    (do
      (set self.poolName_pThreadPool nil)))
  (if (= self.priority_pThreadPool nil)
    (do
      (set self.priority_pThreadPool 0)))
  (set self.isAlive_pThreadPool false)
  (set self.taskQueue_pThreadPool (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))
  (if (= self.threadID_pThreadPool nil)
    (do
      (set self.threadID_pThreadPool 0)))
  (if (= self.numThreads_pThreadPool nil)
    (do
      (set self.numThreads_pThreadPool 0)))
  (if (= self.runningTask nil)
    (do
      (set self.runningTask false))))
(fn ThreadPool._jinit [self poolName numThreads priority]
  (ThreadPool._init_fields self)
  (set self.poolName_pThreadPool poolName)
  (set self.priority_pThreadPool priority)
  (set self.numThreads_pThreadPool numThreads)
  self)
(fn ThreadPool.new [...]
  (var self (setmetatable {} ThreadPool))
  (ThreadPool._jinit self ...)
  self)
(fn ThreadPool.init [self]
  (if (not self.isAlive_pThreadPool)
    (do
      (set self.isAlive_pThreadPool true)
      (set self.taskQueue_pThreadPool (BasicArrayListD.new))
      (var pooledThread nil)
      (for [i 0 (- self.numThreads_pThreadPool 1)]
        (set pooledThread (PooledThread.new self))
        (pooledThread:setPriority self.priority_pThreadPool)
        (pooledThread:start)))))
(fn ThreadPool.runAPriorityTask [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn ThreadPool.runTaskWithPriority [self task]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (not self.isAlive_pThreadPool)
      (do
        (self:init)))
    (if (not (rawequal task nil))
      (do
        (var size (self.taskQueue_pThreadPool:size))
        (var runnable nil)
        (var lowerPriorityRunnable self.threadObjectUtil.NULL_PRIORITY_RUNNABLE)
        (var jf_brk_27 false)
        (for [index 0 (- size 1) &until jf_brk_27]
          (set runnable (self.taskQueue_pThreadPool:get index))
          (if (> (runnable:getPriority) (task:getPriority))
            (do
              (set lowerPriorityRunnable runnable)
              (set jf_brk_27 true))))
        (if (rawequal lowerPriorityRunnable self.threadObjectUtil.NULL_PRIORITY_RUNNABLE)
          (do
            (self.taskQueue_pThreadPool:add task))
          (do
            (var index (self.taskQueue_pThreadPool:indexOf lowerPriorityRunnable))
            (self.taskQueue_pThreadPool:addAt index task)))
        ((. (require "java.lang.Thread") "signal") self.lockObject)))))
(fn ThreadPool.runTask [self task]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (not self.isAlive_pThreadPool)
      (do
        (self:init)))
    (if (not (rawequal task nil))
      (do
        (self.taskQueue_pThreadPool:add task)
        ((. (require "java.lang.Thread") "signal") self.lockObject)))))
(fn ThreadPool.getTask [self]
  (var jf_ret_29 false)
  (var jf_val_29 nil)
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (while (and (not jf_ret_29) (rawequal (self.taskQueue_pThreadPool:size) 0))
      (if (not self.isAlive_pThreadPool)
        (do
          (set jf_ret_29 true) (set jf_val_29 self.NULL_RUNNABLE)))
      (when (not jf_ret_29)
        ((. (require "java.lang.Thread") "waitOn") self.lockObject)))
    (if jf_ret_29 jf_val_29
      (do
      (var runnable (self.taskQueue_pThreadPool:removeAt 0))
      runnable))))
(fn ThreadPool.clear [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if self.isAlive_pThreadPool
      (do
        (self.taskQueue_pThreadPool:clear)))))
(fn ThreadPool.close [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if self.isAlive_pThreadPool
      (do
        (set self.isAlive_pThreadPool false)
        (self.taskQueue_pThreadPool:clear)
        ((. (require "java.lang.Thread") "signal") self.lockObject true)))))
(fn ThreadPool.join [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (set self.isAlive_pThreadPool false)
    (self.taskQueue_pThreadPool:clear)
    ((. (require "java.lang.Thread") "signal") self.lockObject true)))
(fn ThreadPool.isBusy [self]
  (if (not self.isAlive_pThreadPool)
    (do
      false)
    (do
      (if (> (self.taskQueue_pThreadPool:size) 0)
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
  (if (rawequal self.numThreads_pThreadPool 1)
    (do
      (set self.isAlive_pThreadPool false)
      (self.taskQueue_pThreadPool:clear))))
(fn ThreadPool.startTask [self task] nil)
(fn ThreadPool.completedTask [self task] nil)
(fn ThreadPool.createName [self]
  ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" self.poolName_pThreadPool) "append" ThreadPool.ROOT_NAME) "appendint" ((fn []
      (var java_v self.threadID_pThreadPool)
      (set self.threadID_pThreadPool (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v)))))
(set ThreadPool.ROOT_NAME "-PooledThread-")
(set ThreadPool.NORMAL_PRIORITY (. (require "java.lang.Thread") "NORM_PRIORITY"))
ThreadPool

