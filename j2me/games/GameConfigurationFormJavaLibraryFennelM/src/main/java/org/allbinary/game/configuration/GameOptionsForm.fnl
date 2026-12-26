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
;; package org.allbinary.game.configuration
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var GameOptionsForm {})
(tset package.loaded "org.allbinary.game.configuration.GameOptionsForm" GameOptionsForm)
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
(var Choice (java_lazy "javax.microedition.lcdui.Choice"))
(var Command (java_lazy "javax.microedition.lcdui.Command"))
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
(var Item (java_lazy "javax.microedition.lcdui.Item"))
(var TextField (java_lazy "javax.microedition.lcdui.TextField"))
(var MIDPUtil (java_lazy "org.allbinary.MIDPUtil"))
(var GameCommandsFactory (java_lazy "org.allbinary.game.commands.GameCommandsFactory"))
(var GameFeatureChoiceGroups (java_lazy "org.allbinary.game.configuration.feature.GameFeatureChoiceGroups"))
(var GameFeatureFormUtil (java_lazy "org.allbinary.game.configuration.feature.GameFeatureFormUtil"))
(var GameFeatureItemCommandListener (java_lazy "org.allbinary.game.configuration.feature.GameFeatureItemCommandListener"))
(var GameFeatureItemStateListener (java_lazy "org.allbinary.game.configuration.feature.GameFeatureItemStateListener"))
(var SensorFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.SensorFeatureFactory"))
(var GameConfigurationPersistanceSingleton (java_lazy "org.allbinary.game.configuration.persistance.GameConfigurationPersistanceSingleton"))
(var KeyValuePersistance (java_lazy "org.allbinary.game.configuration.persistance.KeyValuePersistance"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var MyCommandsFactory (java_lazy "org.allbinary.graphics.displayable.command.MyCommandsFactory"))
(var CommandForm (require "org.allbinary.graphics.displayable.screen.CommandForm"))
(var OrientationData (java_lazy "org.allbinary.input.gyro.OrientationData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var HashtableUtil (java_lazy "org.allbinary.util.HashtableUtil"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var GameConfiguration (java_lazy "org.allbinary.game.configuration.GameConfiguration"))
(var GameConfigurationCentral (java_lazy "org.allbinary.game.configuration.GameConfigurationCentral"))
(var GameConfigurationGauge (java_lazy "org.allbinary.game.configuration.GameConfigurationGauge"))
(var GameConfigurationSingleton (java_lazy "org.allbinary.game.configuration.GameConfigurationSingleton"))
(var GameConfigurationTextInput (java_lazy "org.allbinary.game.configuration.GameConfigurationTextInput"))
(var GameConfigurationUtil (java_lazy "org.allbinary.game.configuration.GameConfigurationUtil"))
(fn java_instanceof_interface [interface wanted depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (= interface wanted)
    (do
      true)
    (do
      (if (or (not= (type interface) "table") (> depth 32))
        (do
          false)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_instanceof_interface each_jf wanted (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            false)))))))
(fn java_instanceof [object class]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_8) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var interfaces (rawget metatable "java_interfaces"))
      (if (not= interfaces nil)
        (do
          (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
            (if (java_instanceof_interface each_jf class 0)
              (do
                (set jf_ret_8 true) (set jf_val_8 true))))))
      (when (not jf_ret_8)
        (var parent (getmetatable metatable))
        (set metatable (and parent (java_real parent.__index))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
        (var jf_ret_20 false)
        (var jf_val_20 nil)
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
                (var jf_brk_21 false)
                (while (and (not (or jf_brk_21 jf_ret_20)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_20 true) (set jf_val_20 false)))
                      (when (not jf_ret_20)
                        (set jf_brk_21 true))))
                  (when (not (or jf_brk_21 jf_ret_20))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_20 jf_val_20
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
      (var jf_brk_25 false)
      (while (and (not jf_brk_25) (= (type current) "table"))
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
            (set jf_brk_25 true)))
        (when (not jf_brk_25)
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
(set GameOptionsForm.__index GameOptionsForm)
(set GameOptionsForm.className "GameOptionsForm")
(set GameOptionsForm.javaClassName "org.allbinary.game.configuration.GameOptionsForm")
(setmetatable GameOptionsForm {"__index" CommandForm})
(fn GameOptionsForm._init_fields [self]
  (set self.meUtil_pGameOptionsForm (MIDPUtil.getInstance)))
(fn GameOptionsForm._jinit [self commandListener title backgrounBasicColor foregroundBasicColor]
  (java_super_init CommandForm self commandListener title backgrounBasicColor foregroundBasicColor)
  (GameOptionsForm._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (self:addConfiguration)
  (var gameFeatureFormUtil (GameFeatureFormUtil.getInstance))
  (gameFeatureFormUtil:addChoiceGroup self (: (GameFeatureChoiceGroups.getExclusiveInstance) "get") Choice.EXCLUSIVE)
  (gameFeatureFormUtil:addChoiceGroup self (: (GameFeatureChoiceGroups.getMultipleInstance) "get") Choice.MULTIPLE)
  (self:initCommands commandListener)
  (self:setItemStateListener (GameFeatureItemStateListener.new self))
  (self:addTextFieldsIfSimulated)
  self)
(fn GameOptionsForm.new [...]
  (var self (setmetatable {} GameOptionsForm))
  (GameOptionsForm._jinit self ...)
  self)
(fn GameOptionsForm.closeClientInformation [self abeClientInformation]
  ((java_super CommandForm "close" 0) self)
  (self:save abeClientInformation)
  (values))
(do
  (java_overload GameOptionsForm "closeClientInformation" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AbeClientInformationInterface")))) "ClassOrInterfaceType:AbeClientInformationInterface"))
(fn GameOptionsForm.addTextFieldsIfSimulated [self]
  (var key (. (OrientationData.getInstance) "ORIENTATION_SENSOR_INPUT"))
  (var hashtable (: (GameFeatureChoiceGroups.getExclusiveInstance) "get"))
  (if (not (rawequal hashtable nil))
    (do
      (var listCanBeNull (hashtable:get key))
      (if (not (rawequal listCanBeNull nil))
        (do
          (var list_jf listCanBeNull)
          (if (list_jf:contains (. (SensorFeatureFactory.getInstance) "SIMULATED_ORIENTATION_SENSORS"))
            (do
              (self:addTextFields))))))))
(java_overload GameOptionsForm "addTextFieldsIfSimulated" 0 nil "")
(fn GameOptionsForm.addTextFields [self]
  (var hashtable (GameConfigurationTextInput.getHashtable))
  (var size (hashtable:size))
  (var objectArray (: (HashtableUtil.getInstance) "getKeysAsArray" hashtable))
  (var gameConfigurationTextInput nil)
  (var textField nil)
  (for [index 0 (- size 1)]
    (set gameConfigurationTextInput (hashtable:get (. objectArray (+ index 1))))
    (set textField (TextField.new (gameConfigurationTextInput:getLabel) (gameConfigurationTextInput:getText) 30 TextField.ANY))
    (self.meUtil_pGameOptionsForm:appendItem self textField)))
(java_overload GameOptionsForm "addTextFields" 0 nil "")
(fn GameOptionsForm.addConfiguration [self]
  (var METHOD_NAME "addConfiguration")
  (var NAME "Name: ")
  (var list_jf (: (GameConfigurationSingleton.getInstance) "getOptionsBasicArrayList"))
  (var GAUGE_CHANGE (. (MyCommandsFactory.getInstance) "GAUGE_CHANGE"))
  (var stringMaker (StringMaker.new))
  (var size (list_jf:size))
  (var gameConfiguration nil)
  (var gauge nil)
  (for [index 0 (- size 1)]
    (set gameConfiguration (. list_jf.objectArray (+ index 1)))
    (stringMaker:delete 0 (: stringMaker "length"))
    (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (stringMaker:append NAME) "append" ((. (require "allbinary_java") "to_string") gameConfiguration))) self METHOD_NAME)
    (set gauge (GameConfigurationGauge.new gameConfiguration))
    (gauge:setDefaultCommand GAUGE_CHANGE)
    (gauge:setItemCommandListener (GameFeatureItemCommandListener.new self))
    (self.meUtil_pGameOptionsForm:appendItem self gauge)))
(java_overload GameOptionsForm "addConfiguration" 0 nil "")
(fn GameOptionsForm.initCommands [self cmdListener]
  (var gameCommandsFactory (GameCommandsFactory.getInstance))
  (self:removeAllCommands)
  (self:addCommand gameCommandsFactory.CLOSE_OPTIONS)
  (self:addCommand gameCommandsFactory.DEFAULT_OPTIONS)
  (self:setCommandListener cmdListener)
  (values))
(do
  (java_overload GameOptionsForm "initCommands" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CommandListener")))) "ClassOrInterfaceType:CommandListener"))
(fn GameOptionsForm.save [self abeClientInformation]
  (var size (self:size))
  (var item nil)
  (for [index 0 (- size 1)]
    (set item (self:get index))
    (if (java_instanceof item GameConfigurationGauge)
      (do
        (: (GameConfigurationUtil.getInstance) "update" item)) (java_instanceof item TextField)
      (do
        (GameConfigurationTextInput.update item))))
  (: (GameConfigurationUtil.getInstance) "updateCompetitionValue")
  (var hashtable (: (StdUtil.getInstance) "createHashtable"))
  (var SCALE (. (GameConfigurationCentral.getInstance) "SCALE"))
  (hashtable:put (SCALE:getName) ((. (require "java.lang.Integer") "toString") ((. (require "allbinary_java") "number_value") (SCALE:getValue) "intValue")))
  (var keyValuePersistance (GameConfigurationPersistanceSingleton.getInstance))
  (keyValuePersistance:clear)
  (keyValuePersistance:loadAll abeClientInformation)
  (var list_jf (keyValuePersistance:getIds))
  (keyValuePersistance:save abeClientInformation hashtable)
  (var size2 (list_jf:size))
  (var integer nil)
  (for [index 0 (- size2 1)]
    (set integer (. list_jf.objectArray (+ index 1)))
    (keyValuePersistance:delete abeClientInformation ((. (require "allbinary_java") "number_value") integer "intValue"))))
(do
  (java_overload GameOptionsForm "save" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AbeClientInformationInterface")))) "ClassOrInterfaceType:AbeClientInformationInterface"))
GameOptionsForm

