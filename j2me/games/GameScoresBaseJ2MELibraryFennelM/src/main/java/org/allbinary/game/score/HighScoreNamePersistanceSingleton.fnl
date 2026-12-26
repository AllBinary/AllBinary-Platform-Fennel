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
(set HighScoreNamePersistanceSingleton.__index HighScoreNamePersistanceSingleton)
(set HighScoreNamePersistanceSingleton.className "HighScoreNamePersistanceSingleton")
(set HighScoreNamePersistanceSingleton.javaClassName "org.allbinary.game.score.HighScoreNamePersistanceSingleton")
(fn HighScoreNamePersistanceSingleton._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.tsUtil_pHighScoreNamePersistanceSingleton (TsUtil.getInstance))
  (set self.commonStrings_pHighScoreNamePersistanceSingleton (CommonStrings.getInstance))
  (set self.platformRecordIdUtil_pHighScoreNamePersistanceSingleton (PlatformRecordIdUtil.getInstance))
  (set self.RECORD_ID_pHighScoreNamePersistanceSingleton "_SN")
  (set self.name_f_pHighScoreNamePersistanceSingleton (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.nameBasicArrayList_pHighScoreNamePersistanceSingleton (BasicArrayListD.new)))
(fn HighScoreNamePersistanceSingleton._jinit [self]
  (HighScoreNamePersistanceSingleton._init_fields self)
  self)
(fn HighScoreNamePersistanceSingleton.new []
  (HighScoreNamePersistanceSingleton._jinit (setmetatable {} HighScoreNamePersistanceSingleton)))
(fn HighScoreNamePersistanceSingleton.getInstance []
  HighScoreNamePersistanceSingleton.SINGLETON)
(fn HighScoreNamePersistanceSingleton.clear [self]
  (set self.name_f_pHighScoreNamePersistanceSingleton (. (StringUtil.getInstance) "EMPTY_STRING")))
(fn HighScoreNamePersistanceSingleton.deleteAll [self abeClientInformation gameInfo]
  (var size (self.nameBasicArrayList_pHighScoreNamePersistanceSingleton:size))
  (for [index 0 (- size 1)]
    (var integer (. self.nameBasicArrayList_pHighScoreNamePersistanceSingleton.objectArray (+ index 1)))
    (self:delete abeClientInformation gameInfo ((. (require "allbinary_java") "number_value") integer "intValue")))
  (self:clear)
  (values))
(fn HighScoreNamePersistanceSingleton.getRecordId [self abeClientInformation]
  (self.platformRecordIdUtil_pHighScoreNamePersistanceSingleton:getRecordId abeClientInformation self.RECORD_ID_pHighScoreNamePersistanceSingleton))
(fn HighScoreNamePersistanceSingleton.delete [self abeClientInformation gameInfo deleteId]
  (var recordStore NullRecordStore.NULL_RECORD_STORE)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Deleting: ") "appendint" deleteId)) self self.commonStrings_pHighScoreNamePersistanceSingleton.delete)
      (set recordStore (RecordStore.openRecordStore (self:getRecordId abeClientInformation) true))
      (recordStore:deleteRecord deleteId)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (let [(jf_a25_0 jf_a25_1 jf_a25_2) (values (pcall (fn [e]
      (error e 0)
      (values)) try_error))] (set try_ok jf_a25_0) (set try_error jf_a25_1) (set try_value jf_a25_2))))))
  (do
    (if (not (rawequal recordStore nil))
      (do
        (PreLogUtil.put "Closing RecordStore" self self.commonStrings_pHighScoreNamePersistanceSingleton.delete)
        (recordStore:closeRecordStore))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn HighScoreNamePersistanceSingleton.getIds [self]
  self.nameBasicArrayList_pHighScoreNamePersistanceSingleton)
(fn HighScoreNamePersistanceSingleton.load [self abeClientInformation gameInfo]
  (var recordStore NullRecordStore.NULL_RECORD_STORE)
  (var (try_ok try_error try_value) (pcall (fn []
      (if (rawequal self.name_f_pHighScoreNamePersistanceSingleton (. (StringUtil.getInstance) "EMPTY_STRING"))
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
            (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" LOADING_ID) "appendint" id)) self self.commonStrings_pHighScoreNamePersistanceSingleton.LOAD)
            (set recordAsBytes (self.tsUtil_pHighScoreNamePersistanceSingleton:getRecord recordStore id))
            (set byteArrayInputStream (ByteArrayInputStream.new recordAsBytes))
            (set inputStream (DataInputStream.new byteArrayInputStream))
            (while (> (inputStream:available) 0)
              (set self.name_f_pHighScoreNamePersistanceSingleton (inputStream:readUTF)))
            (self.nameBasicArrayList_pHighScoreNamePersistanceSingleton:add (smallIntegerSingletonFactory:getAt id))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (let [(jf_a32_0 jf_a32_1 jf_a32_2) (values (pcall (fn [e]
      (self:save abeClientInformation gameInfo self.name_f_pHighScoreNamePersistanceSingleton)
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.commonStrings_pHighScoreNamePersistanceSingleton.EXCEPTION_LABEL) "append" (: (ExceptionUtil.getInstance) "getStackTrace" e))) self self.commonStrings_pHighScoreNamePersistanceSingleton.LOAD)
      (values)) try_error))] (set try_ok jf_a32_0) (set try_error jf_a32_1) (set try_value jf_a32_2))))))
  (do
    (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal recordStore nil))
        (do
          (PreLogUtil.put "Closing RecordStore" self self.commonStrings_pHighScoreNamePersistanceSingleton.LOAD)
          (recordStore:closeRecordStore))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "RecordStoreException")
          (do
            (set try_ok true)
            (var e try_error)
            (self.logUtil:put self.commonStrings_pHighScoreNamePersistanceSingleton.EXCEPTION self self.commonStrings_pHighScoreNamePersistanceSingleton.LOAD e)))))
    (if (not try_ok)
      (do
        (error try_error 0))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  self.name_f_pHighScoreNamePersistanceSingleton)
(fn HighScoreNamePersistanceSingleton.save [self abeClientInformation gameInfo name]
  (var recordStore NullRecordStore.NULL_RECORD_STORE)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Saving: ") "append" name)) self self.commonStrings_pHighScoreNamePersistanceSingleton.SAVE)
      (set recordStore (RecordStore.openRecordStore (self:getRecordId abeClientInformation) true))
      (var byteArrayOutputStream ((. (require "java.io.ByteArrayOutputStream") "new")))
      (var outputStream (DataOutputStream.new byteArrayOutputStream))
      (outputStream:writeUTF name)
      (var savedGameBytes (byteArrayOutputStream:toByteArray))
      (recordStore:addRecord savedGameBytes 0 (or savedGameBytes.n (length savedGameBytes)))
      (set self.name_f_pHighScoreNamePersistanceSingleton name))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (let [(jf_a37_0 jf_a37_1 jf_a37_2) (values (pcall (fn [e]
      (self.logUtil:put self.commonStrings_pHighScoreNamePersistanceSingleton.EXCEPTION self self.commonStrings_pHighScoreNamePersistanceSingleton.SAVE e)
      (values)) try_error))] (set try_ok jf_a37_0) (set try_error jf_a37_1) (set try_value jf_a37_2))))))
  (do
    (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal recordStore nil))
        (do
          (PreLogUtil.put "Closing RecordStore" self self.commonStrings_pHighScoreNamePersistanceSingleton.SAVE)
          (recordStore:closeRecordStore))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "RecordStoreException")
          (do
            (set try_ok true)
            (var e try_error)
            (self.logUtil:put self.commonStrings_pHighScoreNamePersistanceSingleton.EXCEPTION self self.commonStrings_pHighScoreNamePersistanceSingleton.SAVE e)))))
    (if (not try_ok)
      (do
        (error try_error 0))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(set HighScoreNamePersistanceSingleton.SINGLETON (HighScoreNamePersistanceSingleton.new))
HighScoreNamePersistanceSingleton

