;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2003 AllBinary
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
(var RTSFormInput {})
(tset package.loaded "org.allbinary.game.input.form.RTSFormInput" RTSFormInput)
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
(var GroupCommonFactory (java_lazy "org.allbinary.game.identification.GroupCommonFactory"))
(var RTSLayer (java_lazy "org.allbinary.game.layer.RTSLayer"))
(var RTSPlayerLayerInterface (java_lazy "org.allbinary.game.layer.RTSPlayerLayerInterface"))
(var LayerInterfaceFactoryImageItem (java_lazy "org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem"))
(var ABCustomItem (java_lazy "org.allbinary.graphics.form.item.ABCustomItem"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var DirectionFactory (java_lazy "org.allbinary.direction.DirectionFactory"))
(var Group (java_lazy "org.allbinary.game.identification.Group"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var CollidableDestroyableDamageableLayer (java_lazy "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var ScrollSelectionForm (java_lazy "org.allbinary.graphics.form.ScrollSelectionForm"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var LayerInterfaceFactoryInterface (java_lazy "org.allbinary.layer.LayerInterfaceFactoryInterface"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var SimpleGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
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
(set RTSFormInput.__index RTSFormInput)
(set RTSFormInput.className "RTSFormInput")
(set RTSFormInput.javaClassName "org.allbinary.game.input.form.RTSFormInput")
(fn RTSFormInput._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.groupCommonFactory_pRTSFormInput (GroupCommonFactory.getInstance))
  (set self.hashtable_pRTSFormInput (: (StdUtil.getInstance) "createHashtable"))
  (set self.newUnconstructedRTSLayerInterfaceArray (java_new_array nil 7))
  (if (= self.groupInterfaceArray nil)
    (do
      (set self.groupInterfaceArray nil)))
  (set self.selectedGeographicCellPosition_pRTSFormInput SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  (if (= self.stickyItemSelected_pRTSFormInput nil)
    (do
      (set self.stickyItemSelected_pRTSFormInput false)))
  (if (= self.selectedStickyItemIndex_pRTSFormInput nil)
    (do
      (set self.selectedStickyItemIndex_pRTSFormInput 0)))
  (set self.selectedStickyItem_pRTSFormInput (ABCustomItem.getNullInstance)))
(fn RTSFormInput._jinit [self groupInterfaceArray]
  (RTSFormInput._init_fields self)
  (var size (or self.newUnconstructedRTSLayerInterfaceArray.n (length self.newUnconstructedRTSLayerInterfaceArray)))
  (for [index 0 (- size 1)]
    (tset self.newUnconstructedRTSLayerInterfaceArray (+ index 1) (CollidableDestroyableDamageableLayer.getNullInstance)))
  (set self.groupInterfaceArray groupInterfaceArray)
  (self.hashtable_pRTSFormInput:put (. (DirectionFactory.getInstance) "NAME") (. (DirectionFactory.getInstance) "DOWN"))
  (if (not (rawequal groupInterfaceArray nil))
    (do
      (self.hashtable_pRTSFormInput:put self.groupCommonFactory_pRTSFormInput.ID groupInterfaceArray)))
  self)
(fn RTSFormInput.new [...]
  (var self (setmetatable {} RTSFormInput))
  (RTSFormInput._jinit self ...)
  self)
(fn RTSFormInput.setAllBinaryGameLayerManager [self allBinaryGameLayerManager] nil)
(fn RTSFormInput.processAtPoint [self associatedRtsLayer rtsPlayerLayerInterface layerManager point]
  (var index (self:getIndexAt rtsPlayerLayerInterface point))
  (if (< index 0)
    (do
      (values))
    (do
      (var scrollSelectionForm (rtsPlayerLayerInterface:getCurrentScrollSelectionForm))
      (var item (scrollSelectionForm:get index))
      (if (rawequal item nil)
        (do
          (values))
        (do
          (self:processGameSpecific associatedRtsLayer rtsPlayerLayerInterface layerManager item index)
          (values))))))
(fn RTSFormInput.process [self layerManager]
  (self:setAllBinaryGameLayerManager layerManager)
  (values))
(fn RTSFormInput.processGameSpecific [self associatedRtsLayer rtsPlayerLayerInterface layerManager item index] nil)
(fn RTSFormInput.processSticky [self associatedRtsLayer rtsPlayerLayerInterface layerManager point]
  (var index (self:getIndexAt rtsPlayerLayerInterface point))
  (if (< index 0)
    (do
      false)
    (do
      (var scrollSelectionForm (rtsPlayerLayerInterface:getCurrentScrollSelectionForm))
      (var item (scrollSelectionForm:get index))
      (if (rawequal item nil)
        (do
          false)
        (do
          (self:processStickyGameSpecific associatedRtsLayer rtsPlayerLayerInterface layerManager item index)
          true)))))
(fn RTSFormInput.processStickyGameSpecific [self associatedRtsLayer rtsPlayerLayerInterface layerManager item index] nil)
(fn RTSFormInput.getItemAt [self rtsPlayerLayerInterface point]
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Point: ") "append" (: (StringUtil.getInstance) "toString" point))) self "getItemAt")
  (var scrollSelectionForm (rtsPlayerLayerInterface:getCurrentScrollSelectionForm))
  (scrollSelectionForm:getSelectedItem point))
(fn RTSFormInput.getIndexAt [self rtsPlayerLayerInterface point]
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Point: ") "append" (: (StringUtil.getInstance) "toString" point))) self "getItemAt")
  (var scrollSelectionForm (rtsPlayerLayerInterface:getCurrentScrollSelectionForm))
  (scrollSelectionForm:getSelectedIndexForPoint point))
(fn RTSFormInput.getInstance [self layerManager aItem geographicMapCellPosition]
  (var item aItem)
  (var layerInterfaceFactoryInterface (item:getLayerInterfaceFactoryInterface))
  (var cellPoint (geographicMapCellPosition:getPoint))
  (if (not (rawequal layerInterfaceFactoryInterface nil))
    (do
      (self.hashtable_pRTSFormInput:put AllBinaryGameLayerManager.ID layerManager)
      (layerInterfaceFactoryInterface:getNextInstance (self:getHashtable) (cellPoint:getX) (cellPoint:getY) (cellPoint:getZ)))
    (do
      (CollidableDestroyableDamageableLayer.getNullInstance))))
(fn RTSFormInput.getSelectedGeographicCellPosition [self]
  self.selectedGeographicCellPosition_pRTSFormInput)
(fn RTSFormInput.setSelectedGeographicCellPosition [self selectedGeographicCellPosition]
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Selected GeographicMapCellPosition: ") "append" ((. (require "allbinary_java") "to_string") selectedGeographicCellPosition))) self "setSelectedGeographicCellPosition")
  (set self.selectedGeographicCellPosition_pRTSFormInput selectedGeographicCellPosition))
(fn RTSFormInput.isStickyItemSelected [self]
  self.stickyItemSelected_pRTSFormInput)
(fn RTSFormInput.setStickyItemSelected [self stickyItemSelected]
  (set self.stickyItemSelected_pRTSFormInput stickyItemSelected))
(fn RTSFormInput.getSelectedStickyItem [self]
  self.selectedStickyItem_pRTSFormInput)
(fn RTSFormInput.setSelectedStickyItem [self selectedStickyItem]
  (set self.selectedStickyItem_pRTSFormInput selectedStickyItem))
(fn RTSFormInput.getSelectedStickyItemIndex [self]
  self.selectedStickyItemIndex_pRTSFormInput)
(fn RTSFormInput.setSelectedStickyItemIndex [self selectedStickyItemIndex]
  (set self.selectedStickyItemIndex_pRTSFormInput selectedStickyItemIndex))
(fn RTSFormInput.getHashtable [self]
  self.hashtable_pRTSFormInput)
RTSFormInput

