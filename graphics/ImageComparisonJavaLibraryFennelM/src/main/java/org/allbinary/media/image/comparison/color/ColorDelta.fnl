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
;; package org.allbinary.media.image.comparison.color
(var ColorDelta {})
(tset package.loaded "org.allbinary.media.image.comparison.color.ColorDelta" ColorDelta)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CacheableInterface (java_lazy "org.allbinary.logic.util.cache.CacheableInterface"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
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
(set ColorDelta.__index ColorDelta)
(set ColorDelta.className "ColorDelta")
(set ColorDelta.javaClassName "org.allbinary.media.image.comparison.color.ColorDelta")
(set ColorDelta.java_implements " CacheableInterface ")
(do
  (set ColorDelta.java_interfaces (fn []
      [CacheableInterface])))
(fn ColorDelta._init_fields [self]
  (if (= self.rgb1 nil)
    (do
      (set self.rgb1 0)))
  (if (= self.rgb2 nil)
    (do
      (set self.rgb2 0)))
  (if (= self.key nil)
    (do
      (set self.key nil))))
(fn ColorDelta._jinit [self rgb1 rgb2]
  (ColorDelta._init_fields self)
  (self:setRgb1 rgb1)
  (self:setRgb2 rgb2)
  (set self.key (ColorDelta.getKey rgb1 rgb2))
  self)
(fn ColorDelta.new [...]
  (var self (setmetatable {} ColorDelta))
  (ColorDelta._jinit self ...)
  self)
(fn ColorDelta.getKey [self]
  self.key)
(fn ColorDelta.getKey [rgb1 rgb2]
  (tostring (: (: (: (StringMaker.new) "append" (tostring rgb1)) "append" (. (CommonSeps.getInstance) "UNDERSCORE")) "append" (tostring rgb2))))
(fn ColorDelta.getRgb1 [self]
  self.rgb1)
(fn ColorDelta.setRgb1 [self rgb1]
  (set self.rgb1 rgb1))
(fn ColorDelta.getRgb2 [self]
  self.rgb2)
(fn ColorDelta.setRgb2 [self rgb2]
  (set self.rgb2 rgb2))
(fn ColorDelta.toString [self]
  (tostring (: (: (: (: (: (: (StringMaker.new) "append" "ColorDelta: ") "append" (: (StringUtil.getInstance) "toString" (self:getKey))) "append" " RGB1: ") "appendint" (self:getRgb1)) "append" " RGB2: ") "appendint" (self:getRgb2))))
(do
  (set ColorDelta.__tostring (fn [self]
      (self:toString))))
ColorDelta

