xquery version "3.1";

(: Visszaadja, hogy hány szerző szerepel a listában :)

let $data := json-doc("drama_books.json")

return
    count(distinct-values($data?*?authors?*?name))