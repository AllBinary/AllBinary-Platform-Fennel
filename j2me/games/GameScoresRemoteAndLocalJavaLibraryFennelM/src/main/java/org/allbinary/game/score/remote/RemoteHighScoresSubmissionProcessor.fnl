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
;; package org.allbinary.game.score.remote
(var RemoteHighScoresSubmissionProcessor {})
(tset package.loaded "org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessor" RemoteHighScoresSubmissionProcessor)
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
(var GameInfoData (java_lazy "org.allbinary.game.GameInfoData"))
(var GameConfigurationCentral (java_lazy "org.allbinary.game.configuration.GameConfigurationCentral"))
(var HighScore (java_lazy "org.allbinary.game.score.HighScore"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var XmlRpcAbeClient (java_lazy "org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var NoCrypt (java_lazy "org.allbinary.logic.system.security.crypt.jcehelper.NoCrypt"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var HashtableUtil (java_lazy "org.allbinary.util.HashtableUtil"))
(var RemoteHighScoresSubmissionProcessorInterface (require "org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessorInterface"))
(var RemoteHighScores (java_lazy "org.allbinary.game.score.remote.RemoteHighScores"))
(var RemoteHighScoresData (java_lazy "org.allbinary.game.score.remote.RemoteHighScoresData"))
(var XmlRpcRemoteHighScoresClient (java_lazy "org.allbinary.game.score.remote.XmlRpcRemoteHighScoresClient"))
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
(set RemoteHighScoresSubmissionProcessor.__index RemoteHighScoresSubmissionProcessor)
(set RemoteHighScoresSubmissionProcessor.className "RemoteHighScoresSubmissionProcessor")
(set RemoteHighScoresSubmissionProcessor.javaClassName "org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessor")
(set RemoteHighScoresSubmissionProcessor.java_implements " RemoteHighScoresSubmissionProcessorInterface ")
(do
  (set RemoteHighScoresSubmissionProcessor.java_interfaces (fn []
      [RemoteHighScoresSubmissionProcessorInterface])))
(fn RemoteHighScoresSubmissionProcessor._init_fields [self]
  (set self.lockObject_pRemoteHighScoresSubmissionProcessor (SynchObject.new))
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.noCrypt_pRemoteHighScoresSubmissionProcessor (NoCrypt.new)))
(fn RemoteHighScoresSubmissionProcessor._jinit [self]
  (RemoteHighScoresSubmissionProcessor._init_fields self)
  self)
(fn RemoteHighScoresSubmissionProcessor.new [...]
  (var self (setmetatable {} RemoteHighScoresSubmissionProcessor))
  (RemoteHighScoresSubmissionProcessor._jinit self ...)
  self)
(fn RemoteHighScoresSubmissionProcessor.process [self remoteHighScores abeClientInformation highScore]
  (do
    (if (= self.lockObject_pRemoteHighScoresSubmissionProcessor nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Begin Remote HighScores Submission" self self.commonStrings.PROCESS)
      (var gameInfoData (GameInfoData.getInstance))
      (var hashtable (abeClientInformation:toHashtable))
      (: (HashtableUtil.getInstance) "putAll" (: (highScore:getGameInfo) "toHashtable") hashtable)
      (hashtable:put (. (RemoteHighScoresData.getInstance) "CUSTOMER_USER_NAME") "None")
      (hashtable:put (. (RemoteHighScoresData.getInstance) "DISPLAY_NAME") (highScore:getName))
      (hashtable:put gameInfoData.SOFTWARE_INFORMATION ((. (require "allbinary_java") "to_string") (remoteHighScores:getSoftwareInformation)))
      (hashtable:put remoteHighScores.ASCENDING ((. (require "allbinary_java") "to_string") (remoteHighScores:getAscending)))
      (var displayInfoSingleton (DisplayInfoSingleton.getInstance))
      (hashtable:put displayInfoSingleton.ORIENTATION (: (BooleanFactory.getInstance) "toStringb" (displayInfoSingleton:isPortrait)))
      (hashtable:put (. (RemoteHighScoresData.getInstance) "GAME_CONFIGURATION") ((. (require "allbinary_java") "to_string") (GameConfigurationCentral.getInstance)))
      (hashtable:put (. (RemoteHighScoresData.getInstance) "SCORE") ((. (require "java.lang.Long") "toString") (highScore:getScore)))
      (if XmlRpcAbeClient.isOnline
        (do
          (var resultHashtable (: (XmlRpcRemoteHighScoresClient.new abeClientInformation "highscoresubmissionservicessl.php" "HighScoreSubmissionService.process") "get" hashtable self.noCrypt_pRemoteHighScoresSubmissionProcessor))
          (remoteHighScores:update resultHashtable))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e)))))
    (if (not try_ok)
      (do
        (error try_error 0)))))
RemoteHighScoresSubmissionProcessor

