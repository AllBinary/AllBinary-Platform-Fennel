;; Generated Code Do Not Modify
;; package org.allbinary.thread
(var ThreadObjectUtil {})
(tset package.loaded "org.allbinary.thread.ThreadObjectUtil" ThreadObjectUtil)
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
(var NullPriorityRunnable (java_lazy "org.allbinary.thread.NullPriorityRunnable"))
(var PriorityRunnable (java_lazy "org.allbinary.thread.PriorityRunnable"))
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
(set ThreadObjectUtil.__index ThreadObjectUtil)
(set ThreadObjectUtil.className "ThreadObjectUtil")
(set ThreadObjectUtil.javaClassName "org.allbinary.thread.ThreadObjectUtil")
(fn ThreadObjectUtil._init_fields [self]
  (set self.NULL_PRIORITY_RUNNABLE (NullPriorityRunnable.new)))
(fn ThreadObjectUtil._jinit [self]
  (ThreadObjectUtil._init_fields self)
  self)
(fn ThreadObjectUtil.new []
  (ThreadObjectUtil._jinit (setmetatable {} ThreadObjectUtil)))
(fn ThreadObjectUtil.getInstance []
  ThreadObjectUtil.instance_f)
(fn ThreadObjectUtil.notifyObject [self anyType]
  ((. (require "java.lang.Thread") "signal") anyType)
  (values))
(fn ThreadObjectUtil.waitObject [self anyType]
  ((. (require "java.lang.Thread") "waitOn") anyType)
  (values))
(fn ThreadObjectUtil.waitObjectFor [self anyType delay]
  (: (TsUtil.getInstance) "waitFor" anyType delay)
  (values))
(fn ThreadObjectUtil.processThread [self runnable]
  (var thread ((. (require "java.lang.Thread") "new") runnable))
  (thread:start)
  (values))
(set ThreadObjectUtil.instance_f (ThreadObjectUtil.new))
ThreadObjectUtil

