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
(set PlayerComposite.__index PlayerComposite)
(set PlayerComposite.className "PlayerComposite")
(set PlayerComposite.javaClassName "org.allbinary.media.audio.PlayerComposite")
(set PlayerComposite.java_implements " Controllable Player ")
(do
  (set PlayerComposite.java_interfaces (fn []
      [Controllable Player])))
(fn PlayerComposite._init_fields [self]
  (set self.lockObject_pPlayerComposite {})
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pPlayerComposite (CommonStrings.getInstance))
  (if (= self.player_pPlayerComposite nil)
    (do
      (set self.player_pPlayerComposite nil)))
  (set self.timeElapsedHelper_pPlayerComposite (TimeDelayHelper.new 0))
  (set self.gameTickTimeDelayHelper_pPlayerComposite (GameTickTimeDelayHelperFactory.getInstance)))
(fn PlayerComposite._jinit [self player repeatTime]
  (PlayerComposite._init_fields self)
  (set self.player_pPlayerComposite player)
  (set self.timeElapsedHelper_pPlayerComposite.delay repeatTime)
  self)
(fn PlayerComposite.new [...]
  (var self (setmetatable {} PlayerComposite))
  (PlayerComposite._jinit self ...)
  self)
(fn PlayerComposite.addPlayerListener [self playerListener]
  (do
    (if (= self.lockObject_pPlayerComposite nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self.player_pPlayerComposite:addPlayerListener playerListener)))
(fn PlayerComposite.removePlayerListener [self playerListener]
  (self.player_pPlayerComposite:removePlayerListener playerListener)
  (values))
(fn PlayerComposite.close [self]
  (self.player_pPlayerComposite:close)
  (values))
(fn PlayerComposite.deallocate [self]
  (self.player_pPlayerComposite:deallocate)
  (values))
(fn PlayerComposite.getContentType [self]
  (self.player_pPlayerComposite:getContentType))
(fn PlayerComposite.getDuration [self]
  (self.player_pPlayerComposite:getDuration))
(fn PlayerComposite.getMediaTime [self]
  (self.player_pPlayerComposite:getMediaTime))
(fn PlayerComposite.getTimeBase [self]
  (: self.player_pPlayerComposite "getTimeBase"))
(fn PlayerComposite.setTimeBase [self timeBase]
  (do
    (if (= self.lockObject_pPlayerComposite nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (: self.player_pPlayerComposite "setTimeBase" timeBase)))
(fn PlayerComposite.prefetch [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.player_pPlayerComposite:prefetch)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pPlayerComposite.EXCEPTION self "prefetch" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn PlayerComposite.realize [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.player_pPlayerComposite:realize)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pPlayerComposite.EXCEPTION self "realize" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn PlayerComposite.getState [self]
  (self.player_pPlayerComposite:getState))
(fn PlayerComposite.setLoopCount [self count]
  (self.player_pPlayerComposite:setLoopCount count)
  (values))
(fn PlayerComposite.setMediaTime [self now]
  (var jf_ret_40 false)
  (var jf_val_40 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (self.player_pPlayerComposite:setMediaTime now))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pPlayerComposite.EXCEPTION self "setMediaTime" e)
          (set jf_ret_40 true) (set jf_val_40 (- 1))))))
  (if jf_ret_40 jf_val_40
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn PlayerComposite.start [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (self.timeElapsedHelper_pPlayerComposite:isTime self.gameTickTimeDelayHelper_pPlayerComposite.startTime)
        (do
          (self.player_pPlayerComposite:start))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pPlayerComposite.EXCEPTION self self.commonStrings_pPlayerComposite.START_METHOD_NAME e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn PlayerComposite.stop [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.player_pPlayerComposite:stop)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pPlayerComposite.EXCEPTION self "stop" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn PlayerComposite.getControl [self controlType]
  (self.player_pPlayerComposite:getControl controlType))
(fn PlayerComposite.getControls [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn PlayerComposite.setVolume [self leftVolume rightVolume]
  (var controllable2 self.player_pPlayerComposite)
  (controllable2:setVolume leftVolume rightVolume)
  (values))
(fn PlayerComposite.getPlayerP [self]
  self.player_pPlayerComposite)
PlayerComposite

