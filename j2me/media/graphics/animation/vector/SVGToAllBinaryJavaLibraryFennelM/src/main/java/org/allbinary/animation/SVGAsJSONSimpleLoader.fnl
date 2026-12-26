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
;; package org.allbinary.animation
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var SVGAsJSONSimpleLoader {})
(tset package.loaded "org.allbinary.animation.SVGAsJSONSimpleLoader" SVGAsJSONSimpleLoader)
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
(var GraphicsStrings (java_lazy "org.allbinary.graphics.GraphicsStrings"))
(var PrimitiveIntUtil (java_lazy "org.allbinary.logic.math.PrimitiveIntUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var PositionStrings (java_lazy "org.allbinary.math.PositionStrings"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var JSONArray (java_lazy "org.json.me.JSONArray"))
(var JSONException (java_lazy "org.json.me.JSONException"))
(var JSONObject (java_lazy "org.json.me.JSONObject"))
(var ShapeType (java_lazy "org.allbinary.animation.ShapeType"))
(var ShapeTypeFactory (java_lazy "org.allbinary.animation.ShapeTypeFactory"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(fn java_instanceof_interface [interface wanted depth]
  (var jf_ret_15 false)
  (var jf_val_15 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (= interface wanted)
    (do
      true)
    (do
      (if (or (not= (type interface) "table") (> depth 32))
        (do
          false)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_15]
                (if (java_instanceof_interface each_jf wanted (+ depth 1))
                  (do
                    (set jf_ret_15 true) (set jf_val_15 true))))))
          (if jf_ret_15 jf_val_15
            (do
            false)))))))
(fn java_instanceof [object class]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_17) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_17 true) (set jf_val_17 true)))
    (when (not jf_ret_17)
      (var interfaces (rawget metatable "java_interfaces"))
      (if (not= interfaces nil)
        (do
          (each [_ each_jf (pairs (interfaces)) &until jf_ret_17]
            (if (java_instanceof_interface each_jf class 0)
              (do
                (set jf_ret_17 true) (set jf_val_17 true))))))
      (when (not jf_ret_17)
        (var parent (getmetatable metatable))
        (set metatable (and parent (java_real parent.__index))))))
  (if jf_ret_17 jf_val_17
    (do
    false)))
(fn java_is_interface [interface name depth]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_20]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_20 true) (set jf_val_20 true))))))
          (if jf_ret_20 jf_val_20
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (var class class)
  (while (and (not jf_ret_22) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_22 true) (set jf_val_22 true)))
    (when (not jf_ret_22)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_22 true) (set jf_val_22 true)))
      (when (not jf_ret_22)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_22]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_22 true) (set jf_val_22 true))))))
        (when (not jf_ret_22)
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
  (if jf_ret_22 jf_val_22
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
(fn java_round_i [value]
  (var value value)
  (set value (+ value 0.5))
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
              (bor (// value 1) 0))))))))
(fn java_round_l [value]
  (var value value)
  (set value (+ value 0.5))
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
              (bor (// value 1) 0))))))))
(set SVGAsJSONSimpleLoader.__index SVGAsJSONSimpleLoader)
(set SVGAsJSONSimpleLoader.className "SVGAsJSONSimpleLoader")
(set SVGAsJSONSimpleLoader.javaClassName "org.allbinary.animation.SVGAsJSONSimpleLoader")
(fn SVGAsJSONSimpleLoader._init_fields [self]
  (set self.graphicsStrings_pSVGAsJSONSimpleLoader (GraphicsStrings.getInstance))
  (set self.shapeTypeFactory_pSVGAsJSONSimpleLoader (ShapeTypeFactory.getInstance))
  (set self.KEY_SVG_pSVGAsJSONSimpleLoader "svg")
  (set self.KEY_X1_pSVGAsJSONSimpleLoader "x1")
  (set self.KEY_Y1_pSVGAsJSONSimpleLoader "y1")
  (set self.KEY_X2_pSVGAsJSONSimpleLoader "x2")
  (set self.KEY_Y2_pSVGAsJSONSimpleLoader "y2")
  (set self.KEY_CX_pSVGAsJSONSimpleLoader "cx")
  (set self.KEY_CY_pSVGAsJSONSimpleLoader "cy")
  (set self.KEY_R_pSVGAsJSONSimpleLoader "r")
  (set self.KEY_X_pSVGAsJSONSimpleLoader (. (PositionStrings.getInstance) "X"))
  (set self.KEY_Y_pSVGAsJSONSimpleLoader (. (PositionStrings.getInstance) "Y"))
  (set self.ERROR_PARSE_SVG_JSON_pSVGAsJSONSimpleLoader "Unable to parse SVG JSON")
  (set self.ERROR_MISSING_KEY_PREFIX_pSVGAsJSONSimpleLoader "Missing key: ")
  (set self.ERROR_INVALID_NUMBER_PREFIX_pSVGAsJSONSimpleLoader "Invalid number for key: ")
  (set self.ERROR_EXPECTED_OBJECT_PREFIX_pSVGAsJSONSimpleLoader "Expected object for: ")
  (set self.EMPTY_POINTS_pSVGAsJSONSimpleLoader (PrimitiveIntUtil.getTwoDimensionalArrayInstance))
  (set self.SHAPE_SEPARATOR_pSVGAsJSONSimpleLoader {"jt" "I" 1 1000 2 1000})
  (set self.CIRCLE_SEGMENTS_pSVGAsJSONSimpleLoader 16))
(fn SVGAsJSONSimpleLoader._jinit [self]
  (SVGAsJSONSimpleLoader._init_fields self)
  self)
(fn SVGAsJSONSimpleLoader.new []
  (SVGAsJSONSimpleLoader._jinit (setmetatable {} SVGAsJSONSimpleLoader)))
(fn SVGAsJSONSimpleLoader.getInstance []
  SVGAsJSONSimpleLoader.instance_f)
(fn SVGAsJSONSimpleLoader.load [self svgAsJson]
  (if (rawequal svgAsJson nil)
    (do
      self.EMPTY_POINTS_pSVGAsJSONSimpleLoader)
    (do
      (var (try_ok try_error try_value) (pcall (fn []
      (var root (JSONObject.new svgAsJson))
      (var svgValue (root:opt self.KEY_SVG_pSVGAsJSONSimpleLoader))
      (var svg ((fn []
      (if (rawequal svgValue nil)
        (do
          root)
        (do
          (self:asObject svgValue self.KEY_SVG_pSVGAsJSONSimpleLoader))))))
      (var pointVector (BasicArrayListD.new))
      (var objectArray (svg:keysAsArray))
      (var size (or objectArray.n (length objectArray)))
      (for [index 0 (- size 1)]
        (var key (. objectArray (+ index 1)))
        (var value (svg:opt key))
        (if (= self.shapeTypeFactory_pSVGAsJSONSimpleLoader.KEY_LINE key)
          (do
            (self:addShapes pointVector value self.shapeTypeFactory_pSVGAsJSONSimpleLoader.LINE)) ((. (require "allbinary_java") "equals") self.shapeTypeFactory_pSVGAsJSONSimpleLoader key)
          (do
            (self:addShapes pointVector value self.shapeTypeFactory_pSVGAsJSONSimpleLoader.CIRCLE)) (or (= self.shapeTypeFactory_pSVGAsJSONSimpleLoader.KEY_RECT key) (= self.shapeTypeFactory_pSVGAsJSONSimpleLoader.KEY_RECTANGLE key))
          (do
            (self:addShapes pointVector value self.shapeTypeFactory_pSVGAsJSONSimpleLoader.RECTANGLE))))
      (do
        (values "__jreturn" (self:toPoints pointVector))))))
      (if (not try_ok)
        (do
          (set try_error ((. (require "allbinary_java") "throwable") try_error))
          (if ((. (require "allbinary_java") "catches") try_error "JSONException")
            (do
              (set try_ok true)
              (var e try_error)
              (error ((. (require "java.lang.IllegalArgumentException") "new") self.ERROR_PARSE_SVG_JSON_pSVGAsJSONSimpleLoader e) 0)))))
      (if (not try_ok)
        (do
          (error try_error 0)))
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn SVGAsJSONSimpleLoader.addShapes [self pointVector value shapeType]
  (if (java_instanceof value JSONArray)
    (do
      (var array value)
      (var size (: array "length"))
      (for [index 0 (- size 1)]
        (self:addShape pointVector (array:opt index) shapeType)))
    (do
      (self:addShape pointVector value shapeType))))
(fn SVGAsJSONSimpleLoader.addShape [self pointVector value shapeType]
  (var shape (self:asObject value (shapeType:getName)))
  (if (rawequal shapeType self.shapeTypeFactory_pSVGAsJSONSimpleLoader.LINE)
    (do
      (self:addLine pointVector shape)) (rawequal shapeType self.shapeTypeFactory_pSVGAsJSONSimpleLoader.CIRCLE)
    (do
      (self:addCircle pointVector shape))
    (do
      (self:addRectangle pointVector shape))))
(fn SVGAsJSONSimpleLoader.addLine [self pointVector line]
  (self:addPoint pointVector (self:readInt line self.KEY_X1_pSVGAsJSONSimpleLoader) (self:readInt line self.KEY_Y1_pSVGAsJSONSimpleLoader))
  (self:addPoint pointVector (self:readInt line self.KEY_X2_pSVGAsJSONSimpleLoader) (self:readInt line self.KEY_Y2_pSVGAsJSONSimpleLoader))
  (self:addSeparator pointVector)
  (values))
(fn SVGAsJSONSimpleLoader.addCircle [self pointVector circle]
  (var cx (self:readInt circle self.KEY_CX_pSVGAsJSONSimpleLoader))
  (var cy (self:readInt circle self.KEY_CY_pSVGAsJSONSimpleLoader))
  (var radius (self:readInt circle self.KEY_R_pSVGAsJSONSimpleLoader))
  (for [index 0 self.CIRCLE_SEGMENTS_pSVGAsJSONSimpleLoader]
    (var angle (+ (java_div (* (* (. (require "java.lang.Math") "PI") 2.0) index) self.CIRCLE_SEGMENTS_pSVGAsJSONSimpleLoader) 0.0))
    (var x (- (band (+ (pick-values 1 (java_round_l (+ (+ cx 0.0) (* (math.cos angle) (+ radius 0.0))))) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (var y (- (band (+ (pick-values 1 (java_round_l (+ (+ cy 0.0) (* (math.sin angle) (+ radius 0.0))))) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (self:addPoint pointVector x y))
  (self:addSeparator pointVector)
  (values))
(fn SVGAsJSONSimpleLoader.addRectangle [self pointVector rectangle]
  (var x (self:readInt rectangle self.KEY_X_pSVGAsJSONSimpleLoader 0))
  (var y (self:readInt rectangle self.KEY_Y_pSVGAsJSONSimpleLoader 0))
  (var width (self:readInt rectangle self.graphicsStrings_pSVGAsJSONSimpleLoader.WIDTH))
  (var height (self:readInt rectangle self.graphicsStrings_pSVGAsJSONSimpleLoader.HEIGHT))
  (self:addPoint pointVector x y)
  (self:addPoint pointVector (- (band (+ (+ x width) 0x80000000) 0xFFFFFFFF) 0x80000000) y)
  (self:addPoint pointVector (- (band (+ (+ x width) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ y height) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (self:addPoint pointVector x (- (band (+ (+ y height) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (self:addPoint pointVector x y)
  (self:addSeparator pointVector)
  (values))
(fn SVGAsJSONSimpleLoader.addPoint [self pointVector x y]
  (pointVector:add {"jt" "I" 1 x 2 y})
  (values))
(fn SVGAsJSONSimpleLoader.addSeparator [self pointVector]
  (pointVector:add {"jt" "I" 1 (. self.SHAPE_SEPARATOR_pSVGAsJSONSimpleLoader 1) 2 (. self.SHAPE_SEPARATOR_pSVGAsJSONSimpleLoader 2)})
  (values))
(fn SVGAsJSONSimpleLoader.readInt_j2 [self anyType key]
  (var value (anyType:get key))
  (if (rawequal value nil)
    (do
      (error ((. (require "java.lang.IllegalArgumentException") "new") (.. ((. (require "allbinary_java") "to_string") self.ERROR_MISSING_KEY_PREFIX_pSVGAsJSONSimpleLoader) ((. (require "allbinary_java") "to_string") key))) 0)))
  (self:toInt value key))
(fn SVGAsJSONSimpleLoader.readInt_j3 [self anyType key defaultValue]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (anyType:has key)
        (do
          (var value (anyType:get key))
          (do
            (values "__jreturn" (self:toInt value key))))
        (values)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (print (debug.traceback (tostring e)))))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (do
      defaultValue)))
(fn SVGAsJSONSimpleLoader.readInt [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:readInt_j2 ...))
    (do
      (if (= count 3)
        (do
          (self:readInt_j3 ...))
        (do
          (error (.. "No method readInt takes " (.. count " arguments")))
          (values))))))
(set SVGAsJSONSimpleLoader.readInt__jdispatcher SVGAsJSONSimpleLoader.readInt)
(fn SVGAsJSONSimpleLoader.toInt [self value key]
  (if (= (type value) "number")
    (do
      (- (band (+ (pick-values 1 (java_round_l (+ value 0.0))) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (- (band (+ (pick-values 1 (java_round_l ((. (require "java.lang.Double") "parseDouble") value))) 0x80000000) 0xFFFFFFFF) 0x80000000))
        (do
          (error ((. (require "java.lang.IllegalArgumentException") "new") (.. ((. (require "allbinary_java") "to_string") self.ERROR_INVALID_NUMBER_PREFIX_pSVGAsJSONSimpleLoader) ((. (require "allbinary_java") "to_string") key))) 0)
          (values))))))
(fn SVGAsJSONSimpleLoader.asObject [self value name]
  (if (java_instanceof value JSONObject)
    (do
      value)
    (do
      (error ((. (require "java.lang.IllegalArgumentException") "new") (.. ((. (require "allbinary_java") "to_string") self.ERROR_EXPECTED_OBJECT_PREFIX_pSVGAsJSONSimpleLoader) ((. (require "allbinary_java") "to_string") name))) 0)
      (values))))
(fn SVGAsJSONSimpleLoader.toPoints [self pointVector]
  (if (rawequal (pointVector:size) 0)
    (do
      self.EMPTY_POINTS_pSVGAsJSONSimpleLoader)
    (do
      (var points (java_new_array 0 (pointVector:size) 2))
      (for [index 0 (- (pointVector:size) 1)]
        (var point (pointVector:get index))
        (tset points (+ index 1) point))
      points)))
(fn SVGAsJSONSimpleLoader.main [args]
  (var svgAsJson (.. "{\"svg\": {\n" (.. "    \"rect\": {\n" (.. "        \"width\": 20,\n" (.. "        \"fill\": \"#008c00\",\n" (.. "        \"height\": 20\n" (.. "    },\n" (.. "    \"xmlns\": \"http://www.w3.org/2000/svg\",\n" (.. "    \"width\": 20,\n" (.. "    \"height\": 20\n" "}}\n"))))))))))
  (var points (: (SVGAsJSONSimpleLoader.getInstance) "load" svgAsJson))
  (var stringBuilder (StringMaker.new))
  (var size (or points.n (length points)))
  (for [index 0 (- size 1)]
    (var size2 (or (. (. points (+ index 1)) "n") (length (. points (+ index 1)))))
    (for [index2 0 (- size2 1)]
      (stringBuilder:appendint (. (. points (+ index 1)) (+ index2 1)))
      (stringBuilder:append (. (CommonSeps.getInstance) "COMMA"))))
  (print ((. (require "allbinary_java") "to_string") stringBuilder))
  (values))
(set SVGAsJSONSimpleLoader.instance_f (SVGAsJSONSimpleLoader.new))
SVGAsJSONSimpleLoader

