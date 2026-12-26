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
  (if (= self.demoGameMidlet_pCreateGameRunnable nil)
    (do
      (set self.demoGameMidlet_pCreateGameRunnable nil)))
  (if (= self.hashtable_pCreateGameRunnable nil)
    (do
      (set self.hashtable_pCreateGameRunnable nil)))
  (if (= self.startGameMidletEvent_pCreateGameRunnable nil)
    (do
      (set self.startGameMidletEvent_pCreateGameRunnable nil))))
(fn CreateGameRunnable._jinit [self demoGameMidlet hashtable]
  (CreateGameRunnable._init_fields self)
  (set self.demoGameMidlet_pCreateGameRunnable demoGameMidlet)
  (set self.hashtable_pCreateGameRunnable hashtable)
  (set self.startGameMidletEvent_pCreateGameRunnable (DemoGameMidletEvent.new self (. (DemoGameMidletStateFactory.getInstance) "START_GAME")))
  self)
(fn CreateGameRunnable.new [...]
  (var self (setmetatable {} CreateGameRunnable))
  (CreateGameRunnable._jinit self ...)
  self)
(fn CreateGameRunnable.run [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START_RUNNABLE self self.commonStrings.RUN)
      (var progressCanvas (ProgressCanvasFactory.getInstance))
      (self.demoGameMidlet_pCreateGameRunnable:commandAction (. (MyCommandsFactory.getInstance) "SET_DISPLAYABLE") progressCanvas)
      (self.demoGameMidlet_pCreateGameRunnable:stopGameCanvasRunnableInterface)
      (self.demoGameMidlet_pCreateGameRunnable:setGameCanvasRunnableInterface (self.demoGameMidlet_pCreateGameRunnable:createGameCanvasRunnableInterface))
      (: (self.demoGameMidlet_pCreateGameRunnable:getGameCanvasRunnableInterface) "setLoadStateHashtable" self.hashtable_pCreateGameRunnable)
      (self.demoGameMidlet_pCreateGameRunnable:startGameCanvasRunnableInterface)
      (: (DemoGameMidletEventHandler.getInstance) "fireEvent" self.startGameMidletEvent_pCreateGameRunnable)
      (self.logUtil:putF self.commonStrings.END_RUNNABLE self self.commonStrings.RUN)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.RUN e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
CreateGameRunnable

