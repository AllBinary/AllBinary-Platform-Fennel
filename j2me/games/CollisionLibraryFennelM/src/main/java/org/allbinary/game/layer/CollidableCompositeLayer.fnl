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
;; package org.allbinary.game.layer
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CollidableCompositeLayer {})
(tset package.loaded "org.allbinary.game.layer.CollidableCompositeLayer" CollidableCompositeLayer)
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
(var ArtificialIntelligence (java_lazy "org.allbinary.ai.ArtificialIntelligence"))
(var ArtificialIntelligenceInterface (java_lazy "org.allbinary.ai.ArtificialIntelligenceInterface"))
(var CollidableBaseBehavior (java_lazy "org.allbinary.game.collision.CollidableBaseBehavior"))
(var CollidableBaseBehaviorFactory (java_lazy "org.allbinary.game.collision.CollidableBaseBehaviorFactory"))
(var CollidableInterfaceCompositeInterface (java_lazy "org.allbinary.game.collision.CollidableInterfaceCompositeInterface"))
(var CollidableNeverCollideBehaviorFactory (java_lazy "org.allbinary.game.collision.CollidableNeverCollideBehaviorFactory"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var RectangleFactory (java_lazy "org.allbinary.graphics.RectangleFactory"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var ViewPositionBase (java_lazy "org.allbinary.view.ViewPositionBase"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var AllBinaryGameLayer (require "org.allbinary.game.layer.AllBinaryGameLayer"))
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
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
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
(set CollidableCompositeLayer.__index CollidableCompositeLayer)
(set CollidableCompositeLayer.className "CollidableCompositeLayer")
(set CollidableCompositeLayer.javaClassName "org.allbinary.game.layer.CollidableCompositeLayer")
(setmetatable CollidableCompositeLayer {"__index" AllBinaryGameLayer})
(set CollidableCompositeLayer.java_implements " CollidableInterfaceCompositeInterface ")
(do
  (set CollidableCompositeLayer.java_interfaces (fn []
      [CollidableInterfaceCompositeInterface])))
(fn CollidableCompositeLayer._init_fields [self]
  (set self.collidableInferface (: (CollidableNeverCollideBehaviorFactory.getInstance) "createBehavior")))
(fn CollidableCompositeLayer.getNullInstance []
  (if (rawequal CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER (CollidableCompositeLayer.new (. (StringUtil.getInstance) "EMPTY_STRING") RectangleFactory.SINGLETON ViewPositionBase.NULL_VIEW_POSITION (CollidableNeverCollideBehaviorFactory.getInstance)))))
  CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER)
(fn CollidableCompositeLayer._jinit [self name layerInfo viewPosition collidableBaseBehaviorFactory]
  (java_super_init AllBinaryGameLayer self name layerInfo viewPosition)
  (CollidableCompositeLayer._init_fields self)
  (if (not (rawequal collidableBaseBehaviorFactory (CollidableNeverCollideBehaviorFactory.getInstance)))
    (do
      (self:setCollidableInferface (collidableBaseBehaviorFactory:createBehavior))))
  self)
(fn CollidableCompositeLayer.new [...]
  (var self (setmetatable {} CollidableCompositeLayer))
  (CollidableCompositeLayer._jinit self ...)
  self)
(fn CollidableCompositeLayer.getArtificialIntelligenceInterface [self]
  (ForcedLogUtil.log self.commonStrings.NOT_IMPLEMENTED self)
  (ArtificialIntelligence.getInstance))
(java_overload CollidableCompositeLayer "getArtificialIntelligenceInterface" 0)
(fn CollidableCompositeLayer.getCollidableInferface [self]
  self.collidableInferface)
(java_overload CollidableCompositeLayer "getCollidableInferface" 0)
(fn CollidableCompositeLayer.setCollidableInferface [self collidableInferface]
  (set self.collidableInferface collidableInferface))
(do
  (java_overload CollidableCompositeLayer "setCollidableInferface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CollidableBaseBehavior"))))))
(fn CollidableCompositeLayer.implmentsCollidableInterface [self]
  true)
(java_overload CollidableCompositeLayer "implmentsCollidableInterface" 0)
(fn CollidableCompositeLayer.toStringAppend [self stringBuffer]
  (var commonSeps (CommonSeps.getInstance))
  ((java_super AllBinaryGameLayer "toStringAppend" 1) self stringBuffer)
  (stringBuffer:append commonSeps.NEW_LINE)
  (stringBuffer:append (tostring (self:getCollidableInferface)))
  (values))
(do
  (java_overload CollidableCompositeLayer "toStringAppend" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "StringMaker"))))))
(fn CollidableCompositeLayer.toString [self]
  (var stringBuffer (StringMaker.new))
  (self:toStringAppend stringBuffer)
  (tostring stringBuffer))
(java_overload CollidableCompositeLayer "toString" 0)
(do
  (set CollidableCompositeLayer.__tostring (fn [self]
      (self:toString))))
(set CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER (. (NullUtil.getInstance) "NULL_OBJECT"))
CollidableCompositeLayer

