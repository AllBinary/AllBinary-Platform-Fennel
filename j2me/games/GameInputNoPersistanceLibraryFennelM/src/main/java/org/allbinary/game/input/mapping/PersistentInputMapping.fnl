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
;; package org.allbinary.game.input.mapping
(var PersistentInputMapping {})
(tset package.loaded "org.allbinary.game.input.mapping.PersistentInputMapping" PersistentInputMapping)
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
(var Enumeration (java_lazy "java.util.Enumeration"))
(var GamePersistanceStrings (java_lazy "org.allbinary.game.configuration.persistance.GamePersistanceStrings"))
(var Input (java_lazy "org.allbinary.game.input.Input"))
(var InputPersistance (java_lazy "org.allbinary.game.input.InputPersistance"))
(var InputMappingEvent (java_lazy "org.allbinary.game.input.mapping.event.InputMappingEvent"))
(var InputMappingEventListenerInterface (java_lazy "org.allbinary.game.input.mapping.event.InputMappingEventListenerInterface"))
(var NullInputMappingEventListener (java_lazy "org.allbinary.game.input.mapping.event.NullInputMappingEventListener"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var EnumerationUtil (java_lazy "org.allbinary.util.EnumerationUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var InputToGameKeyMapping (java_lazy "org.allbinary.game.input.mapping.InputToGameKeyMapping"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set PersistentInputMapping.__index PersistentInputMapping)
(set PersistentInputMapping.className "PersistentInputMapping")
(set PersistentInputMapping.javaClassName "org.allbinary.game.input.mapping.PersistentInputMapping")
(fn PersistentInputMapping._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.enumerationUtil_pPersistentInputMapping (EnumerationUtil.getInstance))
  (set self.inputMapping_pPersistentInputMapping (InputToGameKeyMapping.new))
  (set self.inputMappingEventListenerInterface_pPersistentInputMapping NullInputMappingEventListener.NULL_INPUT_MAPPING_EVENT_LISTENER)
  (if (= self.inputPersistance_pPersistentInputMapping nil)
    (do
      (set self.inputPersistance_pPersistentInputMapping nil)))
  (set self.inputMappingEvent_pPersistentInputMapping (InputMappingEvent.new self)))
(fn PersistentInputMapping.getNullInstance []
  (if (rawequal PersistentInputMapping.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set PersistentInputMapping.instance_f (PersistentInputMapping.new (. (GamePersistanceStrings.getInstance) "SAVED_INPUT_CONFIGURATION_RECORD_ID")))))
  PersistentInputMapping.instance_f)
(fn PersistentInputMapping._jinit [self name]
  (PersistentInputMapping._init_fields self)
  (set self.inputPersistance_pPersistentInputMapping (InputPersistance.new name))
  self)
(fn PersistentInputMapping.new [...]
  (var self (setmetatable {} PersistentInputMapping))
  (PersistentInputMapping._jinit self ...)
  self)
(fn PersistentInputMapping.getTotalMapped [self]
  (: (: (self:getInputMapping) "getHashtable") "size"))
(fn PersistentInputMapping.isDefaultNew [self]
  false)
(fn PersistentInputMapping.getDefault [self]
  (InputToGameKeyMapping.getNullInstance))
(fn PersistentInputMapping.setDefault [self abeClientInformation]
  (: (self:getInputMapping) "removeAll")
  (: (self:getInputMapping) "addMapping" (self:getDefault))
  (self:save abeClientInformation)
  (values))
(fn PersistentInputMapping.update [self abeClientInformation]
  (self.inputPersistance_pPersistentInputMapping:deleteAll abeClientInformation)
  (self:save abeClientInformation)
  (values))
(fn PersistentInputMapping.save [self abeClientInformation]
  (self.inputPersistance_pPersistentInputMapping:save abeClientInformation (: (self:getInputMapping) "getHashtable"))
  (self.inputMappingEvent_pPersistentInputMapping:setInputToGameKeyMapping (self:getInputMapping))
  (if (not (rawequal (self:getInputMappingEventListenerInterface) nil))
    (do
      (: (self:getInputMappingEventListenerInterface) "onInputMappingEvent" self.inputMappingEvent_pPersistentInputMapping))))
(fn PersistentInputMapping.init [self abeClientInformation]
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.INIT)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.inputPersistance_pPersistentInputMapping:loadAll abeClientInformation)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self self.commonStrings.INIT e)
          (self.inputPersistance_pPersistentInputMapping:deleteRecoreStore abeClientInformation)
          (self:setDefault abeClientInformation)
          (self.inputPersistance_pPersistentInputMapping:loadAll abeClientInformation)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (var list_jf (self.inputPersistance_pPersistentInputMapping:getList))
  (var totalMappedTo 0)
  (var size (list_jf:size))
  (var hashtable nil)
  (var enumeration nil)
  (var mappedToInput nil)
  (var gameActionInput nil)
  (for [index 0 (- size 1)]
    (set hashtable (. list_jf.objectArray (+ index 1)))
    (set enumeration (hashtable:keys))
    (while (self.enumerationUtil_pPersistentInputMapping:hasMoreElements enumeration)
      (set mappedToInput (self.enumerationUtil_pPersistentInputMapping:nextElement enumeration))
      (set gameActionInput (hashtable:get mappedToInput))
      (set totalMappedTo (- (band (+ (+ totalMappedTo 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (: (self:getInputMapping) "add" gameActionInput mappedToInput)))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "End - Total Loaded Keys Mapped: ")
  (stringBuffer:appendint (self:getTotalMapped))
  (stringBuffer:append " to: ")
  (stringBuffer:appendint totalMappedTo)
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.commonStrings.INIT)
  (values))
(fn PersistentInputMapping.setInputMappingEventListenerInterface [self inputMappingEventListenerInterface]
  (set self.inputMappingEventListenerInterface_pPersistentInputMapping inputMappingEventListenerInterface))
(fn PersistentInputMapping.getInputMappingEventListenerInterface [self]
  self.inputMappingEventListenerInterface_pPersistentInputMapping)
(fn PersistentInputMapping.getInputMapping [self]
  self.inputMapping_pPersistentInputMapping)
(fn PersistentInputMapping.isDelete [self input]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(fn PersistentInputMapping.isSystemInput [self input]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(set PersistentInputMapping.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
PersistentInputMapping

