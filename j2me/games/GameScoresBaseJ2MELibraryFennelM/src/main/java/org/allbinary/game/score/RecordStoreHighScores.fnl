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
(var RecordStoreHighScores {})
(tset package.loaded "org.allbinary.game.score.RecordStoreHighScores" RecordStoreHighScores)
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
(var ByteArrayInputStream (java_lazy "java.io.ByteArrayInputStream"))
(var DataInputStream (java_lazy "java.io.DataInputStream"))
(var EOFException (java_lazy "java.io.EOFException"))
(var IOException (java_lazy "java.io.IOException"))
(var RecordComparator (java_lazy "javax.microedition.rms.RecordComparator"))
(var RecordEnumeration (java_lazy "javax.microedition.rms.RecordEnumeration"))
(var RecordStore (java_lazy "javax.microedition.rms.RecordStore"))
(var RecordStoreException (java_lazy "javax.microedition.rms.RecordStoreException"))
(var RecordStoreNotFoundException (java_lazy "javax.microedition.rms.RecordStoreNotFoundException"))
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var GameInfo (java_lazy "org.allbinary.game.GameInfo"))
(var NullRecordComparator (java_lazy "org.allbinary.game.configuration.persistance.NullRecordComparator"))
(var NullRecordFilter (java_lazy "org.allbinary.game.configuration.persistance.NullRecordFilter"))
(var NullRecordStore (java_lazy "org.allbinary.game.configuration.persistance.NullRecordStore"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var PlatformRecordIdUtil (java_lazy "org.allbinary.persistance.PlatformRecordIdUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var HighScores (require "org.allbinary.game.score.HighScores"))
(var HighScore (java_lazy "org.allbinary.game.score.HighScore"))
(var ScoreComparator (java_lazy "org.allbinary.game.score.ScoreComparator"))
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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_20 false)
      (while (and (not jf_brk_20) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_20 true)))
        (when (not jf_brk_20)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(set RecordStoreHighScores.__index RecordStoreHighScores)
(set RecordStoreHighScores.className "RecordStoreHighScores")
(set RecordStoreHighScores.javaClassName "org.allbinary.game.score.RecordStoreHighScores")
(setmetatable RecordStoreHighScores {"__index" HighScores})
(fn RecordStoreHighScores._init_fields [self]
  (set self.lockObject_pRecordStoreHighScores (SynchObject.new))
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pRecordStoreHighScores (CommonStrings.getInstance))
  (set self.platformRecordIdUtil_pRecordStoreHighScores (PlatformRecordIdUtil.getInstance))
  (set self.tsUtil_pRecordStoreHighScores (TsUtil.getInstance))
  (set self.RECORD_ID_pRecordStoreHighScores "_HS")
  (set self.MAXHIGHSCORES_pRecordStoreHighScores 100)
  (if (= self.gameInfo_pRecordStoreHighScores nil)
    (do
      (set self.gameInfo_pRecordStoreHighScores nil)))
  (if (= self.abeClientInformation_pRecordStoreHighScores nil)
    (do
      (set self.abeClientInformation_pRecordStoreHighScores nil)))
  (if (= self.recordComparatorInterface_pRecordStoreHighScores nil)
    (do
      (set self.recordComparatorInterface_pRecordStoreHighScores nil))))
(fn RecordStoreHighScores._jinit [self abeClientInformation gameInfo name heading columnTwoHeading recordComparatorInterface]
  (java_super_init HighScores self name heading columnTwoHeading)
  (RecordStoreHighScores._init_fields self)
  (set self.abeClientInformation_pRecordStoreHighScores abeClientInformation)
  (set self.gameInfo_pRecordStoreHighScores gameInfo)
  (set self.recordComparatorInterface_pRecordStoreHighScores recordComparatorInterface)
  (self:load)
  self)
(fn RecordStoreHighScores.new [...]
  (var self (setmetatable {} RecordStoreHighScores))
  (RecordStoreHighScores._jinit self ...)
  self)
(fn RecordStoreHighScores.getInstance [abeClientInformation gameInfo highScoreName heading columnTwoHeading recordComparatorInterface]
  (do
    (if (= RecordStoreHighScores.CLASS_LOCK_OBJECT nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var highScoresCanBeNull (RecordStoreHighScores.hashTable:get highScoreName))
    (if (rawequal highScoresCanBeNull nil)
      (do
        (var highScores (RecordStoreHighScores.new abeClientInformation gameInfo highScoreName heading columnTwoHeading recordComparatorInterface))
        (RecordStoreHighScores.hashTable:put (highScores:getName) highScores)
        highScores)
      (do
        highScoresCanBeNull))))
(fn RecordStoreHighScores.getRecordId [self abeClientInformation]
  (self.platformRecordIdUtil_pRecordStoreHighScores:getRecordId abeClientInformation ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" (. (CommonSeps.getInstance) "UNDERSCORE")) "append" (self:getName)) "append" self.RECORD_ID_pRecordStoreHighScores))))
(do
  (java_overload RecordStoreHighScores "getRecordId" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AbeClientInformationInterface")))) "ClassOrInterfaceType:AbeClientInformationInterface"))
(fn RecordStoreHighScores.addHighScore [self newHighScore]
  (do
    (if (= self.lockObject_pRecordStoreHighScores nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var recordStore NullRecordStore.NULL_RECORD_STORE)
    (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Adding HighScore: ") "appendlong" (newHighScore:getScore))) self self.commonStrings_pRecordStoreHighScores.ADD)
      (if (self:isTooManyHighScores)
        (do
          (self.logUtil:putF "Removing Lowest Score" self self.commonStrings_pRecordStoreHighScores.ADD)
          (self:removeLowestHighScore)))
      (set recordStore (RecordStore.openRecordStore (self:getRecordId self.abeClientInformation_pRecordStoreHighScores) true))
      (var highScoreBytes (newHighScore:getAsBytes))
      (var recordId (recordStore:addRecord highScoreBytes 0 (or highScoreBytes.n (length highScoreBytes))))
      (self:load)
      (values))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "RecordStoreException")
          (do
            (let [(jf_a39_0 jf_a39_1 jf_a39_2) (values (pcall (fn [e]
      (self.logUtil:put self.commonStrings_pRecordStoreHighScores.EXCEPTION self self.commonStrings_pRecordStoreHighScores.ADD e)
      (values)) try_error))] (set try_ok jf_a39_0) (set try_error jf_a39_1) (set try_value jf_a39_2))) ((. (require "allbinary_java") "catches") try_error "IOException")
          (do
            (let [(jf_a41_0 jf_a41_1 jf_a41_2) (values (pcall (fn [e]
      (self.logUtil:put self.commonStrings_pRecordStoreHighScores.EXCEPTION self self.commonStrings_pRecordStoreHighScores.ADD e)
      (values)) try_error))] (set try_ok jf_a41_0) (set try_error jf_a41_1) (set try_value jf_a41_2))) ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (let [(jf_a43_0 jf_a43_1 jf_a43_2) (values (pcall (fn [e]
      (self.logUtil:put self.commonStrings_pRecordStoreHighScores.EXCEPTION self self.commonStrings_pRecordStoreHighScores.ADD e)
      (values)) try_error))] (set try_ok jf_a43_0) (set try_error jf_a43_1) (set try_value jf_a43_2))))))
    (do
      (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal recordStore nil))
        (do
          (PreLogUtil.put "Closing RecordStore" self self.commonStrings_pRecordStoreHighScores.ADD)
          (recordStore:closeRecordStore))))))
      (if (not try_ok)
        (do
          (set try_error ((. (require "allbinary_java") "throwable") try_error))
          (if ((. (require "allbinary_java") "catches") try_error "RecordStoreException")
            (do
              (set try_ok true)
              (var e try_error)
              (self.logUtil:put self.commonStrings_pRecordStoreHighScores.EXCEPTION self self.commonStrings_pRecordStoreHighScores.ADD e)))))
      (if (not try_ok)
        (do
          (error try_error 0))))
    (if (not try_ok)
      (do
        (error try_error 0)))))
(do
  (java_overload RecordStoreHighScores "addHighScore" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HighScore")))) "ClassOrInterfaceType:HighScore"))
(fn RecordStoreHighScores.removeLowestHighScore [self]
  (var recordStore NullRecordStore.NULL_RECORD_STORE)
  (var (try_ok try_error try_value) (pcall (fn []
      (set recordStore (RecordStore.openRecordStore (self:getRecordId self.abeClientInformation_pRecordStoreHighScores) true))
      (var recordEnum (recordStore:enumerateRecords NullRecordFilter.NULL_RECORD_FILTER NullRecordComparator.NULL_RECORD_COMPARATOR true))
      (var scoreComparator self.recordComparatorInterface_pRecordStoreHighScores)
      (var bestHighScore (HighScore.new (- 1) "none" GameInfo.NONE (scoreComparator:getBestScore)))
      (var recordAsBytes nil)
      (var byteArrayInputStream nil)
      (var inputStream nil)
      (while (recordEnum:hasNextElement)
        (var id (recordEnum:nextRecordId))
        (set recordAsBytes (self.tsUtil_pRecordStoreHighScores:getRecord recordStore id))
        (if (not (rawequal recordAsBytes nil))
          (do
            (set byteArrayInputStream (ByteArrayInputStream.new recordAsBytes))
            (set inputStream (DataInputStream.new byteArrayInputStream))
            (var name (inputStream:readUTF))
            (var nextScore (inputStream:readLong))
            (var nextCurrentHighScore (HighScore.new id name GameInfo.NONE nextScore))
            (if (rawequal (self.recordComparatorInterface_pRecordStoreHighScores:compare (nextCurrentHighScore:getAsBytes) (bestHighScore:getAsBytes)) RecordComparator.FOLLOWS)
              (do
                (set bestHighScore nextCurrentHighScore))))))
      (if (not (rawequal (bestHighScore:getId) (- 1)))
        (do
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Removing Lowest HighScore: ") "appendlong" (bestHighScore:getScore))) self self.commonStrings_pRecordStoreHighScores.LOAD)
          (recordStore:deleteRecord (bestHighScore:getId)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "RecordStoreException")
        (do
          (let [(jf_a51_0 jf_a51_1 jf_a51_2) (values (pcall (fn [e]
      (self.logUtil:put self.commonStrings_pRecordStoreHighScores.EXCEPTION self "removeLowestHighScore" e)
      (values)) try_error))] (set try_ok jf_a51_0) (set try_error jf_a51_1) (set try_value jf_a51_2))) ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (let [(jf_a53_0 jf_a53_1 jf_a53_2) (values (pcall (fn [e]
      (self.logUtil:put self.commonStrings_pRecordStoreHighScores.EXCEPTION self "removeLowestHighScore" e)
      (values)) try_error))] (set try_ok jf_a53_0) (set try_error jf_a53_1) (set try_value jf_a53_2))))))
  (do
    (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal recordStore nil))
        (do
          (PreLogUtil.put "Closing RecordStore" self "removeLowestHighScore")
          (recordStore:closeRecordStore))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "RecordStoreException")
          (do
            (set try_ok true)
            (var e try_error)
            (self.logUtil:put self.commonStrings_pRecordStoreHighScores.EXCEPTION self "removeLowestHighScore" e)))))
    (if (not try_ok)
      (do
        (error try_error 0))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload RecordStoreHighScores "removeLowestHighScore" 0 nil "")
(fn RecordStoreHighScores.load [self]
  (var recordStore NullRecordStore.NULL_RECORD_STORE)
  (var (try_ok try_error try_value) (pcall (fn []
      (set recordStore (RecordStore.openRecordStore (self:getRecordId self.abeClientInformation_pRecordStoreHighScores) true))
      (self:setList (BasicArrayListD.new))
      (var recordEnum (recordStore:enumerateRecords NullRecordFilter.NULL_RECORD_FILTER NullRecordComparator.NULL_RECORD_COMPARATOR true))
      (var recordAsBytes nil)
      (var byteArrayInputStream nil)
      (var inputStream nil)
      (while (recordEnum:hasNextElement)
        (var id (recordEnum:nextRecordId))
        (set recordAsBytes (self.tsUtil_pRecordStoreHighScores:getRecord recordStore id))
        (if (not (rawequal recordAsBytes nil))
          (do
            (set byteArrayInputStream (ByteArrayInputStream.new recordAsBytes))
            (set inputStream (DataInputStream.new byteArrayInputStream))
            (var (try_ok try_error try_value) (pcall (fn []
      (var name (inputStream:readUTF))
      (var score (inputStream:readLong))
      (var newHighScore (HighScore.new id name GameInfo.NONE score))
      (var list_jf (self:getList))
      (var size (list_jf:size))
      (var lastIndex size)
      (var jf_brk_60 false)
      (for [index 0 (- size 1) &until jf_brk_60]
        (var highScore (. list_jf.objectArray (+ index 1)))
        (if (rawequal (self.recordComparatorInterface_pRecordStoreHighScores:compare (newHighScore:getAsBytes) (highScore:getAsBytes)) RecordComparator.PRECEDES)
          (do
            (set lastIndex index)
            (set jf_brk_60 true))))
      (list_jf:addAt lastIndex newHighScore)
      (values))))
            (if (not try_ok)
              (do
                (set try_error ((. (require "allbinary_java") "throwable") try_error))
                (if ((. (require "allbinary_java") "catches") try_error "EOFException")
                  (do
                    (set try_ok true)
                    (var e try_error)
                    (self.logUtil:put "EOF" self self.commonStrings_pRecordStoreHighScores.LOAD e)
                    (error e 0)))))
            (if (not try_ok)
              (do
                (error try_error 0)))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "RecordStoreNotFoundException")
        (do
          (let [(jf_a61_0 jf_a61_1 jf_a61_2) (values (pcall (fn [e]
      (self.logUtil:put "No High Scores" self self.commonStrings_pRecordStoreHighScores.LOAD e)
      (values)) try_error))] (set try_ok jf_a61_0) (set try_error jf_a61_1) (set try_value jf_a61_2))) ((. (require "allbinary_java") "catches") try_error "RecordStoreException")
        (do
          (let [(jf_a63_0 jf_a63_1 jf_a63_2) (values (pcall (fn [e]
      (self.logUtil:put self.commonStrings_pRecordStoreHighScores.UNKNOWN self self.commonStrings_pRecordStoreHighScores.LOAD e)
      (values)) try_error))] (set try_ok jf_a63_0) (set try_error jf_a63_1) (set try_value jf_a63_2))) ((. (require "allbinary_java") "catches") try_error "IOException")
        (do
          (let [(jf_a65_0 jf_a65_1 jf_a65_2) (values (pcall (fn [e]
      (self.logUtil:put self.commonStrings_pRecordStoreHighScores.UNKNOWN self self.commonStrings_pRecordStoreHighScores.LOAD e)
      (values)) try_error))] (set try_ok jf_a65_0) (set try_error jf_a65_1) (set try_value jf_a65_2))) ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (let [(jf_a67_0 jf_a67_1 jf_a67_2) (values (pcall (fn [e]
      (self.logUtil:put self.commonStrings_pRecordStoreHighScores.UNKNOWN self self.commonStrings_pRecordStoreHighScores.LOAD e)
      (values)) try_error))] (set try_ok jf_a67_0) (set try_error jf_a67_1) (set try_value jf_a67_2))))))
  (do
    (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal recordStore nil))
        (do
          (PreLogUtil.put "Closing RecordStore" self self.commonStrings_pRecordStoreHighScores.LOAD)
          (recordStore:closeRecordStore))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "RecordStoreException")
          (do
            (set try_ok true)
            (var e try_error)
            (self.logUtil:put self.commonStrings_pRecordStoreHighScores.EXCEPTION self self.commonStrings_pRecordStoreHighScores.LOAD e)))))
    (if (not try_ok)
      (do
        (error try_error 0))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload RecordStoreHighScores "load" 0 nil "")
(fn RecordStoreHighScores.isTooManyHighScores [self]
  (if (and (not (rawequal (self:getList) nil)) (< (: (self:getList) "size") self.MAXHIGHSCORES_pRecordStoreHighScores))
    (do
      false)
    (do
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "HighScores RecordStore Max Reached: ") "appendint" self.MAXHIGHSCORES_pRecordStoreHighScores)) self "isTooManyHighScores")
      true)))
(java_overload RecordStoreHighScores "isTooManyHighScores" 0 nil "")
(fn RecordStoreHighScores.isBestScore [self newHighScore]
  (do
    (if (= self.lockObject_pRecordStoreHighScores nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_72 false)
      (var jf_pack_72 nil)
      (if (not (pick-values 1 (self:isTooManyHighScores)))
        (do
          (self.logUtil:putF "Slot Available for a High Score" self "isBestScore")
          (do
            (set jf_ret_72 true) (set jf_pack_72 (table.pack "__jreturn" true))))
        (do
          (var list_jf (self:getList))
          (var size (list_jf:size))
          (for [index 0 (- size 1) &until jf_ret_72]
            (var highScore (. list_jf.objectArray (+ index 1)))
            (if (rawequal (self.recordComparatorInterface_pRecordStoreHighScores:compare (newHighScore:getAsBytes) (highScore:getAsBytes)) RecordComparator.FOLLOWS)
              (do
                (self.logUtil:putF "Obtained a High Score" self "isBestScore")
                (do
                  (set jf_ret_72 true) (set jf_pack_72 (table.pack "__jreturn" true))))))))
      (if jf_ret_72 (if jf_pack_72 (table.unpack jf_pack_72 1 jf_pack_72.n))
        (do
        (self.logUtil:putF "Not a High Score" self "isBestScore")
        (do
          (values "__jreturn" false)))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (self.logUtil:put self.commonStrings_pRecordStoreHighScores.EXCEPTION self self.commonStrings_pRecordStoreHighScores.ADD e)
            (error e 0)))))
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values))))
(do
  (java_overload RecordStoreHighScores "isBestScore" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HighScore")))) "ClassOrInterfaceType:HighScore"))
(fn RecordStoreHighScores.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (tostring HighScores))
  (var list_jf (self:getList))
  (var size (list_jf:size))
  (for [index 0 (- size 1)]
    (var highScore (. list_jf.objectArray (+ index 1)))
    (stringBuffer:append (highScore:getScoreString))
    (stringBuffer:append (. (CommonSeps.getInstance) "COMMA_SEP")))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(java_overload RecordStoreHighScores "toString" 0 nil "")
(do
  (set RecordStoreHighScores.__tostring (fn [self]
      (self:toString))))
(set RecordStoreHighScores.CLASS_LOCK_OBJECT (SynchObject.new))
(set RecordStoreHighScores.hashTable (: (StdUtil.getInstance) "createHashtable"))
RecordStoreHighScores

