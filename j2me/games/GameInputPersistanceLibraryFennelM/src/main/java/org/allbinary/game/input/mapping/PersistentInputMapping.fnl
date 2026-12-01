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
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var EnumerationUtil (java_lazy "org.allbinary.util.EnumerationUtil"))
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
(set PersistentInputMapping.__index PersistentInputMapping)
(set PersistentInputMapping.className "PersistentInputMapping")
(set PersistentInputMapping.javaClassName "org.allbinary.game.input.mapping.PersistentInputMapping")
(fn PersistentInputMapping._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.enumerationUtil (EnumerationUtil.getInstance))
  (set self.inputMapping (InputToGameKeyMapping.new))
  (set self.inputMappingEventListenerInterface NullInputMappingEventListener.NULL_INPUT_MAPPING_EVENT_LISTENER)
  (if (= self.inputPersistance nil)
    (do
      (set self.inputPersistance nil)))
  (set self.inputMappingEvent (InputMappingEvent.new self)))
(fn PersistentInputMapping.getNullInstance []
  (if (rawequal PersistentInputMapping.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set PersistentInputMapping.instance_f (PersistentInputMapping.new (. (GamePersistanceStrings.getInstance) "SAVED_INPUT_CONFIGURATION_RECORD_ID")))))
  PersistentInputMapping.instance_f)
(fn PersistentInputMapping._jinit [self name]
  (PersistentInputMapping._init_fields self)
  (set self.inputPersistance (InputPersistance.new name))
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
  (self.inputPersistance:deleteAll abeClientInformation)
  (self:save abeClientInformation)
  (values))
(fn PersistentInputMapping.save [self abeClientInformation]
  (self.inputPersistance:save abeClientInformation (: (self:getInputMapping) "getHashtable"))
  (self.inputMappingEvent:setInputToGameKeyMapping (self:getInputMapping))
  (if (not (rawequal (self:getInputMappingEventListenerInterface) nil))
    (do
      (: (self:getInputMappingEventListenerInterface) "onInputMappingEvent" self.inputMappingEvent))))
(fn PersistentInputMapping.init [self abeClientInformation]
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.INIT)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.inputPersistance:loadAll abeClientInformation)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (PreLogUtil.putOE self.commonStrings.EXCEPTION self self.commonStrings.INIT e)
      (self.inputPersistance:deleteRecoreStore abeClientInformation)
      (self:setDefault abeClientInformation)
      (self.inputPersistance:loadAll abeClientInformation)))
  (var list_jf (self.inputPersistance:getList))
  (var totalMappedTo 0)
  (var size (list_jf:size))
  (var hashtable nil)
  (var enumeration nil)
  (var mappedToInput nil)
  (var gameActionInput nil)
  (for [index 0 (- size 1)]
    (set hashtable (. list_jf.objectArray (+ index 1)))
    (set enumeration (hashtable:keys))
    (while (self.enumerationUtil:hasMoreElements enumeration)
      (set mappedToInput (self.enumerationUtil:nextElement enumeration))
      (set gameActionInput (hashtable:get mappedToInput))
      (set totalMappedTo (+ totalMappedTo 1))
      (: (self:getInputMapping) "add" gameActionInput mappedToInput)))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "End - Total Loaded Keys Mapped: ")
  (stringBuffer:appendint (self:getTotalMapped))
  (stringBuffer:append " to: ")
  (stringBuffer:appendint totalMappedTo)
  (self.logUtil:putF (tostring stringBuffer) self self.commonStrings.INIT)
  (values))
(fn PersistentInputMapping.setInputMappingEventListenerInterface [self inputMappingEventListenerInterface]
  (set self.inputMappingEventListenerInterface inputMappingEventListenerInterface))
(fn PersistentInputMapping.getInputMappingEventListenerInterface [self]
  self.inputMappingEventListenerInterface)
(fn PersistentInputMapping.getInputMapping [self]
  self.inputMapping)
(fn PersistentInputMapping.isDelete [self input]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(fn PersistentInputMapping.isSystemInput [self input]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(set PersistentInputMapping.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
PersistentInputMapping

