xquery version "3.1";
import schema default element namespace "" at "titles.xsd";

(: Kiszedjük azokat a könyvcímeket, amelyek tartalmazzák a 'Comedy' szót :)

let $data := json-doc("drama_books.json")

let $hasComedy :=
for $book in $data?*
    where contains(lower-case($book?title), "comedy")
    order by $book?title
return
    $book?title

return
    validate {
        <titleCatalog
            totalItems="{count($hasComedy)}">
            {
                for $title in $hasComedy
                return
                    <title>{$title}</title>
            }
        </titleCatalog>
    }