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
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set RecordStoreHighScores.__index RecordStoreHighScores)
(set RecordStoreHighScores.className "RecordStoreHighScores")
(set RecordStoreHighScores.javaClassName "org.allbinary.game.score.RecordStoreHighScores")
(setmetatable RecordStoreHighScores {"__index" HighScores})
(fn RecordStoreHighScores._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.platformRecordIdUtil (PlatformRecordIdUtil.getInstance))
  (set self.tsUtil (TsUtil.getInstance))
  (set self.RECORD_ID "_HS")
  (set self.MAXHIGHSCORES 100)
  (if (= self.gameInfo nil)
    (do
      (set self.gameInfo nil)))
  (if (= self.abeClientInformation nil)
    (do
      (set self.abeClientInformation nil)))
  (if (= self.recordComparatorInterface nil)
    (do
      (set self.recordComparatorInterface nil))))
(fn RecordStoreHighScores._jinit [self abeClientInformation gameInfo name heading columnTwoHeading recordComparatorInterface]
  (java_super_init HighScores self name heading columnTwoHeading)
  (RecordStoreHighScores._init_fields self)
  (set self.abeClientInformation abeClientInformation)
  (set self.gameInfo gameInfo)
  (set self.recordComparatorInterface recordComparatorInterface)
  (self:load)
  self)
(fn RecordStoreHighScores.new [...]
  (var self (setmetatable {} RecordStoreHighScores))
  (RecordStoreHighScores._jinit self ...)
  self)
(fn RecordStoreHighScores.getInstance [abeClientInformation gameInfo highScoreName heading columnTwoHeading recordComparatorInterface]
  (var highScoresCanBeNull (RecordStoreHighScores.hashTable:get highScoreName))
  (if (rawequal highScoresCanBeNull nil)
    (do
      (var highScores (RecordStoreHighScores.new abeClientInformation gameInfo highScoreName heading columnTwoHeading recordComparatorInterface))
      (RecordStoreHighScores.hashTable:put (highScores:getName) highScores)
      highScores)
    (do
      highScoresCanBeNull)))
(fn RecordStoreHighScores.getRecordId [self abeClientInformation]
  (self.platformRecordIdUtil:getRecordId abeClientInformation (tostring (: (: (: (StringMaker.new) "append" (. (CommonSeps.getInstance) "UNDERSCORE")) "append" (self:getName)) "append" self.RECORD_ID))))
(do
  (java_overload RecordStoreHighScores "getRecordId" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AbeClientInformationInterface"))))))
(fn RecordStoreHighScores.addHighScore [self newHighScore]
  (var recordStore NullRecordStore.NULL_RECORD_STORE)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Adding HighScore: ") "appendlong" (java_int (newHighScore:getScore)))) self self.commonStrings.ADD)
      (if (self:isTooManyHighScores)
        (do
          (self.logUtil:putF "Removing Lowest Score" self self.commonStrings.ADD)
          (self:removeLowestHighScore)))
      (set recordStore (RecordStore.openRecordStore (self:getRecordId self.abeClientInformation) true))
      (var highScoreBytes (newHighScore:getAsBytes))
      (var recordId (recordStore:addRecord highScoreBytes 0 (or highScoreBytes.n (length highScoreBytes))))
      (self:load)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.ADD e)))
  (do
    (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal recordStore nil))
        (do
          (PreLogUtil.put "Closing RecordStore" self self.commonStrings.ADD)
          (recordStore:closeRecordStore))))))
    (if (not try_ok)
      (do
        (var e try_error)
        (if (not= (type e) "table")
          (do
            (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
        (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.ADD e)))))
(do
  (java_overload RecordStoreHighScores "addHighScore" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HighScore"))))))
(fn RecordStoreHighScores.removeLowestHighScore [self]
  (var recordStore NullRecordStore.NULL_RECORD_STORE)
  (var (try_ok try_error try_value) (pcall (fn []
      (set recordStore (RecordStore.openRecordStore (self:getRecordId self.abeClientInformation) true))
      (var recordEnum (recordStore:enumerateRecords NullRecordFilter.NULL_RECORD_FILTER NullRecordComparator.NULL_RECORD_COMPARATOR true))
      (var scoreComparator self.recordComparatorInterface)
      (var bestHighScore (HighScore.new (- 1) "none" GameInfo.NONE (scoreComparator:getBestScore)))
      (var recordAsBytes nil)
      (var byteArrayInputStream nil)
      (var inputStream nil)
      (while (recordEnum:hasNextElement)
        (var id (recordEnum:nextRecordId))
        (set recordAsBytes (self.tsUtil:getRecord recordStore id))
        (if (not (rawequal recordAsBytes nil))
          (do
            (set byteArrayInputStream (ByteArrayInputStream.new recordAsBytes))
            (set inputStream (DataInputStream.new byteArrayInputStream))
            (var name (inputStream:readUTF))
            (var nextScore (inputStream:readLong))
            (var nextCurrentHighScore (HighScore.new id name GameInfo.NONE nextScore))
            (if (rawequal (self.recordComparatorInterface:compare (nextCurrentHighScore:getAsBytes) (bestHighScore:getAsBytes)) RecordComparator.FOLLOWS)
              (do
                (set bestHighScore nextCurrentHighScore))))))
      (if (not (rawequal (bestHighScore:getId) (- 1)))
        (do
          (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Removing Lowest HighScore: ") "appendlong" (java_int (bestHighScore:getScore)))) self self.commonStrings.LOAD)
          (recordStore:deleteRecord (bestHighScore:getId)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "removeLowestHighScore" e)))
  (do
    (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal recordStore nil))
        (do
          (PreLogUtil.put "Closing RecordStore" self "removeLowestHighScore")
          (recordStore:closeRecordStore))))))
    (if (not try_ok)
      (do
        (var e try_error)
        (if (not= (type e) "table")
          (do
            (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
        (self.logUtil:put self.commonStrings.EXCEPTION self "removeLowestHighScore" e)))))
(java_overload RecordStoreHighScores "removeLowestHighScore" 0)
(fn RecordStoreHighScores.load [self]
  (var recordStore NullRecordStore.NULL_RECORD_STORE)
  (var (try_ok try_error try_value) (pcall (fn []
      (set recordStore (RecordStore.openRecordStore (self:getRecordId self.abeClientInformation) true))
      (self:setList (BasicArrayListD.new))
      (var recordEnum (recordStore:enumerateRecords NullRecordFilter.NULL_RECORD_FILTER NullRecordComparator.NULL_RECORD_COMPARATOR true))
      (var recordAsBytes nil)
      (var byteArrayInputStream nil)
      (var inputStream nil)
      (while (recordEnum:hasNextElement)
        (var id (recordEnum:nextRecordId))
        (set recordAsBytes (self.tsUtil:getRecord recordStore id))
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
      (var jf_brk_41 false)
      (for [index 0 (- size 1) &until jf_brk_41]
        (var highScore (. list_jf.objectArray (+ index 1)))
        (if (rawequal (self.recordComparatorInterface:compare (newHighScore:getAsBytes) (highScore:getAsBytes)) RecordComparator.PRECEDES)
          (do
            (set lastIndex index)
            (set jf_brk_41 true))))
      (list_jf:addAt lastIndex newHighScore)
      (values))))
            (if (not try_ok)
              (do
                (var e try_error)
                (if (not= (type e) "table")
                  (do
                    (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
                (self.logUtil:put "EOF" self self.commonStrings.LOAD e)
                (error e 0)))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put "No High Scores" self self.commonStrings.LOAD e)))
  (do
    (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal recordStore nil))
        (do
          (PreLogUtil.put "Closing RecordStore" self self.commonStrings.LOAD)
          (recordStore:closeRecordStore))))))
    (if (not try_ok)
      (do
        (var e try_error)
        (if (not= (type e) "table")
          (do
            (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
        (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.LOAD e)))))
(java_overload RecordStoreHighScores "load" 0)
(fn RecordStoreHighScores.isTooManyHighScores [self]
  (if (and (not (rawequal (self:getList) nil)) (< (: (self:getList) "size") self.MAXHIGHSCORES))
    (do
      false)
    (do
      (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "HighScores RecordStore Max Reached: ") "appendint" self.MAXHIGHSCORES)) self "isTooManyHighScores")
      true)))
(java_overload RecordStoreHighScores "isTooManyHighScores" 0)
(fn RecordStoreHighScores.isBestScore [self newHighScore]
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_45 false)
      (var jf_pack_45 nil)
      (if (not (pick-values 1 (self:isTooManyHighScores)))
        (do
          (self.logUtil:putF "Slot Available for a High Score" self "isBestScore")
          (do
            (set jf_ret_45 true) (set jf_pack_45 (table.pack "__jreturn" true))))
        (do
          (var list_jf (self:getList))
          (var size (list_jf:size))
          (for [index 0 (- size 1) &until jf_ret_45]
            (var highScore (. list_jf.objectArray (+ index 1)))
            (if (rawequal (self.recordComparatorInterface:compare (newHighScore:getAsBytes) (highScore:getAsBytes)) RecordComparator.FOLLOWS)
              (do
                (self.logUtil:putF "Obtained a High Score" self "isBestScore")
                (do
                  (set jf_ret_45 true) (set jf_pack_45 (table.pack "__jreturn" true))))))))
      (if jf_ret_45 (if jf_pack_45 (table.unpack jf_pack_45 1 jf_pack_45.n))
        (do
        (self.logUtil:putF "Not a High Score" self "isBestScore")
        (do
          (values "__jreturn" false)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.ADD e)
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(do
  (java_overload RecordStoreHighScores "isBestScore" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HighScore"))))))
(fn RecordStoreHighScores.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (tostring HighScores))
  (var list_jf (self:getList))
  (var size (list_jf:size))
  (for [index 0 (- size 1)]
    (var highScore (. list_jf.objectArray (+ index 1)))
    (stringBuffer:append (highScore:getScoreString))
    (stringBuffer:append (. (CommonSeps.getInstance) "COMMA_SEP")))
  (tostring stringBuffer))
(java_overload RecordStoreHighScores "toString" 0)
(do
  (set RecordStoreHighScores.__tostring (fn [self]
      (self:toString))))
(set RecordStoreHighScores.hashTable (: (StdUtil.getInstance) "createHashtable"))
RecordStoreHighScores

