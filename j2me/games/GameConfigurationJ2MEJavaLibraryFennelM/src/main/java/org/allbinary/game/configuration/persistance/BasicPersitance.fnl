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
;; package org.allbinary.game.configuration.persistance
(var BasicPersitance {})
(tset package.loaded "org.allbinary.game.configuration.persistance.BasicPersitance" BasicPersitance)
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
(var RecordStore (java_lazy "javax.microedition.rms.RecordStore"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var PlatformRecordIdUtil (java_lazy "org.allbinary.persistance.PlatformRecordIdUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var NullRecordStore (java_lazy "org.allbinary.game.configuration.persistance.NullRecordStore"))
(var PersistanceStrings (java_lazy "org.allbinary.game.configuration.persistance.PersistanceStrings"))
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
(set BasicPersitance.__index BasicPersitance)
(set BasicPersitance.className "BasicPersitance")
(set BasicPersitance.javaClassName "org.allbinary.game.configuration.persistance.BasicPersitance")
(fn BasicPersitance._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.persistanceStrings (PersistanceStrings.getInstance))
  (set self.platformRecordIdUtil_pBasicPersitance (PlatformRecordIdUtil.getInstance))
  (if (= self.recordId_pBasicPersitance nil)
    (do
      (set self.recordId_pBasicPersitance nil)))
  (set self.valueList (BasicArrayListD.new))
  (set self.idList (BasicArrayListD.new)))
(fn BasicPersitance._jinit [self recordId]
  (BasicPersitance._init_fields self)
  (set self.recordId_pBasicPersitance recordId)
  self)
(fn BasicPersitance.new [...]
  (var self (setmetatable {} BasicPersitance))
  (BasicPersitance._jinit self ...)
  self)
(fn BasicPersitance.deleteRecoreStore [self abeClientInformation]
  (RecordStore.deleteRecordStore (self:getRecordId abeClientInformation))
  (values))
(fn BasicPersitance.deleteAll [self abeClientInformation]
  (var size (self.idList:size))
  (for [index 0 (- size 1)]
    (var integer (. self.idList.objectArray (+ index 1)))
    (self:delete abeClientInformation ((. (require "allbinary_java") "number_value") integer "intValue")))
  (self:clear)
  (values))
(fn BasicPersitance.delete [self abeClientInformation deleteId]
  (var recordStore NullRecordStore.NULL_RECORD_STORE)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.persistanceStrings.DELETING_WITH_ID) "appendint" deleteId)) self self.commonStrings.delete)
      (set recordStore (RecordStore.openRecordStore (self:getRecordId abeClientInformation) true))
      (recordStore:deleteRecord deleteId)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (let [(jf_a23_0 jf_a23_1 jf_a23_2) (values (pcall (fn [e]
      (error e 0)
      (values)) try_error))] (set try_ok jf_a23_0) (set try_error jf_a23_1) (set try_value jf_a23_2))))))
  (do
    (if (not (rawequal recordStore nil))
      (do
        (PreLogUtil.put self.persistanceStrings.CLOSING_RECORDSTORE self self.commonStrings.delete)
        (recordStore:closeRecordStore))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn BasicPersitance.getRecordId [self abeClientInformation]
  (self.platformRecordIdUtil_pBasicPersitance:getRecordId abeClientInformation self.recordId_pBasicPersitance))
(fn BasicPersitance.getList [self]
  self.valueList)
(fn BasicPersitance.getIds [self]
  self.idList)
(fn BasicPersitance.clear [self]
  (self.valueList:clear)
  (self.idList:clear)
  (values))
BasicPersitance

