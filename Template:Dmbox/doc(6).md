This is the or **disambiguation footer message box** meta-template.

It is used to build disambiguation and [set index
article](Wikipedia:Disambiguation#Set_index_articles "wikilink") boxes,
such as and .

This template works similarly to and mostly uses the same parameters.
The main differences are that this box uses the disambiguation style and
only has two "type" settings.

### Usage

Simple usage example:

    {{dmbox | text = Some text.}}

    {{dmbox | type = setindex | text = Some text.}}

Complex example:

    {{dmbox
    | type      = setindex
    | image     = {{nowrap| [[Image:Schooner.svg|30px]] [[Image:List_gray.svg|30px]] }}
    | textstyle = color: red; font-weight: bold; font-style: normal;
    | text      = The message body text.
    }}

Some other parameter combinations:

### Parameters

List of all parameters:

    {{dmbox
    | type  = disambig / setindex
    | image = none / [[Image:Some_image.svg|40px]]
    | imageright = [[Image:Some_image.svg|40px]]
    | style = CSS values
    | textstyle = CSS values
    | text  = The message body text.
    | nocat = {{{nocat|}}} / true
    }}

**type**


If no **type** parameter is given the template defaults to type
**disambig**.

**disambig** = Makes it so the is displayed when editing a page with
this template on. (Means that this template internally sets the CSS id
"disambigbox". The id is used by the javascript in
[MediaWiki:Common.js](MediaWiki:Common.js "wikilink") to determine if a
page is a disambiguation page or not.) And adds [:Category:All
disambiguation pages](:Category:All_disambiguation_pages "wikilink") and
[:Category:All article disambiguation
pages](:Category:All_article_disambiguation_pages "wikilink").

<!-- -->


**setindex** = Does *not* trigger the when editing a page. (Because this
instead sets the CSS id "setindexbox".) And adds [:Category:All set
index articles](:Category:All_set_index_articles "wikilink").

**nocat**


**true** = Stops this template from categorizing. Useful for instance
when only testing or demonstrating this template. Templates that use
this template should forward **nocat**, so they too understand nocat. So
always add this:


`nocat = {{{nocat|}}}`

**image**


**No parameter** = If no **image** parameter is given, the template uses
the default disambig or setindex image, depending on the **type**
parameter.

**An image** = Should be an image with usual wiki notation. 30px - 50px
width are usually about right depending on the image height to width
ratio. (But the message box can handle images of any size.) For example:


`image = [[Image:Schooner.svg|30px]]`

**none** = Means that no image is used.

**imageright**


**No parameter** = If no **imageright** parameter is given then no image
is shown on the right side.

**An image** = Should be an image with usual wiki notation. 30px - 50px
width are usually about right depending on the image height to width
ratio. (But the message box can handle images of any size.) For example:


`imageright = [[Image:Nuvola_apps_bookcase.png|40px]]`

**Anything** = Any other object that you want to show on the right side.

**style**


Optional [CSS](Cascading_Style_Sheets "wikilink") values used by the
entire message box table. Without quotation marks `" "` but with the
ending semicolons `;`. For example:


`style = margin-bottom: 0.2em;`

**textstyle**


Optional [CSS](Cascading_Style_Sheets "wikilink") values used by the
text cell. For example:


`textstyle = text-align: center;`

**text**


The message body text. This message box has *italic* text as default,
thus no need to manually set that.

### Technical details

This template currently uses hard coded styles and class names. Later it
will only use CSS classes making it easier to skin. (In the meantime it
can be skinned by using the "`!important`" keyword.)

If you need to use special characters in the text parameter then you
need to escape them like this:

    {{dmbox
    | text  = <div>
    Equal sign = and a start and end brace { } work fine as they are.
    But here is a pipe {{!}} and two end braces <nowiki>}}</nowiki>.
    And now a pipe and end braces <nowiki>|}}</nowiki>.
    </div>
    }}

and two end braces }}. And now a pipe and end braces \|}}.

</div>

}}

Internally, this meta-template uses HTML markup instead of wiki markup
for the table code. That is the usual way we make meta-templates since
wiki markup has several drawbacks. For instance it makes it harder to
use [parser functions](m:Help:ParserFunctions "wikilink") and special
characters in parameters.

For more technical details see the [talk
page](Template_talk:Dmbox "wikilink"). Since this template works almost
exactly like , , , and their talk pages and related pages might also
contain more details.

### See also

Other pages:

- [Wikipedia:Disambiguation](Wikipedia:Disambiguation "wikilink") – Also
  has a section explaining [set index
  articles](Wikipedia:Disambiguation#Set_index_articles "wikilink").
- [Wikipedia:WikiProject
  Disambiguation](Wikipedia:WikiProject_Disambiguation "wikilink")
- [MediaWiki:Disambiguationspage](MediaWiki:Disambiguationspage "wikilink")
  – Should list all disambiguation message boxes, so that some automatic
  tools can know what pages are disambiguation pages. Now also has a
  separate list with all set index message boxes, so some tools can know
  what pages are set index articles.

<!-- -->

- – The generic disambiguation message box.

- – The generic set index article message box.

<includeonly>{{#ifeq:\|sandbox\|\|

}}</includeonly>

[Category:Wikipedia
metatemplates](Category:Wikipedia_metatemplates "wikilink")
[Disambiguation_message_boxes](Category:Disambiguation_message_boxes "wikilink")
[Set_index_article_templates](Category:Set_index_article_templates "wikilink")