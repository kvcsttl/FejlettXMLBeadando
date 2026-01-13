xquery version "3.1";

(: Visszaadja a legkorábban született szerző nevét és évét. :)

let $data := json-doc("drama_books.json")

let $years := $data?*?authors?*?birth_year

let $min-year := min($years)

let $author-name := ($data?*?authors?*[?birth_year = $min-year])[1]?name

return
    concat($author-name, ", ", $min-year)