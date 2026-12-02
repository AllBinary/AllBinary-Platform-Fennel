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
(var KeyValuePersistance {})
(tset package.loaded "org.allbinary.game.configuration.persistance.KeyValuePersistance" KeyValuePersistance)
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
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var HashtableUtil (java_lazy "org.allbinary.util.HashtableUtil"))
(var BasicPersitance (require "org.allbinary.game.configuration.persistance.BasicPersitance"))
(var NullRecordComparator (java_lazy "org.allbinary.game.configuration.persistance.NullRecordComparator"))
(var NullRecordFilter (java_lazy "org.allbinary.game.configuration.persistance.NullRecordFilter"))
(var NullRecordStore (java_lazy "org.allbinary.game.configuration.persistance.NullRecordStore"))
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
(set KeyValuePersistance.__index KeyValuePersistance)
(set KeyValuePersistance.className "KeyValuePersistance")
(set KeyValuePersistance.javaClassName "org.allbinary.game.configuration.persistance.KeyValuePersistance")
(setmetatable KeyValuePersistance {"__index" BasicPersitance})
(fn KeyValuePersistance._init_fields [self]
  (set self.tsUtil (TsUtil.getInstance)))
(fn KeyValuePersistance._jinit [self recordId]
  (java_super_init BasicPersitance self recordId)
  (KeyValuePersistance._init_fields self)
  self)
(fn KeyValuePersistance.new [...]
  (var self (setmetatable {} KeyValuePersistance))
  (KeyValuePersistance._jinit self ...)
  self)
(fn KeyValuePersistance.loadAll [self abeClientInformation]
  (self:loadAllSize abeClientInformation 1)
  (values))
(do
  (java_overload KeyValuePersistance "loadAll" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AbeClientInformationInterface"))))))
(fn KeyValuePersistance.loadAllSize [self abeClientInformation size]
  (var recordStore NullRecordStore.NULL_RECORD_STORE)
  (var (try_ok try_error try_value) (pcall (fn []
      (set recordStore (RecordStore.openRecordStore (self:getRecordId abeClientInformation) true))
      (var recordEnum (recordStore:enumerateRecords NullRecordFilter.NULL_RECORD_FILTER NullRecordComparator.NULL_RECORD_COMPARATOR true))
      (var hashtable nil)
      (var name nil)
      (var value nil)
      (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
      (var stringBuffer (StringMaker.new))
      (var recordAsBytes nil)
      (var byteArrayInputStream nil)
      (var inputStream nil)
      (while (recordEnum:hasNextElement)
        (var id (recordEnum:nextRecordId))
        (stringBuffer:delete 0 (: stringBuffer "length"))
        (self.logUtil:putF (tostring (: (stringBuffer:append self.persistanceStrings.LOADING_ID) "appendint" id)) self self.persistanceStrings.LOAD_ALL)
        (set recordAsBytes (self.tsUtil:getRecord recordStore id))
        (if (not (rawequal recordAsBytes nil))
          (do
            (set byteArrayInputStream (ByteArrayInputStream.new recordAsBytes))
            (set inputStream (DataInputStream.new byteArrayInputStream))
            (set hashtable (ABHashtable.new))
            (for [index 0 (- size 1)]
              (set name (inputStream:readUTF))
              (inputStream:readUTF)
              (set value (inputStream:readUTF))
              (hashtable:put name value))
            (self.valueList:add hashtable)
            (self.idList:add (smallIntegerSingletonFactory:getAt id))))))))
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
        (PreLogUtil.put self.persistanceStrings.CLOSING_RECORDSTORE self self.persistanceStrings.LOAD_ALL)
        (recordStore:closeRecordStore)))))
(do
  (java_overload KeyValuePersistance "loadAllSize" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AbeClientInformationInterface"))) (= (type java_a2) "number")))))
(fn KeyValuePersistance.save [self abeClientInformation hashtable]
  (var recordStore NullRecordStore.NULL_RECORD_STORE)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" self.persistanceStrings.SAVING) "append" (: (StringUtil.getInstance) "toString" hashtable))) self self.commonStrings.SAVE)
      (set recordStore (RecordStore.openRecordStore (self:getRecordId abeClientInformation) true))
      (var byteArrayOutputStream ((. (require "java.io.ByteArrayOutputStream") "new")))
      (var outputStream (DataOutputStream.new byteArrayOutputStream))
      (var value nil)
      (var commonSeps (CommonSeps.getInstance))
      (var objectArray (: (HashtableUtil.getInstance) "getKeysAsArray" hashtable))
      (var anyType nil)
      (var size (or objectArray.n (length objectArray)))
      (for [index 0 (- size 1)]
        (outputStream:writeUTF (. objectArray (+ index 1)))
        (outputStream:writeUTF commonSeps.EQUALS)
        (set anyType (. objectArray (+ index 1)))
        (set value (hashtable:get anyType))
        (outputStream:writeUTF value))
      (var tsUtil (TsUtil.getInstance))
      (var savedGameBytes (tsUtil:getByteArray (tostring byteArrayOutputStream)))
      (recordStore:addRecord savedGameBytes 0 (or savedGameBytes.n (length savedGameBytes)))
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
        (PreLogUtil.put self.persistanceStrings.CLOSING_RECORDSTORE self self.commonStrings.SAVE)
        (recordStore:closeRecordStore)))))
(do
  (java_overload KeyValuePersistance "save" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AbeClientInformationInterface"))) (or (= java_a2 nil) (java_is java_a2 "ABHashtable"))))))
(fn KeyValuePersistance.get [self index]
  (var hashtable (. self.valueList.objectArray (+ index 1)))
  hashtable)
(do
  (java_overload KeyValuePersistance "get" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
KeyValuePersistance

