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
(fn java_instanceof [object class]
  (var jf_ret_14 false)
  (var jf_val_14 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_14) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_14 true) (set jf_val_14 true)))
    (when (not jf_ret_14)
      (var parent (getmetatable metatable))
      (set metatable (and parent parent.__index))))
  (if jf_ret_14 jf_val_14
    (do
    false)))
(fn java_is_interface [interface name depth]
  (var jf_ret_16 false)
  (var jf_val_16 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_16]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_16 true) (set jf_val_16 true))))))
          (if jf_ret_16 jf_val_16
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_18 false)
  (var jf_val_18 nil)
  (var class class)
  (while (and (not jf_ret_18) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_18 true) (set jf_val_18 true)))
    (when (not jf_ret_18)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_18 true) (set jf_val_18 true)))
      (when (not jf_ret_18)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_18]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_18 true) (set jf_val_18 true))))))
        (when (not jf_ret_18)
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
  (if jf_ret_18 jf_val_18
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
(set SVGAsJSONSimpleLoader.__index SVGAsJSONSimpleLoader)
(set SVGAsJSONSimpleLoader.className "SVGAsJSONSimpleLoader")
(set SVGAsJSONSimpleLoader.javaClassName "org.allbinary.animation.SVGAsJSONSimpleLoader")
(fn SVGAsJSONSimpleLoader._init_fields [self]
  (set self.graphicsStrings (GraphicsStrings.getInstance))
  (set self.shapeTypeFactory (ShapeTypeFactory.getInstance))
  (set self.KEY_SVG "svg")
  (set self.KEY_X1 "x1")
  (set self.KEY_Y1 "y1")
  (set self.KEY_X2 "x2")
  (set self.KEY_Y2 "y2")
  (set self.KEY_CX "cx")
  (set self.KEY_CY "cy")
  (set self.KEY_R "r")
  (set self.KEY_X (. (PositionStrings.getInstance) "X"))
  (set self.KEY_Y (. (PositionStrings.getInstance) "Y"))
  (set self.ERROR_PARSE_SVG_JSON "Unable to parse SVG JSON")
  (set self.ERROR_MISSING_KEY_PREFIX "Missing key: ")
  (set self.ERROR_INVALID_NUMBER_PREFIX "Invalid number for key: ")
  (set self.ERROR_EXPECTED_OBJECT_PREFIX "Expected object for: ")
  (set self.EMPTY_POINTS (PrimitiveIntUtil.getTwoDimensionalArrayInstance))
  (set self.SHAPE_SEPARATOR {"jt" "I" 1 1000 2 1000})
  (set self.CIRCLE_SEGMENTS 16))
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
      self.EMPTY_POINTS)
    (do
      (var (try_ok try_error try_value) (pcall (fn []
      (var root (JSONObject.new svgAsJson))
      (var svgValue (root:opt self.KEY_SVG))
      (var svg ((fn []
      (if (rawequal svgValue nil)
        (do
          root)
        (do
          (self:asObject svgValue self.KEY_SVG))))))
      (var pointVector (BasicArrayListD.new))
      (var objectArray (svg:keysAsArray))
      (var size (or objectArray.n (length objectArray)))
      (for [index 0 (- size 1)]
        (var key (. objectArray (+ index 1)))
        (var value (svg:opt key))
        (if ((. (require "allbinary_java") "equals") self.shapeTypeFactory.KEY_LINE key)
          (do
            (self:addShapes pointVector value self.shapeTypeFactory.LINE)) ((. (require "allbinary_java") "equals") self.shapeTypeFactory key)
          (do
            (self:addShapes pointVector value self.shapeTypeFactory.CIRCLE)) (or ((. (require "allbinary_java") "equals") self.shapeTypeFactory.KEY_RECT key) ((. (require "allbinary_java") "equals") self.shapeTypeFactory.KEY_RECTANGLE key))
          (do
            (self:addShapes pointVector value self.shapeTypeFactory.RECTANGLE))))
      (do
        (values "__jreturn" (self:toPoints pointVector))))))
      (if (not try_ok)
        (do
          (var e try_error)
          (if (not= (type e) "table")
            (do
              (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
          (error ((. (require "java.lang.IllegalArgumentException") "new") self.ERROR_PARSE_SVG_JSON e) 0)))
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
  (if (rawequal shapeType self.shapeTypeFactory.LINE)
    (do
      (self:addLine pointVector shape)) (rawequal shapeType self.shapeTypeFactory.CIRCLE)
    (do
      (self:addCircle pointVector shape))
    (do
      (self:addRectangle pointVector shape))))
(fn SVGAsJSONSimpleLoader.addLine [self pointVector line]
  (self:addPoint pointVector (self:readInt line self.KEY_X1) (self:readInt line self.KEY_Y1))
  (self:addPoint pointVector (self:readInt line self.KEY_X2) (self:readInt line self.KEY_Y2))
  (self:addSeparator pointVector)
  (values))
(fn SVGAsJSONSimpleLoader.addCircle [self pointVector circle]
  (var cx (self:readInt circle self.KEY_CX))
  (var cy (self:readInt circle self.KEY_CY))
  (var radius (self:readInt circle self.KEY_R))
  (for [index 0 self.CIRCLE_SEGMENTS]
    (var angle (/ (* (* (. (require "java.lang.Math") "PI") 2.0) index) self.CIRCLE_SEGMENTS))
    (var x (java_int (math.floor (+ (+ cx (* (math.cos angle) radius)) 0.5))))
    (var y (java_int (math.floor (+ (+ cy (* (math.sin angle) radius)) 0.5))))
    (self:addPoint pointVector x y))
  (self:addSeparator pointVector)
  (values))
(fn SVGAsJSONSimpleLoader.addRectangle [self pointVector rectangle]
  (var x (self:readInt rectangle self.KEY_X 0))
  (var y (self:readInt rectangle self.KEY_Y 0))
  (var width (self:readInt rectangle self.graphicsStrings.WIDTH))
  (var height (self:readInt rectangle self.graphicsStrings.HEIGHT))
  (self:addPoint pointVector x y)
  (self:addPoint pointVector (+ x width) y)
  (self:addPoint pointVector (+ x width) (+ y height))
  (self:addPoint pointVector x (+ y height))
  (self:addPoint pointVector x y)
  (self:addSeparator pointVector)
  (values))
(fn SVGAsJSONSimpleLoader.addPoint [self pointVector x y]
  (pointVector:add {"jt" "I" 1 x 2 y})
  (values))
(fn SVGAsJSONSimpleLoader.addSeparator [self pointVector]
  (pointVector:add {"jt" "I" 1 (. self.SHAPE_SEPARATOR 1) 2 (. self.SHAPE_SEPARATOR 2)})
  (values))
(fn SVGAsJSONSimpleLoader.readInt_j2 [self anyType key]
  (var value (anyType:get key))
  (if (rawequal value nil)
    (do
      (error ((. (require "java.lang.IllegalArgumentException") "new") (.. ((. (require "allbinary_java") "to_string") self.ERROR_MISSING_KEY_PREFIX) ((. (require "allbinary_java") "to_string") key))) 0)))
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
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (print (debug.traceback (tostring e)))))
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
  (if (java_instanceof value Number)
    (do
      (java_int (math.floor (+ (+ value 0.0) 0.5))))
    (do
      (if (java_instanceof value String)
        (do
          (java_int (math.floor (+ (tonumber value) 0.5))))
        (do
          (error ((. (require "java.lang.IllegalArgumentException") "new") (.. ((. (require "allbinary_java") "to_string") self.ERROR_INVALID_NUMBER_PREFIX) ((. (require "allbinary_java") "to_string") key))) 0)
          (values))))))
(fn SVGAsJSONSimpleLoader.asObject [self value name]
  (if (java_instanceof value JSONObject)
    (do
      value)
    (do
      (error ((. (require "java.lang.IllegalArgumentException") "new") (.. ((. (require "allbinary_java") "to_string") self.ERROR_EXPECTED_OBJECT_PREFIX) ((. (require "allbinary_java") "to_string") name))) 0)
      (values))))
(fn SVGAsJSONSimpleLoader.toPoints [self pointVector]
  (if (rawequal (pointVector:size) 0)
    (do
      self.EMPTY_POINTS)
    (do
      (var points (java_new_array 0 (pointVector:size) 2))
      (for [index 0 (- (pointVector:size) 1)]
        (var point (pointVector:get index))
        (tset points (+ index 1) point))
      points)))
(fn SVGAsJSONSimpleLoader.main [args]
  (var svgAsJson (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "{\"svg\": {\n") ((. (require "allbinary_java") "to_string") "    \"rect\": {\n"))) ((. (require "allbinary_java") "to_string") "        \"width\": 20,\n"))) ((. (require "allbinary_java") "to_string") "        \"fill\": \"#008c00\",\n"))) ((. (require "allbinary_java") "to_string") "        \"height\": 20\n"))) ((. (require "allbinary_java") "to_string") "    },\n"))) ((. (require "allbinary_java") "to_string") "    \"xmlns\": \"http://www.w3.org/2000/svg\",\n"))) ((. (require "allbinary_java") "to_string") "    \"width\": 20,\n"))) ((. (require "allbinary_java") "to_string") "    \"height\": 20\n"))) ((. (require "allbinary_java") "to_string") "}}\n")))
  (var points (: (SVGAsJSONSimpleLoader.getInstance) "load" svgAsJson))
  (var stringBuilder (StringMaker.new))
  (var size (or points.n (length points)))
  (for [index 0 (- size 1)]
    (var size2 (or (. (. points (+ index 1)) "n") (length (. points (+ index 1)))))
    (for [index2 0 (- size2 1)]
      (stringBuilder:appendint (java_int (. (. points (+ index 1)) (+ index2 1))))
      (stringBuilder:append (. (CommonSeps.getInstance) "COMMA"))))
  (print (tostring stringBuilder))
  (values))
(set SVGAsJSONSimpleLoader.instance_f (SVGAsJSONSimpleLoader.new))
SVGAsJSONSimpleLoader

