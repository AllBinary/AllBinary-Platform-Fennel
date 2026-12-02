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
;; package org.allbinary.game.displayable.canvas
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var NullGameCanvas {})
(tset package.loaded "org.allbinary.game.displayable.canvas.NullGameCanvas" NullGameCanvas)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var NullCommandListener (java_lazy "javax.microedition.lcdui.NullCommandListener"))
(var BasicBuildGameInitializerFactory (java_lazy "org.allbinary.game.init.BasicBuildGameInitializerFactory"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var NoHighScoresFactory (java_lazy "org.allbinary.game.score.NoHighScoresFactory"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var AllBinaryGameCanvas (require "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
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
(fn java_super [class name count]
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_22) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_22 true) (set jf_val_22 method)))
    (when (not jf_ret_22)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_22 true) (set jf_val_22 method)))
      (when (not jf_ret_22)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_22 jf_val_22
    (do
    (. class name))))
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
(set NullGameCanvas.__index NullGameCanvas)
(set NullGameCanvas.className "NullGameCanvas")
(set NullGameCanvas.javaClassName "org.allbinary.game.displayable.canvas.NullGameCanvas")
(setmetatable NullGameCanvas {"__index" AllBinaryGameCanvas})
(fn NullGameCanvas._init_fields [self]
  (set self.runningNull true))
(fn NullGameCanvas.createNull []
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (NullGameCanvas.new (AllBinaryGameLayerManager.getNullInstance)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (: (LogUtil.getInstance) "put" (. (CommonStrings.getInstance) "EXCEPTION") "NullGameCanvas" (. (CommonStrings.getInstance) "GET_INSTANCE") e)
      (error ((. (require "java.lang.RuntimeException") "new")) 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn NullGameCanvas.getInstance []
  (if (rawequal NullGameCanvas.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set NullGameCanvas.instance_f (NullGameCanvas.createNull))))
  NullGameCanvas.instance_f)
(fn NullGameCanvas.createCanvas [gameLayerManager]
  (var nullGameCanvas (NullGameCanvas.new gameLayerManager))
  (nullGameCanvas:setInitialized true)
  (nullGameCanvas:setTitle NullGameCanvas.NO_GAME)
  nullGameCanvas)
(fn NullGameCanvas._jinit [self gameLayerManager]
  (java_super_init AllBinaryGameCanvas self NullCommandListener.NULL_COMMAND_LISTENER gameLayerManager (NoHighScoresFactory.getInstance) BasicBuildGameInitializerFactory.NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY false)
  (NullGameCanvas._init_fields self)
  ((java_super AllBinaryGameCanvas "setWait" 1) self 1200)
  self)
(fn NullGameCanvas.new [...]
  (var self (setmetatable {} NullGameCanvas))
  (NullGameCanvas._jinit self ...)
  self)
(fn NullGameCanvas.isGameOver [self]
  false)
(java_overload NullGameCanvas "isGameOver" 0)
(fn NullGameCanvas.setRunning [self running]
  (set self.runningNull running))
(do
  (java_overload NullGameCanvas "setRunning" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn NullGameCanvas.isRunning [self]
  self.runningNull)
(java_overload NullGameCanvas "isRunning" 0)
(fn NullGameCanvas.pause [self]
  (self:setPaused true)
  (values))
(java_overload NullGameCanvas "pause" 0)
(fn NullGameCanvas.unPause [self]
  (self:setPaused false)
  (values))
(java_overload NullGameCanvas "unPause" 0)
(fn NullGameCanvas.initCommands [self cmdListener]
  (self:removeAllCommands)
  (self:setCommandListener cmdListener)
  (values))
(do
  (java_overload NullGameCanvas "initCommands" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CommandListener"))))))
(fn NullGameCanvas.buildGameInit [self isProgress] nil)
(do
  (java_overload NullGameCanvas "buildGameInit" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn NullGameCanvas.draw [self graphics] nil)
(do
  (java_overload NullGameCanvas "draw" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn NullGameCanvas.run [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START_RUNNABLE self self.commonStrings.RUN)
      (self.logUtil:putF self.commonStrings.END_RUNNABLE self self.commonStrings.RUN)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.RUN e))))
(java_overload NullGameCanvas "run" 0)
(fn NullGameCanvas.getType [self]
  NullGameCanvas.TYPE)
(java_overload NullGameCanvas "getType" 0)
(set NullGameCanvas.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
(set NullGameCanvas.NO_GAME "No Background Game")
(set NullGameCanvas.TYPE 1)
NullGameCanvas

