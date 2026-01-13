xquery version "3.1";
import schema default element namespace "" at "authors.xsd";

(: Kiszedjük az összes szerzőt, ahol van születési év, 1899 után születtek, és név szerint csoportosítjuk :)

let $data := json-doc("drama_books.json")
let $authors := for $book in $data?*
for $auth in $book?authors?*
return
    $auth

return
    validate {
        <allAuthor>
            {
                for $a in $authors
                    where exists($a?birth_year) and $a?birth_year>1899
                    group by $name := $a?name
                    order by $name
                return
                    <author>
                        <name>{$name}</name>
                        <birthYear>{($a?birth_year)[1]}</birthYear>
                    </author>
            }
        </allAuthor>
    }