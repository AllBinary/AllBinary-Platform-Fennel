;; Generated Code Do Not Modify
;; package org.allbinary.util
(var BasicArrayList {})
(tset package.loaded "org.allbinary.util.BasicArrayList" BasicArrayList)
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
(set BasicArrayList.__index BasicArrayList)
(set BasicArrayList.className "BasicArrayList")
(set BasicArrayList.javaClassName "org.allbinary.util.BasicArrayList")
(fn BasicArrayList._init_fields [self]
  (set self.arrayUtil_pBasicArrayList (ArrayUtil.getInstance))
  (if (= self.objectArray nil)
    (do
      (set self.objectArray nil)))
  (set self.currentIndex_pBasicArrayList 0))
(fn BasicArrayList._jinit [self objectArray]
  (BasicArrayList._init_fields self)
  (set self.objectArray objectArray)
  self)
(fn BasicArrayList.new [...]
  (var self (setmetatable {} BasicArrayList))
  (BasicArrayList._jinit self ...)
  self)
(fn BasicArrayList.addAt [self index element]
  (if (or (> index self.currentIndex_pBasicArrayList) (< index 0))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (. (CommonLabels.getInstance) "INDEX_LABEL"))
      (stringBuffer:appendint index)
      (stringBuffer:append BasicArrayList.SIZE)
      (stringBuffer:appendint self.currentIndex_pBasicArrayList)
      (error ((. (require "java.lang.IndexOutOfBoundsException") "new") ((. (require "allbinary_java") "to_string") stringBuffer)) 0)))
  (self:ensureCapacity (- (band (+ (+ self.currentIndex_pBasicArrayList 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (table.move self.objectArray (+ index 1) (+ index (- (band (+ (- self.currentIndex_pBasicArrayList index) 0x80000000) 0xFFFFFFFF) 0x80000000)) (+ (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 1) self.objectArray)
  (tset self.objectArray (+ index 1) element)
  (set self.currentIndex_pBasicArrayList (- (band (+ (+ self.currentIndex_pBasicArrayList 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
(fn BasicArrayList.add [self anyType]
  (self:ensureCapacity (- (band (+ (+ self.currentIndex_pBasicArrayList 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (do
    (var (java_a java_i) (values self.objectArray ((fn []
      (var java_v self.currentIndex_pBasicArrayList)
      (set self.currentIndex_pBasicArrayList (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
    (tset java_a (+ java_i 1) anyType))
  true)
(fn BasicArrayList.removeAt [self index]
  (if (>= index self.currentIndex_pBasicArrayList)
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (. (CommonLabels.getInstance) "INDEX_LABEL"))
      (stringBuffer:appendint index)
      (stringBuffer:append BasicArrayList.SIZE)
      (stringBuffer:appendint self.currentIndex_pBasicArrayList)
      (error ((. (require "java.lang.IndexOutOfBoundsException") "new") ((. (require "allbinary_java") "to_string") stringBuffer)) 0)))
  (var oldValue (. self.objectArray (+ index 1)))
  (var numMoved (- (band (+ (- (- self.currentIndex_pBasicArrayList index) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (if (> numMoved 0)
    (do
      (table.move self.objectArray (+ (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 1) (+ (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000) numMoved) (+ index 1) self.objectArray)))
  (do
    (var (java_a java_i) (values self.objectArray ((fn []
      (var java_v (- (band (+ (- self.currentIndex_pBasicArrayList 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set self.currentIndex_pBasicArrayList java_v)
      java_v))))
    (tset java_a (+ java_i 1) nil))
  oldValue)
(fn BasicArrayList.remove [self anyType]
  (var jf_ret_28 false)
  (var jf_val_28 nil)
  (if (rawequal anyType nil)
    (do
      (do
        (var index 0)
        (while (and (not jf_ret_28) (< index self.currentIndex_pBasicArrayList))
          (if (rawequal (. self.objectArray (+ index 1)) nil)
            (do
              (var numMoved (- (band (+ (- (- self.currentIndex_pBasicArrayList index) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
              (if (> numMoved 0)
                (do
                  (table.move self.objectArray (+ (+ index 1) 1) (+ (+ index 1) numMoved) (+ index 1) self.objectArray)))
              (do
                (var (java_a java_i) (values self.objectArray ((fn []
      (var java_v (- (band (+ (- self.currentIndex_pBasicArrayList 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set self.currentIndex_pBasicArrayList java_v)
      java_v))))
                (tset java_a (+ java_i 1) nil))
              (set jf_ret_28 true) (set jf_val_28 true)))
          (when (not jf_ret_28)
            (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))))
    (do
      (do
        (var index 0)
        (while (and (not jf_ret_28) (< index self.currentIndex_pBasicArrayList))
          (if (or (rawequal anyType (. self.objectArray (+ index 1))) ((. (require "allbinary_java") "equals") anyType (. self.objectArray (+ index 1))))
            (do
              (var numMoved (- (band (+ (- (- self.currentIndex_pBasicArrayList index) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
              (if (> numMoved 0)
                (do
                  (table.move self.objectArray (+ (+ index 1) 1) (+ (+ index 1) numMoved) (+ index 1) self.objectArray)))
              (do
                (var (java_a java_i) (values self.objectArray ((fn []
      (var java_v (- (band (+ (- self.currentIndex_pBasicArrayList 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set self.currentIndex_pBasicArrayList java_v)
      java_v))))
                (tset java_a (+ java_i 1) nil))
              (set jf_ret_28 true) (set jf_val_28 true)))
          (when (not jf_ret_28)
            (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))))))
  (if jf_ret_28 jf_val_28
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
  (self:ensureCapacity (- (band (+ (+ self.currentIndex_pBasicArrayList list_jf.currentIndex_pBasicArrayList) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var listSize list_jf.currentIndex_pBasicArrayList)
  (for [index 0 (- listSize 1)]
    (do
      (var (java_a java_i) (values self.objectArray ((fn []
      (var java_v self.currentIndex_pBasicArrayList)
      (set self.currentIndex_pBasicArrayList (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
      (tset java_a (+ java_i 1) (. list_jf.objectArray (+ index 1)))))
  true)
(fn BasicArrayList.addAllList [self list_jf]
  (var newObjectArray (list_jf:toArray))
  (self:addAll newObjectArray))
(fn BasicArrayList.addAll [self newObjectArray]
  (var numSize (or newObjectArray.n (length newObjectArray)))
  (self:ensureCapacity (- (band (+ (+ self.currentIndex_pBasicArrayList numSize) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (table.move newObjectArray (+ 0 1) (+ 0 numSize) (+ self.currentIndex_pBasicArrayList 1) self.objectArray)
  (set self.currentIndex_pBasicArrayList (- (band (+ (+ self.currentIndex_pBasicArrayList numSize) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (not (rawequal numSize 0)))
(fn BasicArrayList.ensureCapacity [self minSize]
  (var oldCapacity (or self.objectArray.n (length self.objectArray)))
  (if (> minSize oldCapacity)
    (do
      (var newCapacity (- (band (+ (+ (// (- (band (+ (* oldCapacity 3) 0x80000000) 0xFFFFFFFF) 0x80000000) (lshift 1 (band 1 31))) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (if (< newCapacity minSize)
        (do
          (set newCapacity minSize)))
      (set self.objectArray (self.arrayUtil_pBasicArrayList:copyOf self.objectArray newCapacity)))))
(fn BasicArrayList.trimToSize [self]
  (var oldCapacity (or self.objectArray.n (length self.objectArray)))
  (if (< self.currentIndex_pBasicArrayList oldCapacity)
    (do
      (set self.objectArray (self.arrayUtil_pBasicArrayList:copyOf self.objectArray self.currentIndex_pBasicArrayList)))))
(fn BasicArrayList.indexOf [self anyType]
  (var jf_ret_42 false)
  (var jf_val_42 nil)
  (if (rawequal anyType nil)
    (do
      (for [i 0 (- self.currentIndex_pBasicArrayList 1) &until jf_ret_42]
        (if (rawequal (. self.objectArray (+ i 1)) nil)
          (do
            (set jf_ret_42 true) (set jf_val_42 i)))))
    (do
      (for [i 0 (- self.currentIndex_pBasicArrayList 1) &until jf_ret_42]
        (if ((. (require "allbinary_java") "equals") anyType (. self.objectArray (+ i 1)))
          (do
            (set jf_ret_42 true) (set jf_val_42 i))))))
  (if jf_ret_42 jf_val_42
    (do
    (- 1))))
(fn BasicArrayList.lastIndexOf [self anyType]
  (var jf_ret_45 false)
  (var jf_val_45 nil)
  (if (rawequal anyType nil)
    (do
      (for [i (- (band (+ (- self.currentIndex_pBasicArrayList 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 0 (- 1) &until jf_ret_45]
        (if (rawequal (. self.objectArray (+ i 1)) nil)
          (do
            (set jf_ret_45 true) (set jf_val_45 i)))))
    (do
      (for [i (- (band (+ (- self.currentIndex_pBasicArrayList 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 0 (- 1) &until jf_ret_45]
        (if ((. (require "allbinary_java") "equals") anyType (. self.objectArray (+ i 1)))
          (do
            (set jf_ret_45 true) (set jf_val_45 i))))))
  (if jf_ret_45 jf_val_45
    (do
    (- 1))))
(fn BasicArrayList.get [self index]
  (if (>= index self.currentIndex_pBasicArrayList)
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (. (CommonLabels.getInstance) "INDEX_LABEL"))
      (stringBuffer:appendint index)
      (stringBuffer:append BasicArrayList.SIZE)
      (stringBuffer:appendint self.currentIndex_pBasicArrayList)
      (error ((. (require "java.lang.IndexOutOfBoundsException") "new") ((. (require "allbinary_java") "to_string") stringBuffer)) 0)))
  (. self.objectArray (+ index 1)))
(tset BasicArrayList "set" (fn [self index element]
  (if (>= index self.currentIndex_pBasicArrayList)
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append (. (CommonLabels.getInstance) "INDEX_LABEL"))
      (stringBuffer:appendint index)
      (stringBuffer:append BasicArrayList.SIZE)
      (stringBuffer:appendint self.currentIndex_pBasicArrayList)
      (error ((. (require "java.lang.IndexOutOfBoundsException") "new") ((. (require "allbinary_java") "to_string") stringBuffer)) 0)))
  (var oldValue (. self.objectArray (+ index 1)))
  (tset self.objectArray (+ index 1) element)
  oldValue))
(fn BasicArrayList.clear [self]
  (for [i 0 (- self.currentIndex_pBasicArrayList 1)]
    (tset self.objectArray (+ i 1) nil))
  (set self.currentIndex_pBasicArrayList 0))
(fn BasicArrayList.size [self]
  self.currentIndex_pBasicArrayList)
(fn BasicArrayList.isEmpty [self]
  (rawequal self.currentIndex_pBasicArrayList 0))
(fn BasicArrayList.contains [self anyType]
  (>= (self:indexOf anyType) 0))
(fn BasicArrayList.toArray [self]
  (self.arrayUtil_pBasicArrayList:copyOf self.objectArray self.currentIndex_pBasicArrayList))
(fn BasicArrayList.toArrayType [self objectArray]
  (if (< (or objectArray.n (length objectArray)) self.currentIndex_pBasicArrayList)
    (do
      (self.arrayUtil_pBasicArrayList:copyOfType self.objectArray self.currentIndex_pBasicArrayList ((. (require "allbinary_java") "get_class") objectArray)))
    (do
      (table.move self.objectArray (+ 0 1) (+ 0 self.currentIndex_pBasicArrayList) (+ 0 1) objectArray)
      (if (> (or objectArray.n (length objectArray)) self.currentIndex_pBasicArrayList)
        (do
          (tset objectArray (+ self.currentIndex_pBasicArrayList 1) nil)))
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
  (for [index 0 (- self.currentIndex_pBasicArrayList 1)]
    (stringBuffer:append ((. (require "allbinary_java") "to_string") (. self.objectArray (+ index 1))))
    (stringBuffer:append COMMA_SEP))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set BasicArrayList.__tostring (fn [self]
      (self:toString))))
(set BasicArrayList.SIZE ", Size: ")
BasicArrayList

