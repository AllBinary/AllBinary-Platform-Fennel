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
(var CompositeRTSFormInput {})
(tset package.loaded "org.allbinary.game.input.form.CompositeRTSFormInput" CompositeRTSFormInput)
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
(var RTSPlayerLayerInterface (java_lazy "org.allbinary.game.layer.RTSPlayerLayerInterface"))
(var ABCustomItem (java_lazy "org.allbinary.graphics.form.item.ABCustomItem"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Group (java_lazy "org.allbinary.game.identification.Group"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var CollidableDestroyableDamageableLayer (java_lazy "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var ScrollSelectionForm (java_lazy "org.allbinary.graphics.form.ScrollSelectionForm"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCompositeInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var RTSFormInput (require "org.allbinary.game.input.form.RTSFormInput"))
(var UnitRTSFormInput (java_lazy "org.allbinary.game.input.form.UnitRTSFormInput"))
(var WaypointRTSFormInput (java_lazy "org.allbinary.game.input.form.WaypointRTSFormInput"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_10 false)
  (var jf_val_10 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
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
  (if jf_ret_12 jf_val_12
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
        (var jf_ret_19 false)
        (var jf_val_19 nil)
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
                (var jf_brk_20 false)
                (while (and (not (or jf_brk_20 jf_ret_19)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_19 true) (set jf_val_19 false)))
                      (when (not jf_ret_19)
                        (set jf_brk_20 true))))
                  (when (not (or jf_brk_20 jf_ret_19))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_19 jf_val_19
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
      (var jf_brk_24 false)
      (while (and (not jf_brk_24) (= (type current) "table"))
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
            (set jf_brk_24 true)))
        (when (not jf_brk_24)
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
(set CompositeRTSFormInput.__index CompositeRTSFormInput)
(set CompositeRTSFormInput.className "CompositeRTSFormInput")
(set CompositeRTSFormInput.javaClassName "org.allbinary.game.input.form.CompositeRTSFormInput")
(setmetatable CompositeRTSFormInput {"__index" RTSFormInput})
(fn CompositeRTSFormInput._init_fields [self]
  (if (= self.rtsFormInputArray_pCompositeRTSFormInput nil)
    (do
      (set self.rtsFormInputArray_pCompositeRTSFormInput nil)))
  (if (= self.itemIndex_pCompositeRTSFormInput nil)
    (do
      (set self.itemIndex_pCompositeRTSFormInput nil)))
  (if (= self.isPrimaryWaypointCreator_pCompositeRTSFormInput nil)
    (do
      (set self.isPrimaryWaypointCreator_pCompositeRTSFormInput false))))
(fn CompositeRTSFormInput._jinit [self groupInterface isPrimaryWaypointCreator itemIndex]
  (java_super_init RTSFormInput self groupInterface)
  (CompositeRTSFormInput._init_fields self)
  (set self.itemIndex_pCompositeRTSFormInput itemIndex)
  (set self.isPrimaryWaypointCreator_pCompositeRTSFormInput isPrimaryWaypointCreator)
  (set self.rtsFormInputArray_pCompositeRTSFormInput (java_new_array nil 2))
  (tset self.rtsFormInputArray_pCompositeRTSFormInput 1 (WaypointRTSFormInput.new self.groupInterfaceArray isPrimaryWaypointCreator))
  (tset self.rtsFormInputArray_pCompositeRTSFormInput 2 (UnitRTSFormInput.new self.groupInterfaceArray))
  self)
(fn CompositeRTSFormInput.new [...]
  (var self (setmetatable {} CompositeRTSFormInput))
  (CompositeRTSFormInput._jinit self ...)
  self)
(fn CompositeRTSFormInput.setAllBinaryGameLayerManager [self allBinaryGameLayerManager]
  ((java_super RTSFormInput "setAllBinaryGameLayerManager" 1) self allBinaryGameLayerManager)
  (var geographicMapCompositeInterface allBinaryGameLayerManager)
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (var size (or self.rtsFormInputArray_pCompositeRTSFormInput.n (length self.rtsFormInputArray_pCompositeRTSFormInput)))
  (for [index 0 (- size 1)]
    (: (. self.rtsFormInputArray_pCompositeRTSFormInput (+ index 1)) "setAllBinaryGameLayerManager" allBinaryGameLayerManager)))
(do
  (java_overload CompositeRTSFormInput "setAllBinaryGameLayerManager" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager")))) "ClassOrInterfaceType:AllBinaryGameLayerManager"))
(fn CompositeRTSFormInput.processAtPoint [self associatedRtsLayer rtsPlayerLayerInterface layerManager point]
  (var scrollSelectionForm (rtsPlayerLayerInterface:getCurrentScrollSelectionForm))
  (var index (scrollSelectionForm:getSelectedIndexForPoint point))
  (if (and (self:isStickyItemSelected) (rawequal associatedRtsLayer (CollidableDestroyableDamageableLayer.getNullInstance)))
    (do
      (if (<= (self:getSelectedStickyItemIndex) (. self.itemIndex_pCompositeRTSFormInput 1))
        (do
          (: (. self.rtsFormInputArray_pCompositeRTSFormInput 1) "processAtPoint" associatedRtsLayer rtsPlayerLayerInterface layerManager point)))) (> index (. self.itemIndex_pCompositeRTSFormInput 1))
    (do
      (: (. self.rtsFormInputArray_pCompositeRTSFormInput 2) "processAtPoint" associatedRtsLayer rtsPlayerLayerInterface layerManager point))))
(do
  (java_overload CompositeRTSFormInput "processAtPoint" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableDestroyableDamageableLayer"))) (or (= java_a2 nil) (java_is java_a2 "RTSPlayerLayerInterface"))) (or (= java_a3 nil) (java_is java_a3 "AllBinaryLayerManager"))) (or (= java_a4 nil) (java_is java_a4 "GPoint")))) "ClassOrInterfaceType:CollidableDestroyableDamageableLayer,ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GPoint"))
(fn CompositeRTSFormInput.processGameSpecific [self associatedRtsLayer rtsPlayerLayerInterface layerManager item index]
  (var commonStrings (CommonStrings.getInstance))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "INDEX_LABEL")) (.. ((. (require "allbinary_java") "to_string") index) (.. " > " ((. (require "allbinary_java") "to_string") (. self.itemIndex_pCompositeRTSFormInput 1))))) self commonStrings.PROCESS)
  (if (and (self:isStickyItemSelected) (rawequal associatedRtsLayer (CollidableDestroyableDamageableLayer.getNullInstance)))
    (do
      (if (<= (self:getSelectedStickyItemIndex) (. self.itemIndex_pCompositeRTSFormInput 1))
        (do
          (: (. self.rtsFormInputArray_pCompositeRTSFormInput 1) "processGameSpecific" associatedRtsLayer rtsPlayerLayerInterface layerManager item index)))) (> index (. self.itemIndex_pCompositeRTSFormInput 1))
    (do
      (: (. self.rtsFormInputArray_pCompositeRTSFormInput 2) "processGameSpecific" associatedRtsLayer rtsPlayerLayerInterface layerManager item index))))
(do
  (java_overload CompositeRTSFormInput "processGameSpecific" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableDestroyableDamageableLayer"))) (or (= java_a2 nil) (java_is java_a2 "RTSPlayerLayerInterface"))) (or (= java_a3 nil) (java_is java_a3 "AllBinaryLayerManager"))) (or (= java_a4 nil) (java_is java_a4 "ABCustomItem"))) (= (type java_a5) "number"))) "ClassOrInterfaceType:CollidableDestroyableDamageableLayer,ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:ABCustomItem,INT:"))
(fn CompositeRTSFormInput.processSticky [self associatedRtsLayer rtsPlayerLayerInterface layerManager point]
  (: (. self.rtsFormInputArray_pCompositeRTSFormInput 1) "processSticky" associatedRtsLayer rtsPlayerLayerInterface layerManager point))
(do
  (java_overload CompositeRTSFormInput "processSticky" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableDestroyableDamageableLayer"))) (or (= java_a2 nil) (java_is java_a2 "RTSPlayerLayerInterface"))) (or (= java_a3 nil) (java_is java_a3 "AllBinaryLayerManager"))) (or (= java_a4 nil) (java_is java_a4 "GPoint")))) "ClassOrInterfaceType:CollidableDestroyableDamageableLayer,ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GPoint"))
(fn CompositeRTSFormInput.processStickyGameSpecific [self associatedRtsLayer rtsPlayerLayerInterface layerManager item index]
  (: (. self.rtsFormInputArray_pCompositeRTSFormInput 1) "processStickyGameSpecific" associatedRtsLayer rtsPlayerLayerInterface layerManager item index)
  (values))
(do
  (java_overload CompositeRTSFormInput "processStickyGameSpecific" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableDestroyableDamageableLayer"))) (or (= java_a2 nil) (java_is java_a2 "RTSPlayerLayerInterface"))) (or (= java_a3 nil) (java_is java_a3 "AllBinaryLayerManager"))) (or (= java_a4 nil) (java_is java_a4 "ABCustomItem"))) (= (type java_a5) "number"))) "ClassOrInterfaceType:CollidableDestroyableDamageableLayer,ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:ABCustomItem,INT:"))
(fn CompositeRTSFormInput.getSelectedStickyItemIndex [self]
  (: (. self.rtsFormInputArray_pCompositeRTSFormInput 1) "getSelectedStickyItemIndex"))
(java_overload CompositeRTSFormInput "getSelectedStickyItemIndex" 0 nil "")
(fn CompositeRTSFormInput.isStickyItemSelected [self]
  (: (. self.rtsFormInputArray_pCompositeRTSFormInput 1) "isStickyItemSelected"))
(java_overload CompositeRTSFormInput "isStickyItemSelected" 0 nil "")
(fn CompositeRTSFormInput.setStickyItemSelected [self stickyItemSelected]
  (: (. self.rtsFormInputArray_pCompositeRTSFormInput 1) "setStickyItemSelected" stickyItemSelected)
  (values))
(do
  (java_overload CompositeRTSFormInput "setStickyItemSelected" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn CompositeRTSFormInput.getSelectedStickyItem [self]
  (: (. self.rtsFormInputArray_pCompositeRTSFormInput 1) "getSelectedStickyItem"))
(java_overload CompositeRTSFormInput "getSelectedStickyItem" 0 nil "")
(fn CompositeRTSFormInput.setSelectedStickyItem [self selectedStickyItem]
  (: (. self.rtsFormInputArray_pCompositeRTSFormInput 1) "setSelectedStickyItem" selectedStickyItem)
  (values))
(do
  (java_overload CompositeRTSFormInput "setSelectedStickyItem" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ABCustomItem")))) "ClassOrInterfaceType:ABCustomItem"))
CompositeRTSFormInput

