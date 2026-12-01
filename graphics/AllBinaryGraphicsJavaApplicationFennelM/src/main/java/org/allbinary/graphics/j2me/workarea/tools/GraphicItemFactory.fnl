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
;; package org.allbinary.graphics.j2me.workarea.tools
(var GraphicItemFactory {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory" GraphicItemFactory)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var LOGGING (java_lazy "org.allbinary.log.LOGGING"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var GraphicItemBuilder (java_lazy "org.allbinary.graphics.j2me.workarea.tools.GraphicItemBuilder"))
(var GraphicItemInterface (java_lazy "org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface"))
(var GraphicsItemInterfaceFactoryInterface (java_lazy "org.allbinary.graphics.j2me.workarea.tools.GraphicsItemInterfaceFactoryInterface"))
(var LinesGraphicItem (java_lazy "org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem"))
(var LinesGraphicItemFactory (java_lazy "org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItemFactory"))
(var SelectionToolFactory (java_lazy "org.allbinary.graphics.j2me.workarea.tools.SelectionToolFactory"))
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
(set GraphicItemFactory.__index GraphicItemFactory)
(set GraphicItemFactory.className "GraphicItemFactory")
(set GraphicItemFactory.javaClassName "org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory")
(fn GraphicItemFactory._init_fields [self]
  (if (= self.graphicItems nil)
    (do
      (set self.graphicItems nil)))
  (set self.DEFAULT (SelectionToolFactory.new)))
(fn GraphicItemFactory.getInstance []
  GraphicItemFactory.instance_f)
(set GraphicItemFactory.getInstance__static GraphicItemFactory.getInstance)
(fn GraphicItemFactory._jinit [self]
  (GraphicItemFactory._init_fields self)
  (set self.graphicItems (: (StdUtil.getInstance) "createHashMap"))
  (self.graphicItems:put (LinesGraphicItem.getStaticName) (LinesGraphicItemFactory.new))
  self)
(fn GraphicItemFactory.new [...]
  (var self (setmetatable {} GraphicItemFactory))
  (GraphicItemFactory._jinit self ...)
  self)
(fn GraphicItemFactory.getInstance_j1_1 [self itemName]
  (var graphicsItemInterfaceFactoryInterface (self.graphicItems:get itemName))
  (if (rawequal graphicsItemInterfaceFactoryInterface nil)
    (do
      (set graphicsItemInterfaceFactoryInterface self.DEFAULT)))
  graphicsItemInterfaceFactoryInterface)
(fn GraphicItemFactory.getInstance_j1_2 [self graphicItemNodeList]
  (var numberOfItems (graphicItemNodeList:size))
  (var graphicItemHashMap (: (StdUtil.getInstance) "createHashMap"))
  (if (LOGGING.contains LOGGING.MENUEVENT)
    nil)
  (for [index 0 (- numberOfItems 1)]
    (var graphicItem (GraphicItemBuilder.getInstance (graphicItemNodeList:get index)))
    (graphicItemHashMap:put (graphicItem:getTreeNode) graphicItem))
  graphicItemHashMap)
(fn GraphicItemFactory.getInstance [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:getInstance_j1 ...))
    (do
      (error (.. "No method getInstance takes " (.. count " arguments")))
      (values))))
(set GraphicItemFactory.getInstance__jdispatcher GraphicItemFactory.getInstance)
(fn GraphicItemFactory.getInstance_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (= (type java_a1) "string")))
    (do
      (GraphicItemFactory.getInstance_j1_1 self ...))
    (do
      (GraphicItemFactory.getInstance_j1_2 self ...))))
(set GraphicItemFactory.getInstance__instance GraphicItemFactory.getInstance)
(fn GraphicItemFactory.getInstance [...]
  (if (= (select "#" ...) 0)
    (do
      (GraphicItemFactory.getInstance__static))
    (do
      (GraphicItemFactory.getInstance__instance ...))))
(set GraphicItemFactory.instance_f (GraphicItemFactory.new))
GraphicItemFactory

