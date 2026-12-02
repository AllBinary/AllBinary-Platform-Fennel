;; Generated Code Do Not Modify
;; package org.allbinary.util
(var BasicArrayList {})
(tset package.loaded "org.allbinary.util.BasicArrayList" BasicArrayList)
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
(var JsType (java_lazy "jsinterop.annotations.JsType"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsConstructor (java_lazy "jsinterop.annotations.JsConstructor"))
(var JsProperty (java_lazy "jsinterop.annotations.JsProperty"))
(var ArrayUtil (java_lazy "org.allbinary.util.ArrayUtil"))
(var BasicArrayListS (java_lazy "org.allbinary.util.BasicArrayListS"))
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
(set BasicArrayList.__index BasicArrayList)
(set BasicArrayList.className "BasicArrayList")
(set BasicArrayList.javaClassName "org.allbinary.util.BasicArrayList")
(fn BasicArrayList._init_fields [self]
  (set self.arrayUtil (ArrayUtil.getInstance))
  (if (= self.objectArray nil)
    (do
      (set self.objectArray nil)))
  (set self.currentIndex 0))
(fn BasicArrayList._jinit [self objectArray]
  (BasicArrayList._init_fields self)
  (set self.objectArray objectArray)
  self)
(fn BasicArrayList.new [...]
  (var self (setmetatable {} BasicArrayList))
  (BasicArrayList._jinit self ...)
  self)
(fn BasicArrayList.addAt [self index element]
  (if (or (> index self.currentIndex) (< index 0))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (. (CommonLabels.getInstance) "INDEX_LABEL"))
      (stringBuffer:appendint index)
      (stringBuffer:append BasicArrayList.SIZE)
      (stringBuffer:appendint self.currentIndex)
      (error ((. (require "java.lang.IndexOutOfBoundsException") "new") (tostring stringBuffer)) 0)))
  (self:ensureCapacity (+ self.currentIndex 1))
  (table.move self.objectArray (+ index 1) (+ index (- self.currentIndex index)) (+ (+ index 1) 1) self.objectArray)
  (tset self.objectArray (+ index 1) element)
  (set self.currentIndex (+ self.currentIndex 1)))
(fn BasicArrayList.add [self anyType]
  (self:ensureCapacity (+ self.currentIndex 1))
  (tset self.objectArray (+ ((fn []
      (var value self.currentIndex)
      (set self.currentIndex (+ value 1))
      value)) 1) anyType)
  true)
(fn BasicArrayList.removeAt [self index]
  (if (>= index self.currentIndex)
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (. (CommonLabels.getInstance) "INDEX_LABEL"))
      (stringBuffer:appendint index)
      (stringBuffer:append BasicArrayList.SIZE)
      (stringBuffer:appendint self.currentIndex)
      (error ((. (require "java.lang.IndexOutOfBoundsException") "new") (tostring stringBuffer)) 0)))
  (var oldValue (. self.objectArray (+ index 1)))
  (var numMoved (- (- self.currentIndex index) 1))
  (if (> numMoved 0)
    (do
      (table.move self.objectArray (+ (+ index 1) 1) (+ (+ index 1) numMoved) (+ index 1) self.objectArray)))
  (tset self.objectArray (+ ((fn []
      (set self.currentIndex (- self.currentIndex 1))
      self.currentIndex)) 1) nil)
  oldValue)
(fn BasicArrayList.remove [self anyType]
  (var jf_ret_21 false)
  (var jf_val_21 nil)
  (if (rawequal anyType nil)
    (do
      (for [index 0 (- self.currentIndex 1) &until jf_ret_21]
        (if (rawequal (. self.objectArray (+ index 1)) nil)
          (do
            (var numMoved (- (- self.currentIndex index) 1))
            (if (> numMoved 0)
              (do
                (table.move self.objectArray (+ (+ index 1) 1) (+ (+ index 1) numMoved) (+ index 1) self.objectArray)))
            (tset self.objectArray (+ ((fn []
      (set self.currentIndex (- self.currentIndex 1))
      self.currentIndex)) 1) nil)
            (set jf_ret_21 true) (set jf_val_21 true)))))
    (do
      (for [index 0 (- self.currentIndex 1) &until jf_ret_21]
        (if (or (rawequal anyType (. self.objectArray (+ index 1))) ((. (require "allbinary_java") "equals") anyType (. self.objectArray (+ index 1))))
          (do
            (var numMoved (- (- self.currentIndex index) 1))
            (if (> numMoved 0)
              (do
                (table.move self.objectArray (+ (+ index 1) 1) (+ (+ index 1) numMoved) (+ index 1) self.objectArray)))
            (tset self.objectArray (+ ((fn []
      (set self.currentIndex (- self.currentIndex 1))
      self.currentIndex)) 1) nil)
            (set jf_ret_21 true) (set jf_val_21 true))))))
  (if jf_ret_21 jf_val_21
    (do
    false)))
(fn BasicArrayList.removeAll2 [self list_jf]
  (var result true)
  (var size (list_jf:size))
  (for [index 0 (- size 1)]
    (if (self:remove (list_jf:get index))
      nil
      (do
        (set result false))))
  result)
(fn BasicArrayList.addAll2 [self list_jf]
  (self:ensureCapacity (+ self.currentIndex list_jf.currentIndex))
  (var listSize list_jf.currentIndex)
  (for [index 0 (- listSize 1)]
    (tset self.objectArray (+ ((fn []
      (var value self.currentIndex)
      (set self.currentIndex (+ value 1))
      value)) 1) (. list_jf.objectArray (+ index 1))))
  true)
(fn BasicArrayList.addAllList [self list_jf]
  (var newObjectArray (list_jf:toArray))
  (self:addAll newObjectArray))
(fn BasicArrayList.addAll [self newObjectArray]
  (var numSize (or newObjectArray.n (length newObjectArray)))
  (self:ensureCapacity (+ self.currentIndex numSize))
  (table.move newObjectArray (+ 0 1) (+ 0 numSize) (+ self.currentIndex 1) self.objectArray)
  (set self.currentIndex (+ self.currentIndex numSize))
  (not (rawequal numSize 0)))
(fn BasicArrayList.ensureCapacity [self minSize]
  (var oldCapacity (or self.objectArray.n (length self.objectArray)))
  (if (> minSize oldCapacity)
    (do
      (var newCapacity (+ (// (* oldCapacity 3) (lshift 1 1)) 1))
      (if (< newCapacity minSize)
        (do
          (set newCapacity minSize)))
      (set self.objectArray (self.arrayUtil:copyOf self.objectArray newCapacity)))))
(fn BasicArrayList.trimToSize [self]
  (var oldCapacity (or self.objectArray.n (length self.objectArray)))
  (if (< self.currentIndex oldCapacity)
    (do
      (set self.objectArray (self.arrayUtil:copyOf self.objectArray self.currentIndex)))))
(fn BasicArrayList.indexOf [self anyType]
  (var jf_ret_35 false)
  (var jf_val_35 nil)
  (if (rawequal anyType nil)
    (do
      (for [i 0 (- self.currentIndex 1) &until jf_ret_35]
        (if (rawequal (. self.objectArray (+ i 1)) nil)
          (do
            (set jf_ret_35 true) (set jf_val_35 i)))))
    (do
      (for [i 0 (- self.currentIndex 1) &until jf_ret_35]
        (if ((. (require "allbinary_java") "equals") anyType (. self.objectArray (+ i 1)))
          (do
            (set jf_ret_35 true) (set jf_val_35 i))))))
  (if jf_ret_35 jf_val_35
    (do
    (- 1))))
(fn BasicArrayList.lastIndexOf [self anyType]
  (var jf_ret_38 false)
  (var jf_val_38 nil)
  (if (rawequal anyType nil)
    (do
      (for [i (- self.currentIndex 1) 0 (- 1) &until jf_ret_38]
        (if (rawequal (. self.objectArray (+ i 1)) nil)
          (do
            (set jf_ret_38 true) (set jf_val_38 i)))))
    (do
      (for [i (- self.currentIndex 1) 0 (- 1) &until jf_ret_38]
        (if ((. (require "allbinary_java") "equals") anyType (. self.objectArray (+ i 1)))
          (do
            (set jf_ret_38 true) (set jf_val_38 i))))))
  (if jf_ret_38 jf_val_38
    (do
    (- 1))))
(fn BasicArrayList.get [self index]
  (if (>= index self.currentIndex)
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (. (CommonLabels.getInstance) "INDEX_LABEL"))
      (stringBuffer:appendint index)
      (stringBuffer:append BasicArrayList.SIZE)
      (stringBuffer:appendint self.currentIndex)
      (error ((. (require "java.lang.IndexOutOfBoundsException") "new") (tostring stringBuffer)) 0)))
  (. self.objectArray (+ index 1)))
(tset BasicArrayList "set" (fn [self index element]
  (if (>= index self.currentIndex)
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (. (CommonLabels.getInstance) "INDEX_LABEL"))
      (stringBuffer:appendint index)
      (stringBuffer:append BasicArrayList.SIZE)
      (stringBuffer:appendint self.currentIndex)
      (error ((. (require "java.lang.IndexOutOfBoundsException") "new") (tostring stringBuffer)) 0)))
  (var oldValue (. self.objectArray (+ index 1)))
  (tset self.objectArray (+ index 1) element)
  oldValue))
(fn BasicArrayList.clear [self]
  (for [i 0 (- self.currentIndex 1)]
    (tset self.objectArray (+ i 1) nil))
  (set self.currentIndex 0))
(fn BasicArrayList.size [self]
  self.currentIndex)
(fn BasicArrayList.isEmpty [self]
  (rawequal self.currentIndex 0))
(fn BasicArrayList.contains [self anyType]
  (>= (self:indexOf anyType) 0))
(fn BasicArrayList.toArray [self]
  (self.arrayUtil:copyOf self.objectArray self.currentIndex))
(fn BasicArrayList.toArrayType [self objectArray]
  (if (< (or objectArray.n (length objectArray)) self.currentIndex)
    (do
      (self.arrayUtil:copyOfType self.objectArray self.currentIndex (getmetatable objectArray)))
    (do
      (table.move self.objectArray (+ 0 1) (+ 0 self.currentIndex) (+ 0 1) objectArray)
      (if (> (or objectArray.n (length objectArray)) self.currentIndex)
        (do
          (tset objectArray (+ self.currentIndex 1) nil)))
      objectArray)))
(fn BasicArrayList.clone [self]
  (var size (self:size))
  (var list_jf (BasicArrayListS.new size))
  (var anyType nil)
  (for [index 0 (- size 1)]
    (set anyType (. self.objectArray (+ index 1)))
    (list_jf:add anyType))
  list_jf)
(fn BasicArrayList.toString [self]
  (var COMMA_SEP (. (CommonSeps.getInstance) "COMMA_SEP"))
  (var stringBuffer (StringMaker.new))
  (for [index 0 (- self.currentIndex 1)]
    (stringBuffer:append (tostring (. self.objectArray (+ index 1))))
    (stringBuffer:append COMMA_SEP))
  (tostring stringBuffer))
(do
  (set BasicArrayList.__tostring (fn [self]
      (self:toString))))
(set BasicArrayList.SIZE ", Size: ")
BasicArrayList

