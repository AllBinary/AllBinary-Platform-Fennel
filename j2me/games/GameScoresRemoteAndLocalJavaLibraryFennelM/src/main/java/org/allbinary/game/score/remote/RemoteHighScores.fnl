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
(var RemoteHighScores {})
(tset package.loaded "org.allbinary.game.score.remote.RemoteHighScores" RemoteHighScores)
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
(var Enumeration (java_lazy "java.util.Enumeration"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var GameInfo (java_lazy "org.allbinary.game.GameInfo"))
(var HighScore (java_lazy "org.allbinary.game.score.HighScore"))
(var HighScores (require "org.allbinary.game.score.HighScores"))
(var RemoteErrorHighScoresSingletonFactory (java_lazy "org.allbinary.game.score.RemoteErrorHighScoresSingletonFactory"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var SoftwareInformation (java_lazy "org.allbinary.logic.system.SoftwareInformation"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var EnumerationUtil (java_lazy "org.allbinary.util.EnumerationUtil"))
(var RemoteHighScoresData (java_lazy "org.allbinary.game.score.remote.RemoteHighScoresData"))
(var RemoteHighScoresProcessorFactory (java_lazy "org.allbinary.game.score.remote.RemoteHighScoresProcessorFactory"))
(var RemoteHighScoresSubmissionProcessorFactory (java_lazy "org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessorFactory"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(set RemoteHighScores.__index RemoteHighScores)
(set RemoteHighScores.className "RemoteHighScores")
(set RemoteHighScores.javaClassName "org.allbinary.game.score.remote.RemoteHighScores")
(setmetatable RemoteHighScores {"__index" HighScores})
(fn RemoteHighScores._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.enumerationUtil (EnumerationUtil.getInstance))
  (if (= self.abeClientInformation nil)
    (do
      (set self.abeClientInformation nil)))
  (if (= self.softwareInformation nil)
    (do
      (set self.softwareInformation nil)))
  (if (= self.ascending nil)
    (do
      (set self.ascending nil)))
  (set self.ASCENDING "ASCENDING"))
(fn RemoteHighScores._jinit [self abeClientInformation softwareInformation gameInfo heading columnTwoHeading ascending preload]
  (java_super_init HighScores self (tostring gameInfo) heading columnTwoHeading)
  (RemoteHighScores._init_fields self)
  (set self.abeClientInformation abeClientInformation)
  (set self.softwareInformation softwareInformation)
  (self:setAscending ascending)
  (if preload
    (do
      (: (RemoteHighScoresProcessorFactory.getInstance) "process" self self.abeClientInformation gameInfo)))
  self)
(fn RemoteHighScores.new [...]
  (var self (setmetatable {} RemoteHighScores))
  (RemoteHighScores._jinit self ...)
  self)
(fn RemoteHighScores.getInstance [abeClientInformation softwareInformation gameInfo heading columnTwoHeading isAscending]
  (RemoteHighScores.getInstancePreload abeClientInformation softwareInformation gameInfo heading columnTwoHeading isAscending true))
(fn RemoteHighScores.getInstancePreload [abeClientInformation softwareInformation gameInfo heading columnTwoHeading isAscending preload]
  (var logUtil (LogUtil.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (var highScores (RemoteHighScores.hashTable:get gameInfo))
      (if (rawequal highScores nil)
        (do
          (set highScores (RemoteHighScores.new abeClientInformation softwareInformation gameInfo heading columnTwoHeading isAscending preload))
          (RemoteHighScores.hashTable:put gameInfo highScores)))
      (do
        (values "__jreturn" highScores)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (logUtil:put commonStrings.EXCEPTION (RemoteErrorHighScoresSingletonFactory.getInstance) commonStrings.GET_INSTANCE e)
      (RemoteErrorHighScoresSingletonFactory.getInstance))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn RemoteHighScores.addHighScore [self newHighScore]
  (: (RemoteHighScoresSubmissionProcessorFactory.getInstance) "process" self self.abeClientInformation newHighScore)
  (values))
(do
  (java_overload RemoteHighScores "addHighScore" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HighScore"))))))
(fn RemoteHighScores.update [self hashtable]
  (: (self:getList) "clear")
  (var vector (hashtable:get (. (RemoteHighScoresData.getInstance) "HIGH_SCORES")))
  (if (not (rawequal vector nil))
    (do
      (var size (vector:size))
      (for [index 0 (- size 1)]
        (var highScoreVector (vector:get index))
        (var displayName (highScoreVector:get 0))
        (var score (highScoreVector:get 1))
        (var longScore (math.tointeger (tonumber score)))
        (var highScore (HighScore.new (- 1) displayName nil longScore))
        (: (self:getList) "add" highScore)))
    (do
      (var NEXT_ELEMENT (tostring (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "NEXT")) "append" "Element: ")))
      (var commonStrings (CommonStrings.getInstance))
      (var enumeration (hashtable:elements))
      (var nextElement nil)
      (while (self.enumerationUtil:hasMoreElements enumeration)
        (set nextElement (self.enumerationUtil:nextElement enumeration))
        (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") NEXT_ELEMENT) ((. (require "allbinary_java") "to_string") nextElement)) self commonStrings.PROCESS)))))
(do
  (java_overload RemoteHighScores "update" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ABHashtable"))))))
(fn RemoteHighScores.setAscending [self ascending]
  (set self.ascending ascending))
(do
  (java_overload RemoteHighScores "setAscending" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "boolean"))))))
(fn RemoteHighScores.getAscending [self]
  self.ascending)
(java_overload RemoteHighScores "getAscending" 0)
(fn RemoteHighScores.getSoftwareInformation [self]
  self.softwareInformation)
(java_overload RemoteHighScores "getSoftwareInformation" 0)
(set RemoteHighScores.hashTable (: (StdUtil.getInstance) "createHashtable"))
RemoteHighScores

