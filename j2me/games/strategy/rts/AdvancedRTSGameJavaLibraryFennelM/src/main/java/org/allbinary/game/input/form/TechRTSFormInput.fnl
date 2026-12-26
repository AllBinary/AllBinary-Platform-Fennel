;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2006 AllBinary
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
;; package org.allbinary.game.input.form
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TechRTSFormInput {})
(tset package.loaded "org.allbinary.game.input.form.TechRTSFormInput" TechRTSFormInput)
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
(var RTSGameStrings (java_lazy "org.allbinary.game.layer.RTSGameStrings"))
(var RTSInterface (java_lazy "org.allbinary.game.layer.RTSInterface"))
(var RTSPlayerLayerInterface (java_lazy "org.allbinary.game.layer.RTSPlayerLayerInterface"))
(var TechnologyRTSInterfaceImageItem (java_lazy "org.allbinary.game.layer.TechnologyRTSInterfaceImageItem"))
(var Capital (java_lazy "org.allbinary.game.layer.capital.Capital"))
(var TechEventHandler (java_lazy "org.allbinary.game.rts.technology.event.TechEventHandler"))
(var ABCustomItem (java_lazy "org.allbinary.graphics.form.item.ABCustomItem"))
(var BuildingSound (java_lazy "org.allbinary.media.audio.BuildingSound"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var Group (java_lazy "org.allbinary.game.identification.Group"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var GameNotificationEvent (java_lazy "org.allbinary.game.layer.hud.event.GameNotificationEvent"))
(var GameNotificationEventHandler (java_lazy "org.allbinary.game.layer.hud.event.GameNotificationEventHandler"))
(var CollidableDestroyableDamageableLayer (java_lazy "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var ErrorSound (java_lazy "org.allbinary.media.audio.ErrorSound"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCompositeInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface"))
(var RTSFormInput (require "org.allbinary.game.input.form.RTSFormInput"))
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
      (var jf_brk_20 false)
      (while (and (not jf_brk_20) (= (type current) "table"))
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
            (set jf_brk_20 true)))
        (when (not jf_brk_20)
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
(set TechRTSFormInput.__index TechRTSFormInput)
(set TechRTSFormInput.className "TechRTSFormInput")
(set TechRTSFormInput.javaClassName "org.allbinary.game.input.form.TechRTSFormInput")
(setmetatable TechRTSFormInput {"__index" RTSFormInput})
(fn TechRTSFormInput._init_fields [self]
  (set self.EVENT_pTechRTSFormInput (AllBinaryEventObject.new self))
  (if (= self.noMoneyGameNotificationEvent nil)
    (do
      (set self.noMoneyGameNotificationEvent nil))))
(fn TechRTSFormInput._jinit [self groupInterface]
  (java_super_init RTSFormInput self groupInterface)
  (TechRTSFormInput._init_fields self)
  (var basicColorFactory (BasicColorFactory.getInstance))
  (set self.noMoneyGameNotificationEvent (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "NO_MONEY") (: (SmallIntegerSingletonFactory.getInstance) "getAt" 2) basicColorFactory.WHITE (. (BooleanFactory.getInstance) "FALSE")))
  self)
(fn TechRTSFormInput.new [...]
  (var self (setmetatable {} TechRTSFormInput))
  (TechRTSFormInput._jinit self ...)
  self)
(fn TechRTSFormInput.setAllBinaryGameLayerManager [self allBinaryGameLayerManager]
  ((java_super RTSFormInput "setAllBinaryGameLayerManager" 1) self allBinaryGameLayerManager)
  (var geographicMapCompositeInterface allBinaryGameLayerManager)
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (self.noMoneyGameNotificationEvent:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (values))
(do
  (java_overload TechRTSFormInput "setAllBinaryGameLayerManager" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager")))) "ClassOrInterfaceType:AllBinaryGameLayerManager"))
(fn TechRTSFormInput.processGameSpecific [self associatedRtsLayer rtsPlayerLayerInterface layerManager item itemIndex]
  ((java_super RTSFormInput "process" 1) self layerManager)
  (var commonStrings (CommonStrings.getInstance))
  (var stringMaker (StringMaker.new))
  (var technologyRTSInterfaceImageItem item)
  (var rtsInterface (technologyRTSInterfaceImageItem:getRtsInterface))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (stringMaker:append "isUpgradeable: ") "appendboolean" (rtsInterface:isUpgradeable))) self commonStrings.PROCESS)
  (if (rtsInterface:isUpgradeable)
    (do
      (var cost (rtsInterface:getUpgradeCost))
      (var capital (rtsPlayerLayerInterface:getCapital))
      (stringMaker:delete 0 (: stringMaker "length"))
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (stringMaker:appendint cost) "append" "<=") "appendint" (capital:getTotalMoney))) self commonStrings.PROCESS)
      (if (<= cost (capital:getTotalMoney))
        (do
          (rtsPlayerLayerInterface:add (BuildingSound.getInstance))
          (capital:removeMoney cost)
          (rtsInterface:upgrade)
          (technologyRTSInterfaceImageItem:update)
          (: (TechEventHandler.getInstance) "fireEvent" self.EVENT_pTechRTSFormInput))
        (do
          (rtsPlayerLayerInterface:add (ErrorSound.getInstance))
          (if (not (pick-values 1 (rtsPlayerLayerInterface:implmentsArtificialIntelligenceCompositeInterface)))
            (do
              (: (GameNotificationEventHandler.getInstance) "fireEvent" self.noMoneyGameNotificationEvent))))))))
(do
  (java_overload TechRTSFormInput "processGameSpecific" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableDestroyableDamageableLayer"))) (or (= java_a2 nil) (java_is java_a2 "RTSPlayerLayerInterface"))) (or (= java_a3 nil) (java_is java_a3 "AllBinaryLayerManager"))) (or (= java_a4 nil) (java_is java_a4 "ABCustomItem"))) (= (type java_a5) "number"))) "ClassOrInterfaceType:CollidableDestroyableDamageableLayer,ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:ABCustomItem,INT:"))
TechRTSFormInput

