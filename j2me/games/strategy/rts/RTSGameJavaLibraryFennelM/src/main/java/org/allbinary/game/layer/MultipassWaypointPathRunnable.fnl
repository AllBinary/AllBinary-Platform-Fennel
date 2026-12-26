;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2003 AllBinary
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
;; package org.allbinary.game.layer
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var MultipassWaypointPathRunnable {})
(tset package.loaded "org.allbinary.game.layer.MultipassWaypointPathRunnable" MultipassWaypointPathRunnable)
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
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var ARunnable (require "org.allbinary.thread.ARunnable"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var MultipassState (java_lazy "org.allbinary.media.graphics.geography.pathfinding.MultipassState"))
(var PathFindingInfo (java_lazy "org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var WaypointPathRunnableBase (require "org.allbinary.game.layer.WaypointPathRunnableBase"))
(var WaypointBehaviorBase (java_lazy "org.allbinary.game.layer.WaypointBehaviorBase"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
        (var jf_ret_20 false)
        (var jf_val_20 nil)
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
                (var jf_brk_21 false)
                (while (and (not (or jf_brk_21 jf_ret_20)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_20 true) (set jf_val_20 false)))
                      (when (not jf_ret_20)
                        (set jf_brk_21 true))))
                  (when (not (or jf_brk_21 jf_ret_20))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_20 jf_val_20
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
(set MultipassWaypointPathRunnable.__index MultipassWaypointPathRunnable)
(set MultipassWaypointPathRunnable.className "MultipassWaypointPathRunnable")
(set MultipassWaypointPathRunnable.javaClassName "org.allbinary.game.layer.MultipassWaypointPathRunnable")
(setmetatable MultipassWaypointPathRunnable {"__index" WaypointPathRunnableBase})
(var FirstRunnable {})
(set FirstRunnable.__index FirstRunnable)
(set FirstRunnable.className "FirstRunnable")
(set FirstRunnable.javaClassName "org.allbinary.game.layer.MultipassWaypointPathRunnable$FirstRunnable")
(setmetatable FirstRunnable {"__index" ARunnable})
(set MultipassWaypointPathRunnable.FirstRunnable FirstRunnable)
(fn FirstRunnable._init_fields [self]
  (if (= self.multipassWaypointPathRunnable_pFirstRunnable nil)
    (do
      (set self.multipassWaypointPathRunnable_pFirstRunnable nil))))
(fn FirstRunnable._jinit [self multipassWaypointPathRunnable]
  (java_super_init ARunnable self)
  (FirstRunnable._init_fields self)
  (set self.multipassWaypointPathRunnable_pFirstRunnable multipassWaypointPathRunnable)
  self)
(fn FirstRunnable.new [...]
  (var self (setmetatable {} FirstRunnable))
  (FirstRunnable._jinit self ...)
  self)
(fn FirstRunnable.newEnclosed [outer ...]
  (var self (setmetatable {"__javaOuter" outer} FirstRunnable))
  (FirstRunnable._jinit self ...)
  self)
(fn FirstRunnable.run [self]
  (self.multipassWaypointPathRunnable_pFirstRunnable:processFirstRunnable)
  (values))
(java_overload FirstRunnable "run" 0 nil "")
(var SecondRunnable {})
(set SecondRunnable.__index SecondRunnable)
(set SecondRunnable.className "SecondRunnable")
(set SecondRunnable.javaClassName "org.allbinary.game.layer.MultipassWaypointPathRunnable$SecondRunnable")
(setmetatable SecondRunnable {"__index" ARunnable})
(set MultipassWaypointPathRunnable.SecondRunnable SecondRunnable)
(fn SecondRunnable._init_fields [self]
  (if (= self.multipassWaypointPathRunnable_pSecondRunnable nil)
    (do
      (set self.multipassWaypointPathRunnable_pSecondRunnable nil))))
(fn SecondRunnable._jinit [self multipassWaypointPathRunnable]
  (java_super_init ARunnable self)
  (SecondRunnable._init_fields self)
  (set self.multipassWaypointPathRunnable_pSecondRunnable multipassWaypointPathRunnable)
  self)
(fn SecondRunnable.new [...]
  (var self (setmetatable {} SecondRunnable))
  (SecondRunnable._jinit self ...)
  self)
(fn SecondRunnable.newEnclosed [outer ...]
  (var self (setmetatable {"__javaOuter" outer} SecondRunnable))
  (SecondRunnable._jinit self ...)
  self)
(fn SecondRunnable.run [self]
  (self.multipassWaypointPathRunnable_pSecondRunnable:processSecondRunnable)
  (values))
(java_overload SecondRunnable "run" 0 nil "")
(var EndRunnable {})
(set EndRunnable.__index EndRunnable)
(set EndRunnable.className "EndRunnable")
(set EndRunnable.javaClassName "org.allbinary.game.layer.MultipassWaypointPathRunnable$EndRunnable")
(setmetatable EndRunnable {"__index" ARunnable})
(set MultipassWaypointPathRunnable.EndRunnable EndRunnable)
(fn EndRunnable._init_fields [self]
  (if (= self.multipassWaypointPathRunnable_pEndRunnable nil)
    (do
      (set self.multipassWaypointPathRunnable_pEndRunnable nil))))
(fn EndRunnable._jinit [self multipassWaypointPathRunnable]
  (java_super_init ARunnable self)
  (EndRunnable._init_fields self)
  (set self.multipassWaypointPathRunnable_pEndRunnable multipassWaypointPathRunnable)
  self)
(fn EndRunnable.new [...]
  (var self (setmetatable {} EndRunnable))
  (EndRunnable._jinit self ...)
  self)
(fn EndRunnable.newEnclosed [outer ...]
  (var self (setmetatable {"__javaOuter" outer} EndRunnable))
  (EndRunnable._jinit self ...)
  self)
(fn EndRunnable.run [self]
  (self.multipassWaypointPathRunnable_pEndRunnable:processEndRunnable)
  (values))
(java_overload EndRunnable "run" 0 nil "")
(fn MultipassWaypointPathRunnable._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.basicArrayListUtil_pMultipassWaypointPathRunnable (BasicArrayListUtil.getInstance))
  (set self.multipassState_pMultipassWaypointPathRunnable (MultipassState.new))
  (set self.done_pMultipassWaypointPathRunnable false)
  (set self.list_pMultipassWaypointPathRunnable (self.basicArrayListUtil_pMultipassWaypointPathRunnable:getImmutableInstance))
  (set self.pathFindingInfo_pMultipassWaypointPathRunnable (. (NullUtil.getInstance) "NULL_OBJECT"))
  (set self.FIRST_RUNNABLE_pMultipassWaypointPathRunnable (FirstRunnable.newEnclosed self self))
  (set self.SECOND_RUNNABLE_pMultipassWaypointPathRunnable (SecondRunnable.newEnclosed self self))
  (set self.END_RUNNABLE_pMultipassWaypointPathRunnable (EndRunnable.newEnclosed self self))
  (set self.ALREADY_ENDED_RUNNABLE_pMultipassWaypointPathRunnable ((fn []
      (var o (or (and ARunnable.new (ARunnable.new)) (setmetatable {} {"__index" ARunnable})))
      (fn o.run [self]
        (error ((. (require "java.lang.RuntimeException") "new")) 0)
        (values))
      (java_overload o "run" 0 nil "")
      o)))
  (set self.currentPassRunnable_pMultipassWaypointPathRunnable self.FIRST_RUNNABLE_pMultipassWaypointPathRunnable))
(fn MultipassWaypointPathRunnable._jinit [self]
  (java_super_init WaypointPathRunnableBase self)
  (MultipassWaypointPathRunnable._init_fields self)
  self)
(fn MultipassWaypointPathRunnable.new [...]
  (var self (setmetatable {} MultipassWaypointPathRunnable))
  (MultipassWaypointPathRunnable._jinit self ...)
  self)
(fn MultipassWaypointPathRunnable.setRunning [self isRunning]
  (set self.runningP isRunning)
  (if self.runningP
    (do
      (self:reset)
      (set self.done_pMultipassWaypointPathRunnable false))))
(do
  (java_overload MultipassWaypointPathRunnable "setRunning" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn MultipassWaypointPathRunnable.run [self]
  (var logUtil (LogUtil.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (self.currentPassRunnable_pMultipassWaypointPathRunnable:run)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (logUtil:put commonStrings.EXCEPTION self commonStrings.RUN e)
          (self:setRunning false)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload MultipassWaypointPathRunnable "run" 0 nil "")
(fn MultipassWaypointPathRunnable.reset2 [self]
  (set self.multipassState_pMultipassWaypointPathRunnable.step 0)
  (set self.multipassState_pMultipassWaypointPathRunnable.iteration 0)
  (set self.multipassState_pMultipassWaypointPathRunnable.iteration2 0)
  (set self.pathFindingInfo_pMultipassWaypointPathRunnable (. (NullUtil.getInstance) "NULL_OBJECT")))
(java_overload MultipassWaypointPathRunnable "reset2" 0 nil "")
(fn MultipassWaypointPathRunnable.finish [self]
  (self:reset2)
  (set self.currentPassRunnable_pMultipassWaypointPathRunnable self.ALREADY_ENDED_RUNNABLE_pMultipassWaypointPathRunnable)
  (set self.done_pMultipassWaypointPathRunnable true))
(java_overload MultipassWaypointPathRunnable "finish" 0 nil "")
(fn MultipassWaypointPathRunnable.isDone [self]
  self.done_pMultipassWaypointPathRunnable)
(java_overload MultipassWaypointPathRunnable "isDone" 0 nil "")
(fn MultipassWaypointPathRunnable.reset [self]
  (self:reset2)
  (set self.currentPassRunnable_pMultipassWaypointPathRunnable self.FIRST_RUNNABLE_pMultipassWaypointPathRunnable)
  (set self.done_pMultipassWaypointPathRunnable false))
(java_overload MultipassWaypointPathRunnable "reset" 0 nil "")
(fn MultipassWaypointPathRunnable.processFirstRunnable [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (: (self.pathFindingLayer:getWaypointRunnableLogHelper) "start" self.pathFindingLayer)
      (self:reset2)
      (var geographicMapCellPosition (self.pathFindingLayer:getCurrentGeographicMapCellPosition))
      (if (rawequal geographicMapCellPosition nil)
        (do
          (error ((. (require "java.lang.Exception") "new") "Should never be running here") 0)))
      (set self.pathFindingInfo_pMultipassWaypointPathRunnable (: (: (self.targetPathFindingLayer:getWaypointBehavior) "getWaypoint") "getPathFindingInfo" geographicMapCellPosition))
      (var localPathFindingInfo self.pathFindingInfo_pMultipassWaypointPathRunnable)
      (set self.list_pMultipassWaypointPathRunnable (: (: (self.targetPathFindingLayer:getWaypointBehavior) "getWaypoint") "getPathsList" geographicMapCellPosition localPathFindingInfo self.multipassState_pMultipassWaypointPathRunnable))
      (if (not (rawequal self.list_pMultipassWaypointPathRunnable (self.basicArrayListUtil_pMultipassWaypointPathRunnable:getImmutableInstance)))
        (do
          (self.END_RUNNABLE_pMultipassWaypointPathRunnable:run))
        (do
          (set self.currentPassRunnable_pMultipassWaypointPathRunnable self.SECOND_RUNNABLE_pMultipassWaypointPathRunnable))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self commonStrings.RUN e)
          (self:setRunning false)
          (self:finish)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload MultipassWaypointPathRunnable "processFirstRunnable" 0 nil "")
(fn MultipassWaypointPathRunnable.processSecondRunnable [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var geographicMapCellPosition (self.pathFindingLayer:getCurrentGeographicMapCellPosition))
      (var localPathFindingInfo self.pathFindingInfo_pMultipassWaypointPathRunnable)
      (set self.list_pMultipassWaypointPathRunnable (: (: (self.targetPathFindingLayer:getWaypointBehavior) "getWaypoint") "getPathsList" geographicMapCellPosition localPathFindingInfo self.multipassState_pMultipassWaypointPathRunnable))
      (if (not (rawequal self.list_pMultipassWaypointPathRunnable (self.basicArrayListUtil_pMultipassWaypointPathRunnable:getImmutableInstance)))
        (do
          (self.END_RUNNABLE_pMultipassWaypointPathRunnable:run))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self commonStrings.RUN e)
          (self:setRunning false)
          (self:finish)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload MultipassWaypointPathRunnable "processSecondRunnable" 0 nil "")
(fn MultipassWaypointPathRunnable.processEndRunnable [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var waypointBehavior (self.pathFindingLayer:getWaypointBehavior))
      (waypointBehavior:setWaypointPathsList self.list_pMultipassWaypointPathRunnable)
      (: (self.pathFindingLayer:getWaypointRunnableLogHelper) "end_" self.pathFindingLayer)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self commonStrings.RUN e)
          (self:setRunning false)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (self:finish)
  (values))
(java_overload MultipassWaypointPathRunnable "processEndRunnable" 0 nil "")
MultipassWaypointPathRunnable

