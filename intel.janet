# Pure-Janet JetBrains-style language intelligence for janet.

(def- janet-keywords ["def" "var" "set" "fn" "defn" "defn-" "defmacro" "defmacro-" "let" "do" "if" "when" "unless" "cond" "case" "match" "loop" "each" "eachp" "for" "while" "try" "error" "import" "use" "require" "true" "false" "nil" "and" "or" "not"])
(def- janet-stdlib ["map" "filter" "reduce" "string" "string/split" "string/join" "string/trim" "string/find" "array/push" "get" "get-in" "put" "merge" "keys" "values" "length" "print" "printf" "pp" "slurp" "spit"])
(def- janet-symbol-rules [["(defn " "function"] ["(defn- " "function"] ["(defmacro " "function"] ["(def " "constant"] ["(var " "variable"]])
(def- janet-import-prefixes ["(import " "(use " "(require "])

(lang-intel/define "janet"
  {:keywords janet-keywords
    :completions (janet-intel/context-completions "janet" janet-stdlib)
    :formatter (fn [text &] (janet-format/sexp text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "janet" buf path text janet-symbol-rules janet-import-prefixes))
    :hover (janet-intel/hover-with-ast "janet")
    :inspections [(janet-intel/todo-inspection "janet")
                  (janet-intel/trailing-ws-inspection "janet")]
    :intentions [(janet-intel/flip-eq-intention "janet")
                 (janet-intel/doc-comment-intention "janet" "#")]})
