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
;; package org.allbinary.canvas
(var RunnableCanvas {})
(tset package.loaded "org.allbinary.canvas.RunnableCanvas" RunnableCanvas)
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
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var NullWaitGameRunnable (java_lazy "org.allbinary.game.displayable.canvas.NullWaitGameRunnable"))
(var MyCanvas (require "org.allbinary.graphics.displayable.MyCanvas"))
(var ABSystemWrapper (java_lazy "org.allbinary.logic.ABSystemWrapper"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var NullThread (java_lazy "org.allbinary.thread.NullThread"))
(var RunnableInterface (java_lazy "org.allbinary.thread.RunnableInterface"))
(var ThreadObjectUtil (java_lazy "org.allbinary.thread.ThreadObjectUtil"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var Processor (java_lazy "org.allbinary.canvas.Processor"))
(var RunnableCanvasRefreshHelper (java_lazy "org.allbinary.canvas.RunnableCanvasRefreshHelper"))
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
(fn java_sleep [milliseconds]
  (var finish (+ (os.clock) (/ milliseconds 1000)))
  (while (< (os.clock) finish) nil))
(set RunnableCanvas.__index RunnableCanvas)
(set RunnableCanvas.className "RunnableCanvas")
(set RunnableCanvas.javaClassName "org.allbinary.canvas.RunnableCanvas")
(setmetatable RunnableCanvas {"__index" MyCanvas})
(set RunnableCanvas.java_implements " RunnableInterface ")
(do
  (set RunnableCanvas.java_interfaces (fn []
      [RunnableInterface])))
(fn RunnableCanvas._init_fields [self]
  (set self.nullUtil (NullUtil.getInstance))
  (set self.stdUtil (StdUtil.getInstance))
  (set self.systemWrapper (ABSystemWrapper.getInstance))
  (set self.tsUtil (TsUtil.getInstance))
  (set self.thread NullThread.NULL_THREAD)
  (set self.currentThread NullThread.NULL_THREAD)
  (if (= self.running nil)
    (do
      (set self.running false)))
  (set self.loopTimeHelper (TimeDelayHelper.new (. (NullWaitGameRunnable.getInstance) "WAIT")))
  (set self.runnableCanvasRefreshHelper (Processor.getInstance))
  (set self.commonLabels (CommonLabels.getInstance))
  (set self.threadObjectUtil (ThreadObjectUtil.getInstance))
  (set self.SET_RUNNING "setRunning")
  (set self.IS_RUNNING "isRunning")
  (set self.THREAD "Thread: ")
  (set self.NOT_EQUAL " != ")
  (set self.PAUSE_SLEEP "pause sleep")
  (set self.START_PAUSE "start pause - game thread sleep at: ")
  (set self.END_PAUSE "end pause - game thread sleep at: ")
  (set self.PROCESS_LOOP_SLEEP "processLoopSleep")
  (set self.pauseWait 0)
  (set self.notified false))
(fn RunnableCanvas._jinit [self commandListener childNameList hasParam]
  (java_super_init MyCanvas self (. (CommonStrings.getInstance) "UNKNOWN") childNameList)
  (RunnableCanvas._init_fields self)
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "RunnableCanvas delay: ") "appendint" (java_int self.loopTimeHelper.delay))) self self.commonStrings.CONSTRUCTOR)
  (set self.runnableCanvasRefreshHelper (RunnableCanvasRefreshHelper.new self))
  (if (not (rawequal commandListener nil))
    (do
      (self:initCommands commandListener)) hasParam
    (do
      (self.logUtil:putF "commandListener was null" self "initCommands")))
  self)
(fn RunnableCanvas.new [...]
  (var self (setmetatable {} RunnableCanvas))
  (RunnableCanvas._jinit self ...)
  self)
(fn RunnableCanvas.initCommands [self cmdListener]
  (self.logUtil:putF self.commonStrings.NOT_IMPLEMENTED self "initCommands")
  (values))
(do
  (java_overload RunnableCanvas "initCommands" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CommandListener"))))))
(fn RunnableCanvas.isMainCanvas [self]
  (if (not (rawequal (self:getCustomCommandListener) nil))
    (do
      true)
    (do
      false)))
(java_overload RunnableCanvas "isMainCanvas" 0)
(fn RunnableCanvas.setThread [self thread]
  (set self.thread thread))
(do
  (java_overload RunnableCanvas "setThread" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Thread"))))))
(fn RunnableCanvas.setRunning [self running]
  (set self.running running)
  (if (not self.running)
    (do
      (set self.thread NullThread.NULL_THREAD)
      (do
        (self.threadObjectUtil:notifyObject self))))
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" self.IS_RUNNING) "appendboolean" self.running)) self self.SET_RUNNING)
  (values))
(do
  (java_overload RunnableCanvas "setRunning" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn RunnableCanvas.isRunning [self]
  (if (rawequal self.thread self.currentThread)
    (do
      self.running)
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append self.THREAD)
      (if (not (rawequal self.thread nil))
        (do
          (stringBuffer:append (tostring self.thread))))
      (stringBuffer:append self.NOT_EQUAL)
      (if (not (rawequal self.currentThread nil))
        (do
          (stringBuffer:append (: (StringUtil.getInstance) "toString" self.currentThread))))
      (self.logUtil:putF (tostring stringBuffer) self self.IS_RUNNING)
      false)))
(java_overload RunnableCanvas "isRunning" 0)
(fn RunnableCanvas.getLoopTimeHelperP [self]
  self.loopTimeHelper)
(java_overload RunnableCanvas "getLoopTimeHelperP" 0)
(fn RunnableCanvas.setWait [self wait]
  (set self.loopTimeHelper.delay wait)
  (set self.pauseWait (* wait 3))
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "setWait - delay: ") "appendint" (java_int self.loopTimeHelper.delay))) self self.commonStrings.CONSTRUCTOR)
  (values))
(do
  (java_overload RunnableCanvas "setWait" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn RunnableCanvas.getWait [self]
  self.loopTimeHelper.delay)
(java_overload RunnableCanvas "getWait" 0)
(fn RunnableCanvas.setCurrentThread [self]
  (set self.currentThread ((. (require "java.lang.Thread") "currentThread"))))
(java_overload RunnableCanvas "setCurrentThread" 0)
(fn RunnableCanvas.setCurrentThreadFake [self]
  (set self.currentThread self.thread))
(java_overload RunnableCanvas "setCurrentThreadFake" 0)
(fn RunnableCanvas.showNotify [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:stopWaiting)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "showNotify" e))))
(java_overload RunnableCanvas "showNotify" 0)
(fn RunnableCanvas.stopWaiting [self]
  (set self.notified true)
  (do
    (self.threadObjectUtil:notifyObject self))
  (self:repaint)
  (values))
(java_overload RunnableCanvas "stopWaiting" 0)
(fn RunnableCanvas.waitOnNotify [self wait]
  (if (not self.notified)
    (do
      (if (> wait 0)
        (do
          (self.threadObjectUtil:waitObjectFor self wait))
        (do
          (self.threadObjectUtil:waitObject self))))))
(do
  (java_overload RunnableCanvas "waitOnNotify" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn RunnableCanvas.processSleep [self]
  ((. (require "java.lang.Thread") "sleep") self.pauseWait)
  (values))
(java_overload RunnableCanvas "processSleep" 0)
(fn RunnableCanvas.isPausable [self]
  false)
(java_overload RunnableCanvas "isPausable" 0)
(fn RunnableCanvas.processGameSleep [self sleep]
  ((. (require "java.lang.Thread") "sleep") sleep)
  (values))
(do
  (java_overload RunnableCanvas "processGameSleep" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn RunnableCanvas.processLoopSleep [self]
  (var jf_ret_55 false)
  (var jf_val_55 nil)
  ((. (require "java.lang.Thread") "yieldIfDue"))
  (self.runnableCanvasRefreshHelper:process)
  (if (self:isPaused)
    (do
      (var stringMaker (StringMaker.new))
      (if (and (self:isRunning) (not (pick-values 1 (self:isSingleThread))))
        (do
          (stringMaker:delete 0 (: stringMaker "length"))
          (var currentTimeMillis (self.systemWrapper:currentTimeMillis))
          (self.logUtil:putF (tostring (: (: (: (stringMaker:append self.START_PAUSE) "appendlong" currentTimeMillis) "append" self.PAUSE_SLEEP) "appendlong" self.pauseWait)) self self.PROCESS_LOOP_SLEEP)
          (while (and (not jf_ret_55) (and (and (self:isPaused) (self:isRunning)) (not (pick-values 1 (self:isSingleThread)))))
            (self:processSleep)
            (if (not (pick-values 1 (self:isPausable)))
              (do
                (stringMaker:delete 0 (: stringMaker "length"))
                (self.logUtil:putF (tostring (: (stringMaker:append self.END_PAUSE) "appendlong" currentTimeMillis)) self self.PROCESS_LOOP_SLEEP)
                (set jf_ret_55 true))))))))
  (if jf_ret_55 jf_val_55
    (do
    (var elapsedTime (self.loopTimeHelper:getElapsedTNT))
    (var wait (java_int self.loopTimeHelper.delay))
    (if (> elapsedTime wait)
      (do
        (set elapsedTime wait))
      (do
        (self:processGameSleep (- wait elapsedTime)))))))
(java_overload RunnableCanvas "processLoopSleep" 0)
(fn RunnableCanvas.isSingleThread [self]
  false)
(java_overload RunnableCanvas "isSingleThread" 0)
(fn RunnableCanvas.run [self]
  (self:setCurrentThread)
  (values))
(java_overload RunnableCanvas "run" 0)
(fn RunnableCanvas.end2 [self] nil)
(java_overload RunnableCanvas "end2" 0)
(fn RunnableCanvas.getType [self]
  (- 1))
(java_overload RunnableCanvas "getType" 0)
RunnableCanvas

