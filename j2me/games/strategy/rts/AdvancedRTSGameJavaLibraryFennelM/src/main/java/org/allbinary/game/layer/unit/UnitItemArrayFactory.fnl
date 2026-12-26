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
;; package org.allbinary.game.layer.unit
(var UnitItemArrayFactory {})
(tset package.loaded "org.allbinary.game.layer.unit.UnitItemArrayFactory" UnitItemArrayFactory)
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
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var ImageItem (java_lazy "javax.microedition.lcdui.ImageItem"))
(var RTSGameStrings (java_lazy "org.allbinary.game.layer.RTSGameStrings"))
(var LayerInterfaceFactoryImageItem (java_lazy "org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem"))
(var RTSLayerTextAnimation (java_lazy "org.allbinary.game.layer.item.RTSLayerTextAnimation"))
(var BasicGameResources (java_lazy "org.allbinary.game.layer.resources.BasicGameResources"))
(var FlagGameResources (java_lazy "org.allbinary.game.layer.waypoint.FlagGameResources"))
(var ABCustomItem (java_lazy "org.allbinary.graphics.form.item.ABCustomItem"))
(var GameFeatureImageCacheFactory (java_lazy "org.allbinary.image.GameFeatureImageCacheFactory"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var CustomItemUtil (java_lazy "org.allbinary.graphics.form.item.CustomItemUtil"))
(var ItemArraySingletonFactoryInterface (java_lazy "org.allbinary.graphics.form.item.ItemArraySingletonFactoryInterface"))
(var ImageCache (java_lazy "org.allbinary.image.ImageCache"))
(var LayerInterfaceFactoryInterface (java_lazy "org.allbinary.layer.LayerInterfaceFactoryInterface"))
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
(set UnitItemArrayFactory.__index UnitItemArrayFactory)
(set UnitItemArrayFactory.className "UnitItemArrayFactory")
(set UnitItemArrayFactory.javaClassName "org.allbinary.game.layer.unit.UnitItemArrayFactory")
(set UnitItemArrayFactory.java_implements " ItemArraySingletonFactoryInterface ")
(do
  (set UnitItemArrayFactory.java_interfaces (fn []
      [ItemArraySingletonFactoryInterface])))
(fn UnitItemArrayFactory._init_fields [self]
  (set self.commonSeps_pUnitItemArrayFactory (CommonSeps.getInstance))
  (set self.basicColor_pUnitItemArrayFactory (. (BasicColorFactory.getInstance) "WHITE"))
  (if (= self.resources_pUnitItemArrayFactory nil)
    (do
      (set self.resources_pUnitItemArrayFactory nil))))
(fn UnitItemArrayFactory._jinit [self resources]
  (UnitItemArrayFactory._init_fields self)
  (set self.resources_pUnitItemArrayFactory resources)
  self)
(fn UnitItemArrayFactory.new [...]
  (var self (setmetatable {} UnitItemArrayFactory))
  (UnitItemArrayFactory._jinit self ...)
  self)
(fn UnitItemArrayFactory.createFlagItem [self flagResources layerInterfaceFactoryInterface]
  (var name flagResources.NAME)
  (var index (- (or (string.find name self.commonSeps_pUnitItemArrayFactory.SPACE 1 true) 0) 1))
  (if (>= index 0)
    (do
      (set name (string.sub name (+ index 1)))))
  (self:createNamedFlagItem flagResources name layerInterfaceFactoryInterface))
(fn UnitItemArrayFactory.createNamedFlagItem [self flagResources name layerInterfaceFactoryInterface]
  (var IMAGE_CACHE (GameFeatureImageCacheFactory.getInstance))
  (var image (IMAGE_CACHE:getWithKey flagResources.RESOURCE_ICON))
  (var item (LayerInterfaceFactoryImageItem.new name image ImageItem.LAYOUT_DEFAULT flagResources.NAME self.basicColor_pUnitItemArrayFactory [(RTSLayerTextAnimation.new (. (RTSGameStrings.getInstance) "DRAGGABLE") image)] layerInterfaceFactoryInterface))
  item)
(fn UnitItemArrayFactory.getItems [self]
  UnitItemArrayFactory.ITEMS)
(fn UnitItemArrayFactory.getResources [self]
  self.resources_pUnitItemArrayFactory)
(fn UnitItemArrayFactory.indexOf [self basicGameResources]
  (var jf_ret_28 false)
  (var jf_val_28 nil)
  (for [index (- (or self.resources_pUnitItemArrayFactory.n (length self.resources_pUnitItemArrayFactory)) 1) 0 (- 1) &until jf_ret_28]
    (if (rawequal (. self.resources_pUnitItemArrayFactory (+ index 1)) basicGameResources)
      (do
        (set jf_ret_28 true) (set jf_val_28 index))))
  (if jf_ret_28 jf_val_28
    (do
    (- 1))))
(set UnitItemArrayFactory.ITEMS (. (CustomItemUtil.getInstance) "CUSTOM_ITEM_ARRAY"))
UnitItemArrayFactory

