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
(fn java_instanceof [object class]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_11) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var parent (getmetatable metatable))
      (set metatable (and parent parent.__index))))
  (if jf_ret_11 jf_val_11
    (do
    false)))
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
                    (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Unknown Property Player: ") ((. (require "allbinary_java") "to_string") (or (. (getmetatable player) "javaClassName") (. (getmetatable player) "className"))))) 0))))))))
      (: (Sounds.new soundsFactoryInterface) "closeAll")
      (: (TsUtil.getInstance) "gc")
      (soundsFactoryInterface:setInitialized false)
      (set AllBinaryMediaManager.mostUsedTotal 0)))
  (logUtil:putF commonString.START AllBinaryMediaManager.THIS "shutdown")
  (values))
(fn AllBinaryMediaManager.createPlayer [resource]
  (set AllBinaryMediaManager.mostUsedTotal (+ AllBinaryMediaManager.mostUsedTotal 1))
  (var logUtil (LogUtil.getInstance))
  (if (: (Features.getInstance) "isFeature" (. (GameFeatureFactory.getInstance) "SOUND"))
    (do
      (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (AndroidMediaPlayerWrapper.new resource))))))
      (if (not try_ok)
        (do
          (var e try_error)
          (if (not= (type e) "table")
            (do
              (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
          (logUtil:put (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Could not create AndroidMediaPlayerWrapper using NoPlayer at ") ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "TOTAL_LABEL")))) ((. (require "allbinary_java") "to_string") AllBinaryMediaManager.mostUsedTotal)) AllBinaryMediaManager.THIS "createPlayer" e)
          NoPlayer.NO_PLAYER)
        (do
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
  (error (java_exception "MediaException" "No Tone Player") 0)
  (values))
(fn AllBinaryMediaManager.isInitialized []
  true)
(set AllBinaryMediaManager.THIS "AllBinaryMediaManagerAndroid")
(set AllBinaryMediaManager.mostUsedTotal 0)
AllBinaryMediaManager

