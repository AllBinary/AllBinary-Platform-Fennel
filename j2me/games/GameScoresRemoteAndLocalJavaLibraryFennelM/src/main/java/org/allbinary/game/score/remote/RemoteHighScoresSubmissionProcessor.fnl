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
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var HashtableUtil (java_lazy "org.allbinary.util.HashtableUtil"))
(var RemoteHighScoresSubmissionProcessorInterface (require "org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessorInterface"))
(var RemoteHighScores (java_lazy "org.allbinary.game.score.remote.RemoteHighScores"))
(var RemoteHighScoresData (java_lazy "org.allbinary.game.score.remote.RemoteHighScoresData"))
(var XmlRpcRemoteHighScoresClient (java_lazy "org.allbinary.game.score.remote.XmlRpcRemoteHighScoresClient"))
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
(set RemoteHighScoresSubmissionProcessor.__index RemoteHighScoresSubmissionProcessor)
(set RemoteHighScoresSubmissionProcessor.className "RemoteHighScoresSubmissionProcessor")
(set RemoteHighScoresSubmissionProcessor.javaClassName "org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessor")
(set RemoteHighScoresSubmissionProcessor.java_implements " RemoteHighScoresSubmissionProcessorInterface ")
(do
  (set RemoteHighScoresSubmissionProcessor.java_interfaces (fn []
      [RemoteHighScoresSubmissionProcessorInterface])))
(fn RemoteHighScoresSubmissionProcessor._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.noCrypt (NoCrypt.new)))
(fn RemoteHighScoresSubmissionProcessor._jinit [self]
  (RemoteHighScoresSubmissionProcessor._init_fields self)
  self)
(fn RemoteHighScoresSubmissionProcessor.new [...]
  (var self (setmetatable {} RemoteHighScoresSubmissionProcessor))
  (RemoteHighScoresSubmissionProcessor._jinit self ...)
  self)
(fn RemoteHighScoresSubmissionProcessor.process [self remoteHighScores abeClientInformation highScore]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Begin Remote HighScores Submission" self self.commonStrings.PROCESS)
      (var gameInfoData (GameInfoData.getInstance))
      (var hashtable (abeClientInformation:toHashtable))
      (: (HashtableUtil.getInstance) "putAll" (: (highScore:getGameInfo) "toHashtable") hashtable)
      (hashtable:put (. (RemoteHighScoresData.getInstance) "CUSTOMER_USER_NAME") "None")
      (hashtable:put (. (RemoteHighScoresData.getInstance) "DISPLAY_NAME") (highScore:getName))
      (hashtable:put gameInfoData.SOFTWARE_INFORMATION (tostring (remoteHighScores:getSoftwareInformation)))
      (hashtable:put remoteHighScores.ASCENDING (tostring (remoteHighScores:getAscending)))
      (var displayInfoSingleton (DisplayInfoSingleton.getInstance))
      (hashtable:put displayInfoSingleton.ORIENTATION (: (BooleanFactory.getInstance) "toStringb" (displayInfoSingleton:isPortrait)))
      (hashtable:put (. (RemoteHighScoresData.getInstance) "GAME_CONFIGURATION") (tostring (GameConfigurationCentral.getInstance)))
      (hashtable:put (. (RemoteHighScoresData.getInstance) "SCORE") (tostring (highScore:getScore)))
      (if XmlRpcAbeClient.isOnline
        (do
          (var resultHashtable (: (XmlRpcRemoteHighScoresClient.new abeClientInformation "highscoresubmissionservicessl.php" "HighScoreSubmissionService.process") "get" hashtable self.noCrypt))
          (remoteHighScores:update resultHashtable))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e))))
RemoteHighScoresSubmissionProcessor

