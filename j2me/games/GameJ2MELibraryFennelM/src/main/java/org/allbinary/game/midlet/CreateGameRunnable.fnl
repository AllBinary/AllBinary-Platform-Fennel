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
;; package org.allbinary.game.midlet
(var CreateGameRunnable {})
(tset package.loaded "org.allbinary.game.midlet.CreateGameRunnable" CreateGameRunnable)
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
(var ProgressCanvas (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvas"))
(var ProgressCanvasFactory (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory"))
(var MyCommandsFactory (java_lazy "org.allbinary.graphics.displayable.command.MyCommandsFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var Runnable (require "java.lang.Runnable"))
(var DemoGameMidlet (java_lazy "org.allbinary.game.midlet.DemoGameMidlet"))
(var DemoGameMidletEvent (java_lazy "org.allbinary.game.midlet.DemoGameMidletEvent"))
(var DemoGameMidletEventHandler (java_lazy "org.allbinary.game.midlet.DemoGameMidletEventHandler"))
(var DemoGameMidletStateFactory (java_lazy "org.allbinary.game.midlet.DemoGameMidletStateFactory"))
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
(set CreateGameRunnable.__index CreateGameRunnable)
(set CreateGameRunnable.className "CreateGameRunnable")
(set CreateGameRunnable.javaClassName "org.allbinary.game.midlet.CreateGameRunnable")
(set CreateGameRunnable.java_implements " Runnable ")
(do
  (set CreateGameRunnable.java_interfaces (fn []
      [Runnable])))
(fn CreateGameRunnable._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.demoGameMidlet nil)
    (do
      (set self.demoGameMidlet nil)))
  (if (= self.hashtable nil)
    (do
      (set self.hashtable nil)))
  (if (= self.startGameMidletEvent nil)
    (do
      (set self.startGameMidletEvent nil))))
(fn CreateGameRunnable._jinit [self demoGameMidlet hashtable]
  (CreateGameRunnable._init_fields self)
  (set self.demoGameMidlet demoGameMidlet)
  (set self.hashtable hashtable)
  (set self.startGameMidletEvent (DemoGameMidletEvent.new self (. (DemoGameMidletStateFactory.getInstance) "START_GAME")))
  self)
(fn CreateGameRunnable.new [...]
  (var self (setmetatable {} CreateGameRunnable))
  (CreateGameRunnable._jinit self ...)
  self)
(fn CreateGameRunnable.run [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START_RUNNABLE self self.commonStrings.RUN)
      (var progressCanvas (ProgressCanvasFactory.getInstance))
      (self.demoGameMidlet:commandAction (. (MyCommandsFactory.getInstance) "SET_DISPLAYABLE") progressCanvas)
      (self.demoGameMidlet:stopGameCanvasRunnableInterface)
      (self.demoGameMidlet:setGameCanvasRunnableInterface (self.demoGameMidlet:createGameCanvasRunnableInterface))
      (: (self.demoGameMidlet:getGameCanvasRunnableInterface) "setLoadStateHashtable" self.hashtable)
      (self.demoGameMidlet:startGameCanvasRunnableInterface)
      (: (DemoGameMidletEventHandler.getInstance) "fireEvent" self.startGameMidletEvent)
      (self.logUtil:putF self.commonStrings.END_RUNNABLE self self.commonStrings.RUN)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.RUN e))))
CreateGameRunnable

