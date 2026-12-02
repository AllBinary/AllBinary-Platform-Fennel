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
(var RemoteHighScoresProcessor {})
(tset package.loaded "org.allbinary.game.score.remote.RemoteHighScoresProcessor" RemoteHighScoresProcessor)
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
(var GameInfo (java_lazy "org.allbinary.game.GameInfo"))
(var GameInfoData (java_lazy "org.allbinary.game.GameInfoData"))
(var GameConfigurationCentral (java_lazy "org.allbinary.game.configuration.GameConfigurationCentral"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var XmlRpcAbeClient (java_lazy "org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var NoCrypt (java_lazy "org.allbinary.logic.system.security.crypt.jcehelper.NoCrypt"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var HashtableUtil (java_lazy "org.allbinary.util.HashtableUtil"))
(var RemoteHighScoresProcessorInterface (require "org.allbinary.game.score.remote.RemoteHighScoresProcessorInterface"))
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
(set RemoteHighScoresProcessor.__index RemoteHighScoresProcessor)
(set RemoteHighScoresProcessor.className "RemoteHighScoresProcessor")
(set RemoteHighScoresProcessor.javaClassName "org.allbinary.game.score.remote.RemoteHighScoresProcessor")
(set RemoteHighScoresProcessor.java_implements " RemoteHighScoresProcessorInterface ")
(do
  (set RemoteHighScoresProcessor.java_interfaces (fn []
      [RemoteHighScoresProcessorInterface])))
(fn RemoteHighScoresProcessor._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.noCrypt (NoCrypt.new)))
(fn RemoteHighScoresProcessor._jinit [self]
  (RemoteHighScoresProcessor._init_fields self)
  self)
(fn RemoteHighScoresProcessor.new [...]
  (var self (setmetatable {} RemoteHighScoresProcessor))
  (RemoteHighScoresProcessor._jinit self ...)
  self)
(fn RemoteHighScoresProcessor.process [self remoteHighScores abeClientInformation gameInfo]
  (self.logUtil:putF "Begin Remote HighScores Retrieval" self self.commonStrings.PROCESS)
  (var gameInfoData (GameInfoData.getInstance))
  (var hashtable (abeClientInformation:toHashtable))
  (: (HashtableUtil.getInstance) "putAll" (gameInfo:toHashtable) hashtable)
  (hashtable:put gameInfoData.SOFTWARE_INFORMATION (tostring (remoteHighScores:getSoftwareInformation)))
  (hashtable:put remoteHighScores.ASCENDING (tostring (remoteHighScores:getAscending)))
  (var displayInfoSingleton (DisplayInfoSingleton.getInstance))
  (hashtable:put displayInfoSingleton.ORIENTATION (: (BooleanFactory.getInstance) "toStringb" (displayInfoSingleton:isPortrait)))
  (hashtable:put (. (RemoteHighScoresData.getInstance) "GAME_CONFIGURATION") (tostring (GameConfigurationCentral.getInstance)))
  (if XmlRpcAbeClient.isOnline
    (do
      (var resultHashtable (: (XmlRpcRemoteHighScoresClient.new abeClientInformation "highscoresservicessl.php" "HighScoresService.process") "get" hashtable self.noCrypt))
      (remoteHighScores:update resultHashtable))))
RemoteHighScoresProcessor

