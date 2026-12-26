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
;; package org.allbinary.game.input
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var PreGameSelectionGameInputProcessor {})
(tset package.loaded "org.allbinary.game.input.PreGameSelectionGameInputProcessor" PreGameSelectionGameInputProcessor)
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
(var Canvas (java_lazy "javax.microedition.lcdui.Canvas"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var LockedFeatureNotificationUtil (java_lazy "org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil"))
(var LockedUtil (java_lazy "org.allbinary.logic.system.security.licensing.LockedUtil"))
(var Processor (require "org.allbinary.canvas.Processor"))
(var AllBinaryGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
(var PreGameSelectorPaintable (java_lazy "org.allbinary.game.displayable.canvas.PreGameSelectorPaintable"))
(var GameKeyEventHandler (java_lazy "org.allbinary.game.input.event.GameKeyEventHandler"))
(var GameKeyEventUtil (java_lazy "org.allbinary.game.input.event.GameKeyEventUtil"))
(var GameState (java_lazy "org.allbinary.game.state.GameState"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var SecondaryPlayerQueueFactory (java_lazy "org.allbinary.media.audio.SecondaryPlayerQueueFactory"))
(var SelectSound (java_lazy "org.allbinary.media.audio.SelectSound"))
(var ABRunnable (require "org.allbinary.thread.ABRunnable"))
(var ThreadObjectUtil (java_lazy "org.allbinary.thread.ThreadObjectUtil"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var GameInputProcessorInterface (require "org.allbinary.game.input.GameInputProcessorInterface"))
(var PlayerGameInputCompositeInterface (require "org.allbinary.game.input.PlayerGameInputCompositeInterface"))
(var GameInputProcessorComposite (java_lazy "org.allbinary.game.input.GameInputProcessorComposite"))
(var PlayerGameInput (java_lazy "org.allbinary.game.input.PlayerGameInput"))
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
(set PreGameSelectionGameInputProcessor.__index PreGameSelectionGameInputProcessor)
(set PreGameSelectionGameInputProcessor.className "PreGameSelectionGameInputProcessor")
(set PreGameSelectionGameInputProcessor.javaClassName "org.allbinary.game.input.PreGameSelectionGameInputProcessor")
(setmetatable PreGameSelectionGameInputProcessor {"__index" Processor})
(set PreGameSelectionGameInputProcessor.java_implements " GameInputProcessorInterface PlayerGameInputCompositeInterface ")
(do
  (set PreGameSelectionGameInputProcessor.java_interfaces (fn []
      [GameInputProcessorInterface PlayerGameInputCompositeInterface])))
(var PreGameSelectionRunnable {})
(set PreGameSelectionRunnable.__index PreGameSelectionRunnable)
(set PreGameSelectionRunnable.className "PreGameSelectionRunnable")
(set PreGameSelectionRunnable.javaClassName "org.allbinary.game.input.PreGameSelectionGameInputProcessor$PreGameSelectionRunnable")
(setmetatable PreGameSelectionRunnable {"__index" ABRunnable})
(set PreGameSelectionGameInputProcessor.PreGameSelectionRunnable PreGameSelectionRunnable)
(fn PreGameSelectionRunnable._init_fields [self]
  (if (= self.inputProcessor_pPreGameSelectionRunnable nil)
    (do
      (set self.inputProcessor_pPreGameSelectionRunnable nil))))
(fn PreGameSelectionRunnable._jinit [self inputProcessor]
  (java_super_init ABRunnable self)
  (PreGameSelectionRunnable._init_fields self)
  (set self.inputProcessor_pPreGameSelectionRunnable inputProcessor)
  self)
(fn PreGameSelectionRunnable.new [...]
  (var self (setmetatable {} PreGameSelectionRunnable))
  (PreGameSelectionRunnable._jinit self ...)
  self)
(fn PreGameSelectionRunnable.newEnclosed [outer ...]
  (var self (setmetatable {"__javaOuter" outer} PreGameSelectionRunnable))
  (PreGameSelectionRunnable._jinit self ...)
  self)
(fn PreGameSelectionRunnable.run [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:setRunning true)
      (: (SecondaryPlayerQueueFactory.getInstance) "add" (SelectSound.getInstance))
      (self.inputProcessor_pPreGameSelectionRunnable.gameCanvas_pPreGameSelectionGameInputProcessor:setGameState self.inputProcessor_pPreGameSelectionRunnable.nextGameState_pPreGameSelectionGameInputProcessor)
      (: (GameKeyEventHandler.getInstance) "removeListener" (self.inputProcessor_pPreGameSelectionRunnable:getPlayerGameInput))
      (self:setRunning false)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self:setRunning false)
          (var logUtil (LogUtil.getInstance))
          (var commonStrings (CommonStrings.getInstance))
          (logUtil:put commonStrings.EXCEPTION self commonStrings.RUN e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload PreGameSelectionRunnable "run" 0 nil "")
(fn PreGameSelectionGameInputProcessor._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.gameCanvas_pPreGameSelectionGameInputProcessor nil)
    (do
      (set self.gameCanvas_pPreGameSelectionGameInputProcessor nil)))
  (if (= self.preGameSelectorPaintable_pPreGameSelectionGameInputProcessor nil)
    (do
      (set self.preGameSelectorPaintable_pPreGameSelectionGameInputProcessor nil)))
  (set self.inputTimeHelper_pPreGameSelectionGameInputProcessor (TimeDelayHelper.new 650))
  (if (= self.nextGameState_pPreGameSelectionGameInputProcessor nil)
    (do
      (set self.nextGameState_pPreGameSelectionGameInputProcessor nil)))
  (if (= self.playerGameInput_pPreGameSelectionGameInputProcessor nil)
    (do
      (set self.playerGameInput_pPreGameSelectionGameInputProcessor nil)))
  (if (= self.lockedIndex_pPreGameSelectionGameInputProcessor nil)
    (do
      (set self.lockedIndex_pPreGameSelectionGameInputProcessor 0)))
  (set self.abRunnable_pPreGameSelectionGameInputProcessor (PreGameSelectionRunnable.newEnclosed self self)))
(fn PreGameSelectionGameInputProcessor._jinit [self gameCanvas preGameSelectorPaintable nextGameState lockedIndex]
  (java_super_init Processor self)
  (PreGameSelectionGameInputProcessor._init_fields self)
  (set self.gameCanvas_pPreGameSelectionGameInputProcessor gameCanvas)
  (set self.preGameSelectorPaintable_pPreGameSelectionGameInputProcessor preGameSelectorPaintable)
  (set self.nextGameState_pPreGameSelectionGameInputProcessor nextGameState)
  (set self.playerGameInput_pPreGameSelectionGameInputProcessor (GameInputProcessorComposite.new "Pre Game Selection" self))
  (set self.lockedIndex_pPreGameSelectionGameInputProcessor lockedIndex)
  self)
(fn PreGameSelectionGameInputProcessor.new [...]
  (var self (setmetatable {} PreGameSelectionGameInputProcessor))
  (PreGameSelectionGameInputProcessor._jinit self ...)
  self)
(fn PreGameSelectionGameInputProcessor.process [self]
  (: (self:getPlayerGameInput) "update")
  (values))
(java_overload PreGameSelectionGameInputProcessor "process" 0 nil "")
(fn PreGameSelectionGameInputProcessor.onInput [self list_jf]
  (var size (list_jf:size))
  (var jf_brk_41 false)
  (for [index 0 (- size 1) &until jf_brk_41]
    (var anyType (list_jf:get index))
    (var key (GameKeyEventUtil.getKey anyType))
    (if (or (or (or (rawequal key Canvas.LEFT) (rawequal key Canvas.RIGHT)) (rawequal key Canvas.UP)) (rawequal key Canvas.DOWN))
      (do
        (if (self.inputTimeHelper_pPreGameSelectionGameInputProcessor:isTimeTNT)
          (do
            (: (SecondaryPlayerQueueFactory.getInstance) "add" (SelectSound.getInstance))
            (: (: (self:getPreGameSelectorPaintable) "getPreGameSelectionForm") "processInputKey" key)
            (set jf_brk_41 true)))) (rawequal key Canvas.KEY_NUM0)
      (do
        (var selectedIndex (: (self.preGameSelectorPaintable_pPreGameSelectionGameInputProcessor:getPreGameSelectionForm) "getSelectedIndex"))
        (if (or (< selectedIndex self.lockedIndex_pPreGameSelectionGameInputProcessor) (not (pick-values 1 (: (LockedUtil.getInstance) "isLocked"))))
          (do
            (if (not (pick-values 1 (self.abRunnable_pPreGameSelectionGameInputProcessor:isRunning)))
              (do
                (self.abRunnable_pPreGameSelectionGameInputProcessor:setRunning true)
                (: (ThreadObjectUtil.getInstance) "processThread" self.abRunnable_pPreGameSelectionGameInputProcessor)))
            (set jf_brk_41 true))
          (do
            (: (LockedFeatureNotificationUtil.getInstance) "fire"))))))
  (list_jf:clear)
  (values))
(do
  (java_overload PreGameSelectionGameInputProcessor "onInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList")))) "ClassOrInterfaceType:BasicArrayList"))
(fn PreGameSelectionGameInputProcessor.getPreGameSelectorPaintable [self]
  self.preGameSelectorPaintable_pPreGameSelectionGameInputProcessor)
(java_overload PreGameSelectionGameInputProcessor "getPreGameSelectorPaintable" 0 nil "")
(fn PreGameSelectionGameInputProcessor.processInput [self layerManager] nil)
(do
  (java_overload PreGameSelectionGameInputProcessor "processInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager")))) "ClassOrInterfaceType:AllBinaryLayerManager"))
(fn PreGameSelectionGameInputProcessor.initInputProcessors [self] nil)
(java_overload PreGameSelectionGameInputProcessor "initInputProcessors" 0 nil "")
(fn PreGameSelectionGameInputProcessor.getName [self]
  ((. (require "allbinary_java") "to_string") self))
(java_overload PreGameSelectionGameInputProcessor "getName" 0 nil "")
(fn PreGameSelectionGameInputProcessor.getPlayerGameInput [self]
  self.playerGameInput_pPreGameSelectionGameInputProcessor)
(java_overload PreGameSelectionGameInputProcessor "getPlayerGameInput" 0 nil "")
PreGameSelectionGameInputProcessor

