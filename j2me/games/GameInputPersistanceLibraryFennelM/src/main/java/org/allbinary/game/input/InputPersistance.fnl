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
;; package org.allbinary.game.input
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var InputPersistance {})
(tset package.loaded "org.allbinary.game.input.InputPersistance" InputPersistance)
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
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var BasicPersitance (require "org.allbinary.game.configuration.persistance.BasicPersitance"))
(var NullRecordComparator (java_lazy "org.allbinary.game.configuration.persistance.NullRecordComparator"))
(var NullRecordFilter (java_lazy "org.allbinary.game.configuration.persistance.NullRecordFilter"))
(var NullRecordStore (java_lazy "org.allbinary.game.configuration.persistance.NullRecordStore"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var HashtableUtil (java_lazy "org.allbinary.util.HashtableUtil"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var GameKeyMappingFactory (java_lazy "org.allbinary.game.input.GameKeyMappingFactory"))
(var Input (java_lazy "org.allbinary.game.input.Input"))
(var InputFactory (java_lazy "org.allbinary.game.input.InputFactory"))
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
(set InputPersistance.__index InputPersistance)
(set InputPersistance.className "InputPersistance")
(set InputPersistance.javaClassName "org.allbinary.game.input.InputPersistance")
(setmetatable InputPersistance {"__index" BasicPersitance})
(fn InputPersistance._init_fields [self]
  (set self.tsUtil_pInputPersistance (TsUtil.getInstance))
  (set self.hashtableUtil_pInputPersistance (HashtableUtil.getInstance)))
(fn InputPersistance._jinit [self name]
  (java_super_init BasicPersitance self name)
  (InputPersistance._init_fields self)
  self)
(fn InputPersistance.new [...]
  (var self (setmetatable {} InputPersistance))
  (InputPersistance._jinit self ...)
  self)
(fn InputPersistance.loadAll [self abeClientInformation]
  (var recordStore NullRecordStore.NULL_RECORD_STORE)
  (var (try_ok try_error try_value) (pcall (fn []
      (set recordStore (RecordStore.openRecordStore (self:getRecordId abeClientInformation) true))
      (var recordEnum (recordStore:enumerateRecords NullRecordFilter.NULL_RECORD_FILTER NullRecordComparator.NULL_RECORD_COMPARATOR true))
      (var gameActionInputId 0)
      (var inputId 0)
      (var gameActionInput nil)
      (var input nil)
      (var hashtable nil)
      (var gameKeyFactory (GameKeyMappingFactory.getInstance))
      (var stringBuffer (StringMaker.new))
      (var inputFactory (InputFactory.getInstance))
      (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
      (var stdUtil (StdUtil.getInstance))
      (var recordAsBytes nil)
      (var byteArrayInputStream nil)
      (var inputStream nil)
      (while (recordEnum:hasNextElement)
        (var id (recordEnum:nextRecordId))
        (stringBuffer:delete 0 (: stringBuffer "length"))
        (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (stringBuffer:append self.persistanceStrings.LOADING_ID) "appendint" id)) self self.persistanceStrings.LOAD_ALL)
        (set recordAsBytes (self.tsUtil_pInputPersistance:getRecord recordStore id))
        (if (not (rawequal recordAsBytes nil))
          (do
            (set byteArrayInputStream (ByteArrayInputStream.new recordAsBytes))
            (set inputStream (DataInputStream.new byteArrayInputStream))
            (set hashtable (stdUtil:createHashtable))
            (var value 0)
            (while (> (inputStream:available) 0)
              (var gameActionInputIdAsString (inputStream:readUTF))
              (set value ((. (require "java.lang.Integer") "parseInt") gameActionInputIdAsString))
              (set gameActionInputId value)
              (inputStream:readUTF)
              (set value ((. (require "java.lang.Integer") "parseInt") (inputStream:readUTF)))
              (set inputId value)
              (set gameActionInput (gameKeyFactory:getGameKey (- (band (+ gameActionInputId 0x80000000) 0xFFFFFFFF) 0x80000000)))
              (set input (inputFactory:getInstanceById (- (band (+ inputId 0x80000000) 0xFFFFFFFF) 0x80000000)))
              (if (or (rawequal input inputFactory.NO_INPUT) (rawequal gameActionInput nil))
                (do
                  (stringBuffer:delete 0 (: stringBuffer "length"))
                  (if (rawequal input inputFactory.NO_INPUT)
                    (do
                      (stringBuffer:append self.persistanceStrings.ERROR_LOADING_ID)
                      (stringBuffer:appendlong inputId)
                      (stringBuffer:append self.persistanceStrings.GAME_ACTION_INPUT)
                      (stringBuffer:appendlong gameActionInputId)
                      (PreLogUtil.put ((. (require "allbinary_java") "to_string") stringBuffer) self self.persistanceStrings.LOAD_ALL)))
                  (if (rawequal gameActionInput nil)
                    (do
                      (stringBuffer:delete 0 (: stringBuffer "length"))
                      (stringBuffer:append self.persistanceStrings.ERROR_LOADING)
                      (stringBuffer:appendlong gameActionInputId)
                      (stringBuffer:append self.persistanceStrings.ID)
                      (stringBuffer:appendlong inputId)
                      (PreLogUtil.put ((. (require "allbinary_java") "to_string") stringBuffer) self self.persistanceStrings.LOAD_ALL)))))
              (hashtable:put input gameActionInput))
            (self.valueList:add hashtable)
            (self.idList:add (smallIntegerSingletonFactory:getAt id))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (let [(jf_a35_0 jf_a35_1 jf_a35_2) (values (pcall (fn [e]
      (error e 0)
      (values)) try_error))] (set try_ok jf_a35_0) (set try_error jf_a35_1) (set try_value jf_a35_2))))))
  (do
    (if (not (rawequal recordStore nil))
      (do
        (PreLogUtil.put self.persistanceStrings.CLOSING_RECORDSTORE self self.persistanceStrings.LOAD_ALL)
        (recordStore:closeRecordStore))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload InputPersistance "loadAll" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AbeClientInformationInterface")))) "ClassOrInterfaceType:AbeClientInformationInterface"))
(fn InputPersistance.save [self abeClientInformation hashtable]
  (var recordStore NullRecordStore.NULL_RECORD_STORE)
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (stringBuffer:append self.persistanceStrings.SAVING) "append" (: (StringUtil.getInstance) "toString" hashtable))) self self.commonStrings.SAVE)
      (set recordStore (RecordStore.openRecordStore (self:getRecordId abeClientInformation) true))
      (var byteArrayOutputStream ((. (require "java.io.ByteArrayOutputStream") "new")))
      (var outputStream (DataOutputStream.new byteArrayOutputStream))
      (var gameActionInput nil)
      (var list_jf nil)
      (var input nil)
      (var savedGameBytes nil)
      (var commonSeps (CommonSeps.getInstance))
      (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
      (var inputObjectArray (self.hashtableUtil_pInputPersistance:getKeysAsArray hashtable))
      (var size (or inputObjectArray.n (length inputObjectArray)))
      (for [index 0 (- size 1)]
        (set gameActionInput (. inputObjectArray (+ index 1)))
        (set list_jf (hashtable:get (. inputObjectArray (+ index 1))))
        (for [index2 0 (- (list_jf:size) 1)]
          (var gameActionInputIdAsString ((. (require "allbinary_java") "to_string") (smallIntegerSingletonFactory:getAt (gameActionInput:getId))))
          (outputStream:writeUTF gameActionInputIdAsString)
          (outputStream:writeUTF commonSeps.EQUALS)
          (set input (. list_jf.objectArray (+ index2 1)))
          (var inputIdAsString ((. (require "allbinary_java") "to_string") (smallIntegerSingletonFactory:getAt (input:getId))))
          (outputStream:writeUTF inputIdAsString)))
      (set savedGameBytes (byteArrayOutputStream:toByteArray))
      (recordStore:addRecord savedGameBytes 0 (or savedGameBytes.n (length savedGameBytes)))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (let [(jf_a43_0 jf_a43_1 jf_a43_2) (values (pcall (fn [e]
      (error e 0)
      (values)) try_error))] (set try_ok jf_a43_0) (set try_error jf_a43_1) (set try_value jf_a43_2))))))
  (do
    (if (not (rawequal recordStore nil))
      (do
        (PreLogUtil.put self.persistanceStrings.CLOSING_RECORDSTORE self self.commonStrings.SAVE)
        (recordStore:closeRecordStore))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload InputPersistance "save" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AbeClientInformationInterface"))) (or (= java_a2 nil) (java_is java_a2 "ABHashtable")))) "ClassOrInterfaceType:AbeClientInformationInterface,ClassOrInterfaceType:ABHashtable"))
InputPersistance

