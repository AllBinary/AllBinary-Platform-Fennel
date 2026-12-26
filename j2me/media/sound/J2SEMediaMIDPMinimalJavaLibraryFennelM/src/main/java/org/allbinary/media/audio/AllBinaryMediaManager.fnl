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
(var BufferedInputStream (java_lazy "java.io.BufferedInputStream"))
(var ByteArrayInputStream (java_lazy "java.io.ByteArrayInputStream"))
(var IOException (java_lazy "java.io.IOException"))
(var InputStream (java_lazy "java.io.InputStream"))
(var Manager (java_lazy "javax.microedition.media.Manager"))
(var MediaException (java_lazy "javax.microedition.media.MediaException"))
(var Player (java_lazy "javax.microedition.media.Player"))
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var AudioContentTypeDataFactory (java_lazy "org.allbinary.audio.AudioContentTypeDataFactory"))
(var ResourceUtil (java_lazy "org.allbinary.data.resource.ResourceUtil"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var GameFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.GameFeatureFactory"))
(var ProgressCanvasFactory (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
(var NoPlayer (java_lazy "org.allbinary.media.audio.NoPlayer"))
(var PCClipWavPlayer (java_lazy "org.allbinary.media.audio.PCClipWavPlayer"))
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
  (: (ProgressCanvasFactory.getInstance) "addNormalPortion" 50 "Media Manager")
  (: (Sounds.new soundsFactoryInterface) "init")
  (values))
(fn AllBinaryMediaManager.shutdown [soundsFactoryInterface]
  (: (Sounds.new soundsFactoryInterface) "stopAll")
  (: (Sounds.new soundsFactoryInterface) "closeAll")
  (: (TsUtil.getInstance) "gc")
  (values))
(fn AllBinaryMediaManager.createPlayer [resource]
  (var jf_ret_27 false)
  (var jf_val_27 nil)
  (if (and (and (not (rawequal resource nil)) (not (rawequal Manager.TONE_DEVICE_LOCATOR nil))) (= (string.sub resource 1 (length Manager.TONE_DEVICE_LOCATOR)) Manager.TONE_DEVICE_LOCATOR))
    (do
      (AllBinaryMediaManager.createPlayerFromInputStream (ByteArrayInputStream.new (. (NullUtil.getInstance) "NULL_BYTE_ARRAY")) (: (. (AudioContentTypeDataFactory.getInstance) "MIME_AUDIO_TONE") "getName"))) (: (Features.getInstance) "isFeature" (. (GameFeatureFactory.getInstance) "SOUND"))
    (do
      (var (try_ok try_error try_value) (pcall (fn []
      (var inputStream (: (ResourceUtil.getInstance) "getResourceAsStream" resource))
      (var bufferedInputStream (BufferedInputStream.new inputStream))
      (do
        (values "__jreturn" (PCClipWavPlayer.new bufferedInputStream))))))
      (if (not try_ok)
        (do
          (set try_error ((. (require "allbinary_java") "throwable") try_error))
          (if ((. (require "allbinary_java") "catches") try_error "Exception")
            (do
              (set try_ok true)
              (var e try_error)
              (var logUtil (LogUtil.getInstance))
              (var commonString (CommonStrings.getInstance))
              (logUtil:put commonString.EXCEPTION AllBinaryMediaManager.THIS AllBinaryMediaManager.CREATE_PLAYER e)
              (set jf_ret_27 true) (set jf_val_27 NoPlayer.NO_PLAYER)))))
      (if jf_ret_27 jf_val_27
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
  (error (java_exception "MediaException" "No Impl") 0)
  (values))
(fn AllBinaryMediaManager.playTone [frequency time volume]
  (do
    (if (= AllBinaryMediaManager.CLASS_LOCK_OBJECT nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (error (java_exception "MediaException" "No Impl") 0)))
(fn AllBinaryMediaManager.isInitialized []
  true)
(set AllBinaryMediaManager.CLASS_LOCK_OBJECT (SynchObject.new))
(set AllBinaryMediaManager.THIS "AllBinaryMediaManagerPC")
(set AllBinaryMediaManager.CREATE_PLAYER "createPlayer")
AllBinaryMediaManager

