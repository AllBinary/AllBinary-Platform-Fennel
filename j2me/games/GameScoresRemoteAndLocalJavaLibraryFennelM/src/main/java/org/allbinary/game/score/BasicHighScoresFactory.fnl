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
;; package org.allbinary.game.score
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var BasicHighScoresFactory {})
(tset package.loaded "org.allbinary.game.score.BasicHighScoresFactory" BasicHighScoresFactory)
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
(var ARunnable (java_lazy "org.allbinary.thread.ARunnable"))
(var BasicHighScoresGameInfoFactory (java_lazy "org.allbinary.game.BasicHighScoresGameInfoFactory"))
(var GameInfo (java_lazy "org.allbinary.game.GameInfo"))
(var GameType (java_lazy "org.allbinary.game.GameType"))
(var GameTypeFactory (java_lazy "org.allbinary.game.GameTypeFactory"))
(var RemoteHighScores (java_lazy "org.allbinary.game.score.remote.RemoteHighScores"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var SoftwareInformation (java_lazy "org.allbinary.logic.system.SoftwareInformation"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var SecondaryThreadPool (java_lazy "org.allbinary.thread.SecondaryThreadPool"))
(var HighScoresBase (require "org.allbinary.game.score.HighScoresBase"))
(var HighScores (java_lazy "org.allbinary.game.score.HighScores"))
(var HighScoresHelper2 (java_lazy "org.allbinary.game.score.HighScoresHelper2"))
(var HighScoresHelperBaseInterface (java_lazy "org.allbinary.game.score.HighScoresHelperBaseInterface"))
(var HighScoresResultsListener (java_lazy "org.allbinary.game.score.HighScoresResultsListener"))
(var LastFetchHighScoresFactory (java_lazy "org.allbinary.game.score.LastFetchHighScoresFactory"))
(var RecordStoreHighScores (java_lazy "org.allbinary.game.score.RecordStoreHighScores"))
(var ScoreComparator (java_lazy "org.allbinary.game.score.ScoreComparator"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(set BasicHighScoresFactory.__index BasicHighScoresFactory)
(set BasicHighScoresFactory.className "BasicHighScoresFactory")
(set BasicHighScoresFactory.javaClassName "org.allbinary.game.score.BasicHighScoresFactory")
(setmetatable BasicHighScoresFactory {"__index" HighScoresBase})
(fn BasicHighScoresFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.abeClientInformation nil)
    (do
      (set self.abeClientInformation nil)))
  (if (= self.softwareInformation nil)
    (do
      (set self.softwareInformation nil)))
  (set self.highScoresArray (java_new_array nil 2))
  (set self.TOP "Top")
  (set self.SCORES "Scores")
  (set self.PERSONAL_HIGH_SCORES "Personal Top Scores")
  (set self.WORLD_TOP_SCORES "World Top Scores")
  (set self.FETCH "fetchHighScores"))
(fn BasicHighScoresFactory._jinit [self abeClientInformation softwareInformation]
  (java_super_init HighScoresBase self)
  (BasicHighScoresFactory._init_fields self)
  (set self.abeClientInformation abeClientInformation)
  (set self.softwareInformation softwareInformation)
  self)
(fn BasicHighScoresFactory.new [...]
  (var self (setmetatable {} BasicHighScoresFactory))
  (BasicHighScoresFactory._jinit self ...)
  self)
(fn BasicHighScoresFactory.fetchHighScores [self gameInfo highScoresResultsListener]
  (self.logUtil:putF "Getting Remote/Local HighScores" self self.FETCH)
  (self:fetchHighScoresPreload gameInfo highScoresResultsListener true)
  (values))
(do
  (java_overload BasicHighScoresFactory "fetchHighScores" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "GameInfo"))) (or (= java_a2 nil) (java_is java_a2 "HighScoresResultsListener"))))))
(fn BasicHighScoresFactory.fetchHighScoresPreload [self gameInfo highScoresResultsListener preload]
  (: (SecondaryThreadPool.getInstance) "runTask" ((fn []
      (var java_outer_self self)
      (var o (or (and ARunnable.new (ARunnable.new)) (setmetatable {} {"__index" ARunnable})))
      (fn o.run [self]
        (var logUtil (LogUtil.getInstance))
        (var (try_ok try_error try_value) (pcall (fn []
      (logUtil:putF java_outer_self.commonStrings.START self java_outer_self.FETCH)
      (tset java_outer_self.highScoresArray 1 (RecordStoreHighScores.getInstance java_outer_self.abeClientInformation gameInfo java_outer_self.TOP java_outer_self.PERSONAL_HIGH_SCORES java_outer_self.SCORES (ScoreComparator.new true)))
      (var gameType (gameInfo:getGameType))
      (var gameTypeFactory (GameTypeFactory.getInstance))
      (var gameInfo2 gameInfo)
      (if (or (rawequal gameType gameTypeFactory.SINGLE_PLAYER) (rawequal gameType gameTypeFactory.BOT))
        (do
          (set gameInfo2 (. (BasicHighScoresGameInfoFactory.getInstance) "SINGLE_PLAYER_SERVER"))) (rawequal gameType gameTypeFactory.MULTI_PLAYER)
        (do
          (set gameInfo2 (. (BasicHighScoresGameInfoFactory.getInstance) "MULTI_PLAYER_SERVER"))))
      (tset java_outer_self.highScoresArray 2 (RemoteHighScores.getInstancePreload java_outer_self.abeClientInformation java_outer_self.softwareInformation gameInfo2 java_outer_self.WORLD_TOP_SCORES java_outer_self.SCORES (. (BooleanFactory.getInstance) "FALSE") preload))
      (logUtil:putF java_outer_self.commonStrings.END self java_outer_self.FETCH)
      (tset (LastFetchHighScoresFactory.getInstance) "highScoresArray" java_outer_self.highScoresArray)
      (highScoresResultsListener:setHighScoresArray java_outer_self.highScoresArray)
      (values))))
        (if (not try_ok)
          (do
            (var e try_error)
            (if (not= (type e) "table")
              (do
                (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
            (logUtil:put self.commonStrings.EXCEPTION self java_outer_self.FETCH e))))
      (java_overload o "run" 0)
      o)))
  (values))
(do
  (java_overload BasicHighScoresFactory "fetchHighScoresPreload" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "GameInfo"))) (or (= java_a2 nil) (java_is java_a2 "HighScoresResultsListener"))) (= (type java_a3) "boolean")))))
(fn BasicHighScoresFactory.createHighScoresHelper [self]
  (HighScoresHelper2.new))
(java_overload BasicHighScoresFactory "createHighScoresHelper" 0)
(fn BasicHighScoresFactory.loaded [index2]
  (if (>= index2 0)
    (do
      true)
    (do
      false)))
BasicHighScoresFactory

