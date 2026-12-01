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
(var HighScoreNamePersistanceSingleton {})
(tset package.loaded "org.allbinary.game.score.HighScoreNamePersistanceSingleton" HighScoreNamePersistanceSingleton)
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
(var ByteArrayOutputStream (java_lazy "java.io.ByteArrayOutputStream"))
(var DataInputStream (java_lazy "java.io.DataInputStream"))
(var DataOutputStream (java_lazy "java.io.DataOutputStream"))
(var RecordEnumeration (java_lazy "javax.microedition.rms.RecordEnumeration"))
(var RecordStore (java_lazy "javax.microedition.rms.RecordStore"))
(var RecordStoreException (java_lazy "javax.microedition.rms.RecordStoreException"))
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var GameInfo (java_lazy "org.allbinary.game.GameInfo"))
(var NullRecordComparator (java_lazy "org.allbinary.game.configuration.persistance.NullRecordComparator"))
(var NullRecordFilter (java_lazy "org.allbinary.game.configuration.persistance.NullRecordFilter"))
(var NullRecordStore (java_lazy "org.allbinary.game.configuration.persistance.NullRecordStore"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var ExceptionUtil (java_lazy "org.allbinary.logic.java.exception.ExceptionUtil"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var PlatformRecordIdUtil (java_lazy "org.allbinary.persistance.PlatformRecordIdUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set HighScoreNamePersistanceSingleton.__index HighScoreNamePersistanceSingleton)
(set HighScoreNamePersistanceSingleton.className "HighScoreNamePersistanceSingleton")
(set HighScoreNamePersistanceSingleton.javaClassName "org.allbinary.game.score.HighScoreNamePersistanceSingleton")
(fn HighScoreNamePersistanceSingleton._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.tsUtil (TsUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.platformRecordIdUtil (PlatformRecordIdUtil.getInstance))
  (set self.RECORD_ID "_SN")
  (set self.name_f (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.nameBasicArrayList (BasicArrayListD.new)))
(fn HighScoreNamePersistanceSingleton._jinit [self]
  (HighScoreNamePersistanceSingleton._init_fields self)
  self)
(fn HighScoreNamePersistanceSingleton.new []
  (HighScoreNamePersistanceSingleton._jinit (setmetatable {} HighScoreNamePersistanceSingleton)))
(fn HighScoreNamePersistanceSingleton.getInstance []
  HighScoreNamePersistanceSingleton.SINGLETON)
(fn HighScoreNamePersistanceSingleton.clear [self]
  (set self.name_f (. (StringUtil.getInstance) "EMPTY_STRING")))
(fn HighScoreNamePersistanceSingleton.deleteAll [self abeClientInformation gameInfo]
  (var size (self.nameBasicArrayList:size))
  (for [index 0 (- size 1)]
    (var integer (. self.nameBasicArrayList.objectArray (+ index 1)))
    (self:delete abeClientInformation gameInfo ((. (require "allbinary_java") "number_value") integer "intValue")))
  (self:clear)
  (values))
(fn HighScoreNamePersistanceSingleton.getRecordId [self abeClientInformation]
  (self.platformRecordIdUtil:getRecordId abeClientInformation self.RECORD_ID))
(fn HighScoreNamePersistanceSingleton.delete [self abeClientInformation gameInfo deleteId]
  (var recordStore NullRecordStore.NULL_RECORD_STORE)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Deleting: ") "appendint" deleteId)) self self.commonStrings.delete)
      (set recordStore (RecordStore.openRecordStore (self:getRecordId abeClientInformation) true))
      (recordStore:deleteRecord deleteId)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (do
    (if (not (rawequal recordStore nil))
      (do
        (PreLogUtil.put "Closing RecordStore" self self.commonStrings.delete)
        (recordStore:closeRecordStore)))))
(fn HighScoreNamePersistanceSingleton.getIds [self]
  self.nameBasicArrayList)
(fn HighScoreNamePersistanceSingleton.load [self abeClientInformation gameInfo]
  (var recordStore NullRecordStore.NULL_RECORD_STORE)
  (var (try_ok try_error try_value) (pcall (fn []
      (if (rawequal self.name_f (. (StringUtil.getInstance) "EMPTY_STRING"))
        (do
          (var LOADING_ID "Loading id: ")
          (set recordStore (RecordStore.openRecordStore (self:getRecordId abeClientInformation) true))
          (var recordEnum (recordStore:enumerateRecords NullRecordFilter.NULL_RECORD_FILTER NullRecordComparator.NULL_RECORD_COMPARATOR true))
          (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
          (var recordAsBytes nil)
          (var byteArrayInputStream nil)
          (var inputStream nil)
          (while (recordEnum:hasNextElement)
            (var id (recordEnum:nextRecordId))
            (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" LOADING_ID) "appendint" id)) self self.commonStrings.LOAD)
            (set recordAsBytes (self.tsUtil:getRecord recordStore id))
            (set byteArrayInputStream (ByteArrayInputStream.new recordAsBytes))
            (set inputStream (DataInputStream.new byteArrayInputStream))
            (while (> (inputStream:available) 0)
              (set self.name_f (inputStream:readUTF)))
            (self.nameBasicArrayList:add (smallIntegerSingletonFactory:getAt id))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self:save abeClientInformation gameInfo self.name_f)
      (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" self.commonStrings.EXCEPTION_LABEL) "append" (: (ExceptionUtil.getInstance) "getStackTrace" e))) self self.commonStrings.LOAD)))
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
        (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.LOAD e))))
  self.name_f)
(fn HighScoreNamePersistanceSingleton.save [self abeClientInformation gameInfo name]
  (var recordStore NullRecordStore.NULL_RECORD_STORE)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Saving: ") "append" name)) self self.commonStrings.SAVE)
      (set recordStore (RecordStore.openRecordStore (self:getRecordId abeClientInformation) true))
      (var byteArrayOutputStream ((. (require "java.io.ByteArrayOutputStream") "new")))
      (var outputStream (DataOutputStream.new byteArrayOutputStream))
      (outputStream:writeUTF name)
      (var savedGameBytes (byteArrayOutputStream:toByteArray))
      (recordStore:addRecord savedGameBytes 0 (or savedGameBytes.n (length savedGameBytes)))
      (set self.name_f name))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.SAVE e)))
  (do
    (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal recordStore nil))
        (do
          (PreLogUtil.put "Closing RecordStore" self self.commonStrings.SAVE)
          (recordStore:closeRecordStore))))))
    (if (not try_ok)
      (do
        (var e try_error)
        (if (not= (type e) "table")
          (do
            (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
        (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.SAVE e)))))
(set HighScoreNamePersistanceSingleton.SINGLETON (HighScoreNamePersistanceSingleton.new))
HighScoreNamePersistanceSingleton

