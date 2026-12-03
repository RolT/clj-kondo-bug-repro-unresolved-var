(ns bug.foo
  (:require [bug.bar :as bar]
            [malli.core :as m]))

(m/=> bar :any)