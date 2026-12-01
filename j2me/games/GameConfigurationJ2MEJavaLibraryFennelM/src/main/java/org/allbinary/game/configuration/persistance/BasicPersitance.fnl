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
(set BasicPersitance.__index BasicPersitance)
(set BasicPersitance.className "BasicPersitance")
(set BasicPersitance.javaClassName "org.allbinary.game.configuration.persistance.BasicPersitance")
(fn BasicPersitance._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.persistanceStrings (PersistanceStrings.getInstance))
  (set self.platformRecordIdUtil (PlatformRecordIdUtil.getInstance))
  (if (= self.recordId nil)
    (do
      (set self.recordId nil)))
  (set self.valueList (BasicArrayListD.new))
  (set self.idList (BasicArrayListD.new)))
(fn BasicPersitance._jinit [self recordId]
  (BasicPersitance._init_fields self)
  (set self.recordId recordId)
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
      (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" self.persistanceStrings.DELETING_WITH_ID) "appendint" deleteId)) self self.commonStrings.delete)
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
        (PreLogUtil.put self.persistanceStrings.CLOSING_RECORDSTORE self self.commonStrings.delete)
        (recordStore:closeRecordStore)))))
(fn BasicPersitance.getRecordId [self abeClientInformation]
  (self.platformRecordIdUtil:getRecordId abeClientInformation self.recordId))
(fn BasicPersitance.getList [self]
  self.valueList)
(fn BasicPersitance.getIds [self]
  self.idList)
(fn BasicPersitance.clear [self]
  (self.valueList:clear)
  (self.idList:clear)
  (values))
BasicPersitance

