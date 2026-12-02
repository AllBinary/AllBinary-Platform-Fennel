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
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(fn java_super [class name count]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_20) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_20 true) (set jf_val_20 method)))
    (when (not jf_ret_20)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_20 true) (set jf_val_20 method)))
      (when (not jf_ret_20)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_20 jf_val_20
    (do
    (. class name))))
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
(set CompositeRTSFormInput.__index CompositeRTSFormInput)
(set CompositeRTSFormInput.className "CompositeRTSFormInput")
(set CompositeRTSFormInput.javaClassName "org.allbinary.game.input.form.CompositeRTSFormInput")
(setmetatable CompositeRTSFormInput {"__index" RTSFormInput})
(fn CompositeRTSFormInput._init_fields [self]
  (if (= self.rtsFormInputArray nil)
    (do
      (set self.rtsFormInputArray nil)))
  (if (= self.itemIndex nil)
    (do
      (set self.itemIndex nil)))
  (if (= self.isPrimaryWaypointCreator nil)
    (do
      (set self.isPrimaryWaypointCreator false))))
(fn CompositeRTSFormInput._jinit [self groupInterface isPrimaryWaypointCreator itemIndex]
  (java_super_init RTSFormInput self groupInterface)
  (CompositeRTSFormInput._init_fields self)
  (set self.itemIndex itemIndex)
  (set self.isPrimaryWaypointCreator isPrimaryWaypointCreator)
  (set self.rtsFormInputArray (java_new_array nil 2))
  (tset self.rtsFormInputArray 1 (WaypointRTSFormInput.new self.groupInterfaceArray isPrimaryWaypointCreator))
  (tset self.rtsFormInputArray 2 (UnitRTSFormInput.new self.groupInterfaceArray))
  self)
(fn CompositeRTSFormInput.new [...]
  (var self (setmetatable {} CompositeRTSFormInput))
  (CompositeRTSFormInput._jinit self ...)
  self)
(fn CompositeRTSFormInput.setAllBinaryGameLayerManager [self allBinaryGameLayerManager]
  ((java_super RTSFormInput "setAllBinaryGameLayerManager" 1) self allBinaryGameLayerManager)
  (var geographicMapCompositeInterface allBinaryGameLayerManager)
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (var size (or self.rtsFormInputArray.n (length self.rtsFormInputArray)))
  (for [index 0 (- size 1)]
    (: (. self.rtsFormInputArray (+ index 1)) "setAllBinaryGameLayerManager" allBinaryGameLayerManager)))
(do
  (java_overload CompositeRTSFormInput "setAllBinaryGameLayerManager" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager"))))))
(fn CompositeRTSFormInput.processAtPoint [self associatedRtsLayer rtsPlayerLayerInterface layerManager point]
  (var scrollSelectionForm (rtsPlayerLayerInterface:getCurrentScrollSelectionForm))
  (var index (scrollSelectionForm:getSelectedIndexForPoint point))
  (if (and (self:isStickyItemSelected) (rawequal associatedRtsLayer (CollidableDestroyableDamageableLayer.getNullInstance)))
    (do
      (if (<= (self:getSelectedStickyItemIndex) (. self.itemIndex 1))
        (do
          (: (. self.rtsFormInputArray 1) "processAtPoint" associatedRtsLayer rtsPlayerLayerInterface layerManager point)))) (> index (. self.itemIndex 1))
    (do
      (: (. self.rtsFormInputArray 2) "processAtPoint" associatedRtsLayer rtsPlayerLayerInterface layerManager point))))
(do
  (java_overload CompositeRTSFormInput "processAtPoint" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableDestroyableDamageableLayer"))) (or (= java_a2 nil) (java_is java_a2 "RTSPlayerLayerInterface"))) (or (= java_a3 nil) (java_is java_a3 "AllBinaryLayerManager"))) (or (= java_a4 nil) (java_is java_a4 "GPoint"))))))
(fn CompositeRTSFormInput.processGameSpecific [self associatedRtsLayer rtsPlayerLayerInterface layerManager item index]
  (var commonStrings (CommonStrings.getInstance))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (+ (. (CommonLabels.getInstance) "INDEX_LABEL") index)) ((. (require "allbinary_java") "to_string") " > "))) ((. (require "allbinary_java") "to_string") (. self.itemIndex 1))) self commonStrings.PROCESS)
  (if (and (self:isStickyItemSelected) (rawequal associatedRtsLayer (CollidableDestroyableDamageableLayer.getNullInstance)))
    (do
      (if (<= (self:getSelectedStickyItemIndex) (. self.itemIndex 1))
        (do
          (: (. self.rtsFormInputArray 1) "processGameSpecific" associatedRtsLayer rtsPlayerLayerInterface layerManager item index)))) (> index (. self.itemIndex 1))
    (do
      (: (. self.rtsFormInputArray 2) "processGameSpecific" associatedRtsLayer rtsPlayerLayerInterface layerManager item index))))
(do
  (java_overload CompositeRTSFormInput "processGameSpecific" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableDestroyableDamageableLayer"))) (or (= java_a2 nil) (java_is java_a2 "RTSPlayerLayerInterface"))) (or (= java_a3 nil) (java_is java_a3 "AllBinaryLayerManager"))) (or (= java_a4 nil) (java_is java_a4 "ABCustomItem"))) (= (type java_a5) "number")))))
(fn CompositeRTSFormInput.processSticky [self associatedRtsLayer rtsPlayerLayerInterface layerManager point]
  (: (. self.rtsFormInputArray 1) "processSticky" associatedRtsLayer rtsPlayerLayerInterface layerManager point))
(do
  (java_overload CompositeRTSFormInput "processSticky" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableDestroyableDamageableLayer"))) (or (= java_a2 nil) (java_is java_a2 "RTSPlayerLayerInterface"))) (or (= java_a3 nil) (java_is java_a3 "AllBinaryLayerManager"))) (or (= java_a4 nil) (java_is java_a4 "GPoint"))))))
(fn CompositeRTSFormInput.processStickyGameSpecific [self associatedRtsLayer rtsPlayerLayerInterface layerManager item index]
  (: (. self.rtsFormInputArray 1) "processStickyGameSpecific" associatedRtsLayer rtsPlayerLayerInterface layerManager item index)
  (values))
(do
  (java_overload CompositeRTSFormInput "processStickyGameSpecific" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableDestroyableDamageableLayer"))) (or (= java_a2 nil) (java_is java_a2 "RTSPlayerLayerInterface"))) (or (= java_a3 nil) (java_is java_a3 "AllBinaryLayerManager"))) (or (= java_a4 nil) (java_is java_a4 "ABCustomItem"))) (= (type java_a5) "number")))))
(fn CompositeRTSFormInput.getSelectedStickyItemIndex [self]
  (: (. self.rtsFormInputArray 1) "getSelectedStickyItemIndex"))
(java_overload CompositeRTSFormInput "getSelectedStickyItemIndex" 0)
(fn CompositeRTSFormInput.isStickyItemSelected [self]
  (: (. self.rtsFormInputArray 1) "isStickyItemSelected"))
(java_overload CompositeRTSFormInput "isStickyItemSelected" 0)
(fn CompositeRTSFormInput.setStickyItemSelected [self stickyItemSelected]
  (: (. self.rtsFormInputArray 1) "setStickyItemSelected" stickyItemSelected)
  (values))
(do
  (java_overload CompositeRTSFormInput "setStickyItemSelected" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn CompositeRTSFormInput.getSelectedStickyItem [self]
  (: (. self.rtsFormInputArray 1) "getSelectedStickyItem"))
(java_overload CompositeRTSFormInput "getSelectedStickyItem" 0)
(fn CompositeRTSFormInput.setSelectedStickyItem [self selectedStickyItem]
  (: (. self.rtsFormInputArray 1) "setSelectedStickyItem" selectedStickyItem)
  (values))
(do
  (java_overload CompositeRTSFormInput "setSelectedStickyItem" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ABCustomItem"))))))
CompositeRTSFormInput

