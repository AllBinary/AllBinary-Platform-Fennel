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
;; package org.allbinary.game.resource
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ResourceLoadingLevelFactory {})
(tset package.loaded "org.allbinary.game.resource.ResourceLoadingLevelFactory" ResourceLoadingLevelFactory)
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
(var ResourceLoadingLevel (java_lazy "org.allbinary.game.resource.ResourceLoadingLevel"))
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
(set ResourceLoadingLevelFactory.__index ResourceLoadingLevelFactory)
(set ResourceLoadingLevelFactory.className "ResourceLoadingLevelFactory")
(set ResourceLoadingLevelFactory.javaClassName "org.allbinary.game.resource.ResourceLoadingLevelFactory")
(fn ResourceLoadingLevelFactory._init_fields [self]
  (set self.LOAD_EARLY (ResourceLoadingLevel.new "Load Early" (. (require "java.lang.Integer") "MAX_VALUE")))
  (set self.LOAD_TOUCH (ResourceLoadingLevel.new "Load Touch" (- (. (require "java.lang.Integer") "MAX_VALUE") 1)))
  (set self.LOAD_GAME (ResourceLoadingLevel.new "Load Game" (- (. (require "java.lang.Integer") "MAX_VALUE") 2)))
  (set self.LEVEL (ResourceLoadingLevel.new "Level" (- (. (require "java.lang.Integer") "MAX_VALUE") 99)))
  (set self.MAX_LEVEL (ResourceLoadingLevel.new "Max Level" (- (. (require "java.lang.Integer") "MAX_VALUE") 100)))
  (set self.LOAD_ALL (ResourceLoadingLevel.new "Load All" (- 1)))
  (set self.RESOURCE_LOADING_LEVEL_ARRAY [self.LOAD_ALL self.MAX_LEVEL self.LEVEL self.LOAD_GAME self.LOAD_TOUCH self.LOAD_EARLY]))
(fn ResourceLoadingLevelFactory._jinit [self]
  (ResourceLoadingLevelFactory._init_fields self)
  self)
(fn ResourceLoadingLevelFactory.new []
  (ResourceLoadingLevelFactory._jinit (setmetatable {} ResourceLoadingLevelFactory)))
(fn ResourceLoadingLevelFactory.getInstance []
  ResourceLoadingLevelFactory.instance_f)
(fn ResourceLoadingLevelFactory.getLevelString [self level]
  (var jf_ret_12 false)
  (var jf_pack_12 nil)
  (for [index 0 (- (or self.RESOURCE_LOADING_LEVEL_ARRAY.n (length self.RESOURCE_LOADING_LEVEL_ARRAY)) 1) &until jf_ret_12]
    (if (rawequal level (: (. self.RESOURCE_LOADING_LEVEL_ARRAY (+ index 1)) "getLevel"))
      (do
        (set jf_ret_12 true) (set jf_pack_12 (table.pack (: (. self.RESOURCE_LOADING_LEVEL_ARRAY (+ index 1)) "getName"))))))
  (if jf_ret_12 (if jf_pack_12 (table.unpack jf_pack_12 1 jf_pack_12.n))
    (do
    (tostring level))))
(set ResourceLoadingLevelFactory.instance_f (ResourceLoadingLevelFactory.new))
ResourceLoadingLevelFactory

