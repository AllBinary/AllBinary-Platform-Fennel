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
(var DemoRunnable {})
(tset package.loaded "org.allbinary.game.midlet.DemoRunnable" DemoRunnable)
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
(var ProgressCanvasFactory (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory"))
(var MyCommandsFactory (java_lazy "org.allbinary.graphics.displayable.command.MyCommandsFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set DemoRunnable.__index DemoRunnable)
(set DemoRunnable.className "DemoRunnable")
(set DemoRunnable.javaClassName "org.allbinary.game.midlet.DemoRunnable")
(set DemoRunnable.java_implements " Runnable ")
(do
  (set DemoRunnable.java_interfaces (fn []
      [Runnable])))
(fn DemoRunnable._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.demoGameMidlet nil)
    (do
      (set self.demoGameMidlet nil)))
  (if (= self.startDemoGameMidletEvent nil)
    (do
      (set self.startDemoGameMidletEvent nil))))
(fn DemoRunnable._jinit [self demoGameMidlet]
  (DemoRunnable._init_fields self)
  (set self.demoGameMidlet demoGameMidlet)
  (set self.startDemoGameMidletEvent (DemoGameMidletEvent.new self.demoGameMidlet (. (DemoGameMidletStateFactory.getInstance) "START_DEMO")))
  self)
(fn DemoRunnable.new [...]
  (var self (setmetatable {} DemoRunnable))
  (DemoRunnable._jinit self ...)
  self)
(fn DemoRunnable.run [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "START_LABEL")) "append" "GameCanvasRunnableInterface")) self self.commonStrings.RUN)
      (self.demoGameMidlet:commandAction (. (MyCommandsFactory.getInstance) "SET_DISPLAYABLE") (ProgressCanvasFactory.getInstance))
      (self.demoGameMidlet:setGameCanvasRunnableInterface (self.demoGameMidlet:createDemoGameCanvasRunnableInterface))
      (self.demoGameMidlet:demoSetup)
      (: (DemoGameMidletEventHandler.getInstance) "fireEvent" self.startDemoGameMidletEvent)
      (self.demoGameMidlet:startGameCanvasRunnableInterface)
      (self.demoGameMidlet:postDemoSetup)
      (self.logUtil:putF self.commonStrings.END_RUNNABLE self self.commonStrings.RUN)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.RUN e))))
DemoRunnable

