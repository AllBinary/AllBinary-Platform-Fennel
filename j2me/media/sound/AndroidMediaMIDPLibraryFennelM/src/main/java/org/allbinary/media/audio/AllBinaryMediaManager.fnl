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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AllBinaryMediaManager {})
(tset package.loaded "org.allbinary.media.audio.AllBinaryMediaManager" AllBinaryMediaManager)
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
(var IOException (java_lazy "java.io.IOException"))
(var InputStream (java_lazy "java.io.InputStream"))
(var MediaException (java_lazy "javax.microedition.media.MediaException"))
(var Player (java_lazy "javax.microedition.media.Player"))
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var GameFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.GameFeatureFactory"))
(var ProgressCanvasFactory (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory"))
(var ABSystemWrapper (java_lazy "org.allbinary.logic.ABSystemWrapper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
(var AndroidMediaPlayerWrapper (java_lazy "org.allbinary.media.audio.AndroidMediaPlayerWrapper"))
(var MediaPlayerUtil (java_lazy "org.allbinary.media.audio.MediaPlayerUtil"))
(var NoPlayer (java_lazy "org.allbinary.media.audio.NoPlayer"))
(var PlayerComposite (java_lazy "org.allbinary.media.audio.PlayerComposite"))
(var Sound (java_lazy "org.allbinary.media.audio.Sound"))
(var Sounds (java_lazy "org.allbinary.media.audio.Sounds"))
(var SoundsFactoryInterface (java_lazy "org.allbinary.media.audio.SoundsFactoryInterface"))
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
(fn java_instanceof_interface [interface wanted depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (= interface wanted)
    (do
      true)
    (do
      (if (or (not= (type interface) "table") (> depth 32))
        (do
          false)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_instanceof_interface each_jf wanted (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            false)))))))
(fn java_instanceof [object class]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_13) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var interfaces (rawget metatable "java_interfaces"))
      (if (not= interfaces nil)
        (do
          (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
            (if (java_instanceof_interface each_jf class 0)
              (do
                (set jf_ret_13 true) (set jf_val_13 true))))))
      (when (not jf_ret_13)
        (var parent (getmetatable metatable))
        (set metatable (and parent (java_real parent.__index))))))
  (if jf_ret_13 jf_val_13
    (do
    false)))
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
(set AllBinaryMediaManager.__index AllBinaryMediaManager)
(set AllBinaryMediaManager.className "AllBinaryMediaManager")
(set AllBinaryMediaManager.javaClassName "org.allbinary.media.audio.AllBinaryMediaManager")
(fn AllBinaryMediaManager._jinit [self]
  self)
(fn AllBinaryMediaManager.new [...]
  (var self (setmetatable {} AllBinaryMediaManager))
  (AllBinaryMediaManager._jinit self ...)
  self)
(fn AllBinaryMediaManager.isMuted []
  false)
(fn AllBinaryMediaManager.setMuted [aMuted] nil)
(fn AllBinaryMediaManager.update []
  true)
(fn AllBinaryMediaManager.init [soundsFactoryInterface]
  (var logUtil (LogUtil.getInstance))
  (var commonString (CommonStrings.getInstance))
  (logUtil:putF commonString.START AllBinaryMediaManager.THIS commonString.INIT)
  (AllBinaryMediaManager.shutdown soundsFactoryInterface)
  (: (ProgressCanvasFactory.getInstance) "addNormalPortion" 50 "Media Manager")
  (: (TsUtil.getInstance) "gc")
  (: (Sounds.new soundsFactoryInterface) "init")
  (logUtil:putF commonString.END AllBinaryMediaManager.THIS commonString.INIT)
  (values))
(fn AllBinaryMediaManager.shutdown [soundsFactoryInterface]
  (var logUtil (LogUtil.getInstance))
  (var commonString (CommonStrings.getInstance))
  (logUtil:putF commonString.START AllBinaryMediaManager.THIS "shutdown")
  (if (soundsFactoryInterface:isInitialized)
    (do
      (: (Sounds.new soundsFactoryInterface) "stopAll")
      (var soundInterfaceArray (soundsFactoryInterface:getSoundInterfaceArray))
      (var player nil)
      (var player2 nil)
      (var androidMediaPlayerWrapper nil)
      (for [i 0 (- (or soundInterfaceArray.n (length soundInterfaceArray)) 1)]
        (if (not (rawequal (. soundInterfaceArray (+ i 1)) nil))
          (do
            (set player (: (. soundInterfaceArray (+ i 1)) "getPlayerP"))
            (if (not (rawequal player nil))
              (do
                (set player2 (: player "getPlayerP"))
                (if (java_instanceof player2 AndroidMediaPlayerWrapper)
                  (do
                    (set androidMediaPlayerWrapper player2)
                    (: (MediaPlayerUtil.getInstance) "waitForMediaPlayer" (androidMediaPlayerWrapper:getMediaPlayer)))
                  (do
                    (error ((. (require "java.lang.Exception") "new") (.. "Unknown Property Player: " ((. (require "allbinary_java") "to_string") (or (. ((. (require "allbinary_java") "get_class") player) "javaClassName") (. ((. (require "allbinary_java") "get_class") player) "className"))))) 0))))))))
      (: (Sounds.new soundsFactoryInterface) "closeAll")
      (: (TsUtil.getInstance) "gc")
      (soundsFactoryInterface:setInitialized false)
      (set AllBinaryMediaManager.mostUsedTotal 0)))
  (logUtil:putF commonString.START AllBinaryMediaManager.THIS "shutdown")
  (values))
(fn AllBinaryMediaManager.createPlayer [resource]
  (var jf_ret_33 false)
  (var jf_val_33 nil)
  (set AllBinaryMediaManager.mostUsedTotal (- (band (+ (+ AllBinaryMediaManager.mostUsedTotal 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var logUtil (LogUtil.getInstance))
  (if (: (Features.getInstance) "isFeature" (. (GameFeatureFactory.getInstance) "SOUND"))
    (do
      (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (AndroidMediaPlayerWrapper.new resource))))))
      (if (not try_ok)
        (do
          (set try_error ((. (require "allbinary_java") "throwable") try_error))
          (if ((. (require "allbinary_java") "catches") try_error "Exception")
            (do
              (set try_ok true)
              (var e try_error)
              (logUtil:put (.. "Could not create AndroidMediaPlayerWrapper using NoPlayer at " (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "TOTAL_LABEL")) ((. (require "allbinary_java") "to_string") AllBinaryMediaManager.mostUsedTotal))) AllBinaryMediaManager.THIS "createPlayer" e)
              (set jf_ret_33 true) (set jf_val_33 NoPlayer.NO_PLAYER)))))
      (if jf_ret_33 jf_val_33
        (do
        (if (not try_ok)
          (do
            (error try_error 0)))
        (if (and try_ok (= try_error "__jreturn"))
          (do
            try_value)
          (values)))))
    (do
      NoPlayer.NO_PLAYER)))
(fn AllBinaryMediaManager.createPlayerFromInputStream [stream type]
  (error (java_exception "MediaException" "No Input Stream Player") 0)
  (values))
(fn AllBinaryMediaManager.playTone [frequency time volume]
  (do
    (if (= AllBinaryMediaManager.CLASS_LOCK_OBJECT nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (error (java_exception "MediaException" "No Tone Player") 0)))
(fn AllBinaryMediaManager.isInitialized []
  true)
(set AllBinaryMediaManager.CLASS_LOCK_OBJECT (SynchObject.new))
(set AllBinaryMediaManager.THIS "AllBinaryMediaManagerAndroid")
(set AllBinaryMediaManager.mostUsedTotal 0)
AllBinaryMediaManager

