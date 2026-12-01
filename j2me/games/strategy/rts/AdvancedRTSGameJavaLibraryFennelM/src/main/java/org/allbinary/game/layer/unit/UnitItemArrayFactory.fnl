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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var UnitItemArrayFactory {})
(tset package.loaded "org.allbinary.game.layer.unit.UnitItemArrayFactory" UnitItemArrayFactory)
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
(set UnitItemArrayFactory.__index UnitItemArrayFactory)
(set UnitItemArrayFactory.className "UnitItemArrayFactory")
(set UnitItemArrayFactory.javaClassName "org.allbinary.game.layer.unit.UnitItemArrayFactory")
(set UnitItemArrayFactory.java_implements " ItemArraySingletonFactoryInterface ")
(set UnitItemArrayFactory.java_interfaces (fn []
      [ItemArraySingletonFactoryInterface]))
(fn UnitItemArrayFactory._init_fields [self]
  (set self.commonSeps (CommonSeps.getInstance))
  (set self.basicColor (. (BasicColorFactory.getInstance) "WHITE"))
  (if (= self.resources nil)
    (do
      (set self.resources nil))))
(fn UnitItemArrayFactory._jinit [self resources]
  (UnitItemArrayFactory._init_fields self)
  (set self.resources resources)
  self)
(fn UnitItemArrayFactory.new [...]
  (var self (setmetatable {} UnitItemArrayFactory))
  (UnitItemArrayFactory._jinit self ...)
  self)
(fn UnitItemArrayFactory.createFlagItem [self flagResources layerInterfaceFactoryInterface]
  (var name flagResources.NAME)
  (var index (- (or (string.find name self.commonSeps.SPACE 1 true) 0) 1))
  (if (>= index 0)
    (do
      (set name (string.sub name (+ index 1)))))
  (self:createNamedFlagItem flagResources name layerInterfaceFactoryInterface))
(fn UnitItemArrayFactory.createNamedFlagItem [self flagResources name layerInterfaceFactoryInterface]
  (var IMAGE_CACHE (GameFeatureImageCacheFactory.getInstance))
  (var image (IMAGE_CACHE:getWithKey flagResources.RESOURCE_ICON))
  (var item (LayerInterfaceFactoryImageItem.new name image ImageItem.LAYOUT_DEFAULT flagResources.NAME self.basicColor [(RTSLayerTextAnimation.new (. (RTSGameStrings.getInstance) "DRAGGABLE") image)] layerInterfaceFactoryInterface))
  item)
(fn UnitItemArrayFactory.getItems [self]
  UnitItemArrayFactory.ITEMS)
(fn UnitItemArrayFactory.getResources [self]
  self.resources)
(fn UnitItemArrayFactory.indexOf [self basicGameResources]
  (var jf_ret_19 false)
  (var jf_val_19 nil)
  (for [index (- (or self.resources.n (length self.resources)) 1) 0 (- 1) &until jf_ret_19]
    (if (rawequal (. self.resources (+ index 1)) basicGameResources)
      (do
        (set jf_ret_19 true) (set jf_val_19 index))))
  (if jf_ret_19 jf_val_19
    (do
    (- 1))))
(set UnitItemArrayFactory.ITEMS (. (CustomItemUtil.getInstance) "CUSTOM_ITEM_ARRAY"))
UnitItemArrayFactory

