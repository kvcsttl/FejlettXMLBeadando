xquery version "3.1";
import schema default element namespace "" at "langs.xsd";

(: Kiszedjük, hogy adott nyelven hány könyv létezik :)

let $data := json-doc("drama_books.json")
return
    validate {
        <languageStats>
            {
                for $l in $data?*?languages?*
                    group by $code := $l
                    order by count($l) descending
                return
                    <lang
                        code="{$code}"
                        count="{count($l)}"/>
            }
        </languageStats>
    }