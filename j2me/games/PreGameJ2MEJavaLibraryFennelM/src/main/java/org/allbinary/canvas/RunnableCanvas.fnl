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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var RunnableCanvas {})
(tset package.loaded "org.allbinary.canvas.RunnableCanvas" RunnableCanvas)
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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
  (set self.thread_pRunnableCanvas NullThread.NULL_THREAD)
  (set self.currentThread_pRunnableCanvas NullThread.NULL_THREAD)
  (if (= self.running_pRunnableCanvas nil)
    (do
      (set self.running_pRunnableCanvas false)))
  (set self.loopTimeHelper (TimeDelayHelper.new (. (NullWaitGameRunnable.getInstance) "WAIT")))
  (set self.runnableCanvasRefreshHelper (Processor.getInstance))
  (set self.commonLabels (CommonLabels.getInstance))
  (set self.threadObjectUtil (ThreadObjectUtil.getInstance))
  (set self.SET_RUNNING "setRunning")
  (set self.IS_RUNNING_pRunnableCanvas "isRunning")
  (set self.THREAD_pRunnableCanvas "Thread: ")
  (set self.NOT_EQUAL_pRunnableCanvas " != ")
  (set self.PAUSE_SLEEP_pRunnableCanvas "pause sleep")
  (set self.START_PAUSE_pRunnableCanvas "start pause - game thread sleep at: ")
  (set self.END_PAUSE_pRunnableCanvas "end pause - game thread sleep at: ")
  (set self.PROCESS_LOOP_SLEEP_pRunnableCanvas "processLoopSleep")
  (set self.pauseWait_pRunnableCanvas 0)
  (set self.notified_pRunnableCanvas false))
(fn RunnableCanvas._jinit [self commandListener childNameList hasParam]
  (java_super_init MyCanvas self (. (CommonStrings.getInstance) "UNKNOWN") childNameList)
  (RunnableCanvas._init_fields self)
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "RunnableCanvas delay: ") "appendint" self.loopTimeHelper.delay)) self self.commonStrings.CONSTRUCTOR)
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
      (and true (or (= java_a1 nil) (java_is java_a1 "CommandListener")))) "ClassOrInterfaceType:CommandListener"))
(fn RunnableCanvas.isMainCanvas [self]
  (if (not (rawequal (self:getCustomCommandListener) nil))
    (do
      true)
    (do
      false)))
(java_overload RunnableCanvas "isMainCanvas" 0 nil "")
(fn RunnableCanvas.setThread [self thread]
  (set self.thread_pRunnableCanvas thread))
(do
  (java_overload RunnableCanvas "setThread" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Thread")))) "ClassOrInterfaceType:Thread"))
(fn RunnableCanvas.setRunning [self running]
  (set self.running_pRunnableCanvas running)
  (if (not self.running_pRunnableCanvas)
    (do
      (set self.thread_pRunnableCanvas NullThread.NULL_THREAD)
      (do
        (if (= self.lockObject nil)
          (do
            (error ((. (require "java.lang.NullPointerException") "new")) 0)))
        (self.threadObjectUtil:notifyObject self.lockObject))))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.IS_RUNNING_pRunnableCanvas) "appendboolean" self.running_pRunnableCanvas)) self self.SET_RUNNING)
  (values))
(do
  (java_overload RunnableCanvas "setRunning" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn RunnableCanvas.isRunning [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (rawequal self.thread_pRunnableCanvas self.currentThread_pRunnableCanvas)
      (do
        self.running_pRunnableCanvas)
      (do
        (var stringBuffer (StringMaker.new))
        (stringBuffer:append self.THREAD_pRunnableCanvas)
        (if (not (rawequal self.thread_pRunnableCanvas nil))
          (do
            (stringBuffer:append ((. (require "allbinary_java") "to_string") self.thread_pRunnableCanvas))))
        (stringBuffer:append self.NOT_EQUAL_pRunnableCanvas)
        (if (not (rawequal self.currentThread_pRunnableCanvas nil))
          (do
            (stringBuffer:append (: (StringUtil.getInstance) "toString" self.currentThread_pRunnableCanvas))))
        (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.IS_RUNNING_pRunnableCanvas)
        false))))
(java_overload RunnableCanvas "isRunning" 0 nil "")
(fn RunnableCanvas.getLoopTimeHelperP [self]
  self.loopTimeHelper)
(java_overload RunnableCanvas "getLoopTimeHelperP" 0 nil "")
(fn RunnableCanvas.setWait [self wait]
  (set self.loopTimeHelper.delay wait)
  (set self.pauseWait_pRunnableCanvas (* wait 3))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "setWait - delay: ") "appendint" self.loopTimeHelper.delay)) self self.commonStrings.CONSTRUCTOR)
  (values))
(do
  (java_overload RunnableCanvas "setWait" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn RunnableCanvas.getWait [self]
  self.loopTimeHelper.delay)
(java_overload RunnableCanvas "getWait" 0 nil "")
(fn RunnableCanvas.setCurrentThread [self]
  (set self.currentThread_pRunnableCanvas ((. (require "java.lang.Thread") "currentThread"))))
(java_overload RunnableCanvas "setCurrentThread" 0 nil "")
(fn RunnableCanvas.setCurrentThreadFake [self]
  (set self.currentThread_pRunnableCanvas self.thread_pRunnableCanvas))
(java_overload RunnableCanvas "setCurrentThreadFake" 0 nil "")
(fn RunnableCanvas.showNotify [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:stopWaiting)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self "showNotify" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload RunnableCanvas "showNotify" 0 nil "")
(fn RunnableCanvas.stopWaiting [self]
  (set self.notified_pRunnableCanvas true)
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self.threadObjectUtil:notifyObject self.lockObject))
  (self:repaint)
  (values))
(java_overload RunnableCanvas "stopWaiting" 0 nil "")
(fn RunnableCanvas.waitOnNotify [self wait]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (not self.notified_pRunnableCanvas)
      (do
        (if (> wait 0)
          (do
            (self.threadObjectUtil:waitObjectFor self.lockObject wait))
          (do
            (self.threadObjectUtil:waitObject self.lockObject)))))))
(do
  (java_overload RunnableCanvas "waitOnNotify" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "LONG:"))
(fn RunnableCanvas.processSleep [self]
  ((. (require "java.lang.Thread") "sleep") self.pauseWait_pRunnableCanvas)
  (values))
(java_overload RunnableCanvas "processSleep" 0 nil "")
(fn RunnableCanvas.isPausable [self]
  false)
(java_overload RunnableCanvas "isPausable" 0 nil "")
(fn RunnableCanvas.processGameSleep [self sleep]
  ((. (require "java.lang.Thread") "sleep") sleep)
  (values))
(do
  (java_overload RunnableCanvas "processGameSleep" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "LONG:"))
(fn RunnableCanvas.processLoopSleep [self]
  (var jf_ret_64 false)
  (var jf_val_64 nil)
  ((. (require "java.lang.Thread") "yieldIfDue"))
  (self.runnableCanvasRefreshHelper:process)
  (if (self:isPaused)
    (do
      (var stringMaker (StringMaker.new))
      (if (and (self:isRunning) (not (pick-values 1 (self:isSingleThread))))
        (do
          (stringMaker:delete 0 (: stringMaker "length"))
          (var currentTimeMillis (self.systemWrapper:currentTimeMillis))
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (stringMaker:append self.START_PAUSE_pRunnableCanvas) "appendlong" currentTimeMillis) "append" self.PAUSE_SLEEP_pRunnableCanvas) "appendlong" self.pauseWait_pRunnableCanvas)) self self.PROCESS_LOOP_SLEEP_pRunnableCanvas)
          (while (and (not jf_ret_64) (and (and (self:isPaused) (self:isRunning)) (not (pick-values 1 (self:isSingleThread)))))
            (self:processSleep)
            (if (not (pick-values 1 (self:isPausable)))
              (do
                (stringMaker:delete 0 (: stringMaker "length"))
                (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (stringMaker:append self.END_PAUSE_pRunnableCanvas) "appendlong" currentTimeMillis)) self self.PROCESS_LOOP_SLEEP_pRunnableCanvas)
                (set jf_ret_64 true))))))))
  (if jf_ret_64 jf_val_64
    (do
    (var elapsedTime (self.loopTimeHelper:getElapsedTNT))
    (var wait self.loopTimeHelper.delay)
    (if (> elapsedTime wait)
      (do
        (set elapsedTime wait))
      (do
        (self:processGameSleep (- wait elapsedTime)))))))
(java_overload RunnableCanvas "processLoopSleep" 0 nil "")
(fn RunnableCanvas.isSingleThread [self]
  false)
(java_overload RunnableCanvas "isSingleThread" 0 nil "")
(fn RunnableCanvas.run [self]
  (self:setCurrentThread)
  (values))
(java_overload RunnableCanvas "run" 0 nil "")
(fn RunnableCanvas.end2 [self] nil)
(java_overload RunnableCanvas "end2" 0 nil "")
(fn RunnableCanvas.getType [self]
  (- 1))
(java_overload RunnableCanvas "getType" 0 nil "")
RunnableCanvas

