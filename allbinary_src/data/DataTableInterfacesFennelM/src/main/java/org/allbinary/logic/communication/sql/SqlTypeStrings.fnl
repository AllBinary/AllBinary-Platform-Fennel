;; Generated Code Do Not Modify
;; package org.allbinary.logic.communication.sql
(var SqlTypeStrings {})
(tset package.loaded "org.allbinary.logic.communication.sql.SqlTypeStrings" SqlTypeStrings)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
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
(set SqlTypeStrings.__index SqlTypeStrings)
(set SqlTypeStrings.className "SqlTypeStrings")
(set SqlTypeStrings.javaClassName "org.allbinary.logic.communication.sql.SqlTypeStrings")
(fn SqlTypeStrings._init_fields [self]
  (set self.CHAR_COLUMN "VARCHAR")
  (set self.INT_COLUMN "VARCHAR")
  (set self.MAX_SIZE "(255)")
  (set self.SIXTY_SIZE "(60)")
  (set self.NOT_NULL "NOT NULL")
  (set self.ONE_SIZE "(1)")
  (set self.TWO_SIZE "(2)")
  (set self.THREE_SIZE "(3)")
  (set self.SIX_SIZE "(6)")
  (set self.ELEVEN_SIZE "(11)")
  (set self.TWELVE_SIZE "(12)")
  (set self.ONE_KB_CHAR_COLUMN ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" (. (CommonSeps.getInstance) "SPACE")) "append" self.CHAR_COLUMN) "append" "(1024)") "append" (. (CommonSeps.getInstance) "COMMA_SEP"))))
  (set self.MAX_CHAR_COLUMN ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" (. (CommonSeps.getInstance) "SPACE")) "append" self.CHAR_COLUMN) "append" self.MAX_SIZE) "append" (. (CommonSeps.getInstance) "COMMA_SEP"))))
  (set self.MAX_CHAR_COLUMN_NOT_NULL ((. (require "allbinary_java") "to_string") (: (: (: (: (: (: (StringMaker.new) "append" (. (CommonSeps.getInstance) "SPACE")) "append" self.CHAR_COLUMN) "append" self.MAX_SIZE) "append" (. (CommonSeps.getInstance) "SPACE")) "append" self.NOT_NULL) "append" (. (CommonSeps.getInstance) "COMMA_SEP"))))
  (set self.SIXTY_CHAR_COLUMN_NOT_NULL ((. (require "allbinary_java") "to_string") (: (: (: (: (: (StringMaker.new) "append" (. (CommonSeps.getInstance) "SPACE")) "append" self.CHAR_COLUMN) "append" self.SIXTY_SIZE) "append" self.NOT_NULL) "append" (. (CommonSeps.getInstance) "COMMA_SEP"))))
  (set self.ONE_CHAR_COLUMN_NOT_NULL ((. (require "allbinary_java") "to_string") (: (: (: (: (: (StringMaker.new) "append" (. (CommonSeps.getInstance) "SPACE")) "append" self.CHAR_COLUMN) "append" self.ONE_SIZE) "append" self.NOT_NULL) "append" (. (CommonSeps.getInstance) "COMMA_SEP"))))
  (set self.SIX_CHAR_COLUMN_NOT_NULL ((. (require "allbinary_java") "to_string") (: (: (: (: (: (StringMaker.new) "append" (. (CommonSeps.getInstance) "SPACE")) "append" self.CHAR_COLUMN) "append" self.SIX_SIZE) "append" self.NOT_NULL) "append" (. (CommonSeps.getInstance) "COMMA_SEP"))))
  (set self.TWELVE_CHAR_COLUMN_NOT_NULL ((. (require "allbinary_java") "to_string") (: (: (: (: (: (StringMaker.new) "append" (. (CommonSeps.getInstance) "SPACE")) "append" self.CHAR_COLUMN) "append" self.TWELVE_SIZE) "append" self.NOT_NULL) "append" (. (CommonSeps.getInstance) "COMMA_SEP"))))
  (set self.TWO_INT_NOT_NULL " INT(2) NOT NULL, ")
  (set self.THREE_INT_NOT_NULL " INT(3) NOT NULL, ")
  (set self.FOUR_INT_NOT_NULL " INT(4) NOT NULL, ")
  (set self.MAX_INT_NOT_NULL " INT(11) NOT NULL, ")
  (set self.MAX_INT_UNSIGNED " INT(11) UNSIGNED, ")
  (set self.MAX_INT_UNSIGNED_NOT_NULL " INT(11) UNSIGNED NOT NULL, ")
  (set self.MAX_BIG_INT_NOT_NULL " BIGINT(19) NOT NULL, ")
  (set self.MAX_BIG_INT_UNSIGNED " BIGINT(19) UNSIGNED, ")
  (set self.MAX_BIG_INT_UNSIGNED_NOT_NULL " BIGINT(19) UNSIGNED NOT NULL, ")
  (set self.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL " BIGINT(19) UNSIGNED AUTO_INCREMENT NOT NULL,")
  (set self.LONG_BLOB " LONGBLOB, ")
  (set self.BLOB " BLOB, ")
  (set self.BLOB_NOT_NULL " BLOB NOT NULL, "))
(fn SqlTypeStrings._jinit [self]
  (SqlTypeStrings._init_fields self)
  self)
(fn SqlTypeStrings.new []
  (SqlTypeStrings._jinit (setmetatable {} SqlTypeStrings)))
(fn SqlTypeStrings.getInstance []
  SqlTypeStrings.instance_f)
(set SqlTypeStrings.instance_f (SqlTypeStrings.new))
SqlTypeStrings

