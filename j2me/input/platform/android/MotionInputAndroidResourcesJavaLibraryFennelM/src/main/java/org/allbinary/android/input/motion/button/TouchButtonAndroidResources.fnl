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
;; package org.allbinary.android.input.motion.button
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TouchButtonAndroidResources {})
(tset package.loaded "org.allbinary.android.input.motion.button.TouchButtonAndroidResources" TouchButtonAndroidResources)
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
(var AndroidResources (java_lazy "org.allbinary.AndroidResources"))
(var ResourceUtil (java_lazy "org.allbinary.data.resource.ResourceUtil"))
(var Init (require "org.allbinary.init.Init"))
(var CommonButtons (java_lazy "org.allbinary.input.motion.button.CommonButtons"))
(var TouchButtonBlankResource (java_lazy "org.allbinary.input.motion.button.TouchButtonBlankResource"))
(var TouchButtonDownResource (java_lazy "org.allbinary.input.motion.button.TouchButtonDownResource"))
(var TouchButtonGenericActionResource (java_lazy "org.allbinary.input.motion.button.TouchButtonGenericActionResource"))
(var TouchButtonResource (java_lazy "org.allbinary.input.motion.button.TouchButtonResource"))
(var TouchButtonStartResource (java_lazy "org.allbinary.input.motion.button.TouchButtonStartResource"))
(var TouchButtonStrafeLeftResource (java_lazy "org.allbinary.input.motion.button.TouchButtonStrafeLeftResource"))
(var TouchButtonStrafeRightResource (java_lazy "org.allbinary.input.motion.button.TouchButtonStrafeRightResource"))
(var TouchButtonTurnLeftResource (java_lazy "org.allbinary.input.motion.button.TouchButtonTurnLeftResource"))
(var TouchButtonTurnRightResource (java_lazy "org.allbinary.input.motion.button.TouchButtonTurnRightResource"))
(var TouchButtonUpResource (java_lazy "org.allbinary.input.motion.button.TouchButtonUpResource"))
(var OperatingSystemFactory (java_lazy "org.allbinary.logic.system.os.OperatingSystemFactory"))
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
(set TouchButtonAndroidResources.__index TouchButtonAndroidResources)
(set TouchButtonAndroidResources.className "TouchButtonAndroidResources")
(set TouchButtonAndroidResources.javaClassName "org.allbinary.android.input.motion.button.TouchButtonAndroidResources")
(setmetatable TouchButtonAndroidResources {"__index" Init})
(fn TouchButtonAndroidResources._jinit [self]
  (java_super_init Init self)
  self)
(fn TouchButtonAndroidResources.new []
  (TouchButtonAndroidResources._jinit (setmetatable {} TouchButtonAndroidResources)))
(fn TouchButtonAndroidResources.init [self]
  (var resourceUtil (ResourceUtil.getInstance))
  (var androidResources (AndroidResources.getInstance))
  (var RESOURCE_STRING_ARRAY [(TouchButtonBlankResource.getInstance) (TouchButtonGenericActionResource.getInstance) (TouchButtonStartResource.getInstance) (TouchButtonUpResource.getInstance) (TouchButtonDownResource.getInstance) (TouchButtonTurnLeftResource.getInstance) (TouchButtonTurnRightResource.getInstance) (TouchButtonStrafeLeftResource.getInstance) (TouchButtonStrafeRightResource.getInstance)])
  (var RESOURCE_ARRAY (java_typed_array "I" (java_new_array 0 (or RESOURCE_STRING_ARRAY.n (length RESOURCE_STRING_ARRAY)))))
  (if (rawequal (. (CommonButtons.getInstance) "STANDARD_BUTTON_SIZE") 128)
    (do
      (tset RESOURCE_ARRAY 1 androidResources.raw.touch_button_128_by_128)
      (tset RESOURCE_ARRAY 2 androidResources.raw.touch_button_generic_action_128_by_128)
      (tset RESOURCE_ARRAY 3 androidResources.raw.touch_button_start_128_by_128)
      (tset RESOURCE_ARRAY 4 androidResources.raw.touch_button_up_arrow_128_by_128)
      (tset RESOURCE_ARRAY 5 androidResources.raw.touch_button_down_arrow_128_by_128)
      (tset RESOURCE_ARRAY 6 androidResources.raw.touch_button_turn_left_arrow_128_by_128)
      (tset RESOURCE_ARRAY 7 androidResources.raw.touch_button_turn_right_arrow_128_by_128)
      (tset RESOURCE_ARRAY 8 androidResources.raw.touch_button_strafe_left_arrow_128_by_128)
      (tset RESOURCE_ARRAY 9 androidResources.raw.touch_button_strafe_right_arrow_128_by_128)
      (if (: (: (OperatingSystemFactory.getInstance) "getOperatingSystemInstance") "isOverScan")
        (do
          (resourceUtil:addResource (. (. RESOURCE_STRING_ARRAY 3) "HINT") (tostring androidResources.raw.ouya_o)))))
    (do
      (tset RESOURCE_ARRAY 1 androidResources.raw.touch_button_64_by_64)
      (tset RESOURCE_ARRAY 2 androidResources.raw.touch_button_generic_action_64_by_64)
      (tset RESOURCE_ARRAY 3 androidResources.raw.touch_button_start_64_by_64)
      (tset RESOURCE_ARRAY 4 androidResources.raw.touch_button_up_arrow_64_by_64)
      (tset RESOURCE_ARRAY 5 androidResources.raw.touch_button_down_arrow_64_by_64)
      (tset RESOURCE_ARRAY 6 androidResources.raw.touch_button_turn_left_arrow_64_by_64)
      (tset RESOURCE_ARRAY 7 androidResources.raw.touch_button_turn_right_arrow_64_by_64)
      (tset RESOURCE_ARRAY 8 androidResources.raw.touch_button_strafe_left_arrow_64_by_64)
      (tset RESOURCE_ARRAY 9 androidResources.raw.touch_button_strafe_right_arrow_64_by_64)))
  (for [index 0 (- (or RESOURCE_ARRAY.n (length RESOURCE_ARRAY)) 1)]
    (resourceUtil:addResource (. (. RESOURCE_STRING_ARRAY (+ index 1)) "RESOURCE") (tostring (. RESOURCE_ARRAY (+ index 1))))))
(java_overload TouchButtonAndroidResources "init" 0)
TouchButtonAndroidResources

