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
;; package org.allbinary.media.audio
(var PlayerComposite {})
(tset package.loaded "org.allbinary.media.audio.PlayerComposite" PlayerComposite)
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
(var Control (java_lazy "javax.microedition.media.Control"))
(var Controllable (java_lazy "javax.microedition.media.Controllable"))
(var MediaException (java_lazy "javax.microedition.media.MediaException"))
(var Player (java_lazy "javax.microedition.media.Player"))
(var PlayerListener (java_lazy "javax.microedition.media.PlayerListener"))
(var TimeBase (java_lazy "javax.microedition.media.TimeBase"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var GameTickTimeDelayHelper (java_lazy "org.allbinary.time.GameTickTimeDelayHelper"))
(var GameTickTimeDelayHelperFactory (java_lazy "org.allbinary.time.GameTickTimeDelayHelperFactory"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var Controllable2 (java_lazy "org.allbinary.media.audio.Controllable2"))
(var TimeBaseInterface (java_lazy "org.allbinary.media.audio.TimeBaseInterface"))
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
(set PlayerComposite.__index PlayerComposite)
(set PlayerComposite.className "PlayerComposite")
(set PlayerComposite.javaClassName "org.allbinary.media.audio.PlayerComposite")
(set PlayerComposite.java_implements " Controllable Player ")
(do
  (set PlayerComposite.java_interfaces (fn []
      [Controllable Player])))
(fn PlayerComposite._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.player nil)
    (do
      (set self.player nil)))
  (set self.timeElapsedHelper (TimeDelayHelper.new 0))
  (set self.gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.getInstance)))
(fn PlayerComposite._jinit [self player repeatTime]
  (PlayerComposite._init_fields self)
  (set self.player player)
  (set self.timeElapsedHelper.delay repeatTime)
  self)
(fn PlayerComposite.new [...]
  (var self (setmetatable {} PlayerComposite))
  (PlayerComposite._jinit self ...)
  self)
(fn PlayerComposite.addPlayerListener [self playerListener]
  (self.player:addPlayerListener playerListener)
  (values))
(fn PlayerComposite.removePlayerListener [self playerListener]
  (self.player:removePlayerListener playerListener)
  (values))
(fn PlayerComposite.close [self]
  (self.player:close)
  (values))
(fn PlayerComposite.deallocate [self]
  (self.player:deallocate)
  (values))
(fn PlayerComposite.getContentType [self]
  (self.player:getContentType))
(fn PlayerComposite.getDuration [self]
  (self.player:getDuration))
(fn PlayerComposite.getMediaTime [self]
  (self.player:getMediaTime))
(fn PlayerComposite.getTimeBase [self]
  (: self.player "getTimeBase"))
(fn PlayerComposite.setTimeBase [self timeBase]
  (: self.player "setTimeBase" timeBase)
  (values))
(fn PlayerComposite.prefetch [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.player:prefetch)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "prefetch" e))))
(fn PlayerComposite.realize [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.player:realize)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "realize" e))))
(fn PlayerComposite.getState [self]
  (self.player:getState))
(fn PlayerComposite.setLoopCount [self count]
  (self.player:setLoopCount count)
  (values))
(fn PlayerComposite.setMediaTime [self now]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (self.player:setMediaTime now))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "setMediaTime" e)
      (- 1))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn PlayerComposite.start [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (self.timeElapsedHelper:isTime self.gameTickTimeDelayHelper.startTime)
        (do
          (self.player:start))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.START_METHOD_NAME e))))
(fn PlayerComposite.stop [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.player:stop)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "stop" e))))
(fn PlayerComposite.getControl [self controlType]
  (self.player:getControl controlType))
(fn PlayerComposite.getControls [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn PlayerComposite.setVolume [self leftVolume rightVolume]
  (var controllable2 self.player)
  (controllable2:setVolume leftVolume rightVolume)
  (values))
(fn PlayerComposite.getPlayerP [self]
  self.player)
PlayerComposite

