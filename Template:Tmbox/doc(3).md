This is the , or **talk page message box**, meta-template. This template
is called by other templates to give a consistent structure and
appearance to boilerplate messages used on talk pages across the
project. It *may* be called directly on a talk page in order to present
a one-off message in the same format as boilerplate messages, but this
is non-standard (if a message is important enough to be presented in
this form, you should consider creating a separate template so that it
is easily available to other editors). Tmbox offers several different
colors for different purposes, provides default images if no image
parameter is given, and has some other pleasant features. This template
works similarly to and uses the same parameters.

This template should not be used for WikiProject banners. Such banners
have special programming constraints that merit their own
meta-templates. See the "See also" section below for links.

### Suggested style standard

The types of talkpage messageboxes follow the same naming convention as
the boxes for all other namespaces, but the type of any particular
talkpage messagebox may not be as obvious as in other namespaces. When
deciding on the type to use for a talkpage messagebox, please consider
the following guidelines:

- **speedy** should *only* be used for [speedy deletion
  templates](:Category:Speedy_deletion_templates "wikilink").
- **delete** should *only* be used for templates relating to *ongoing*
  deletion discussions. Please do *not* use this type just to get a red
  border for a messagebox.
- **content** and **style** should be used for warnings and alerts. Use
  **content** (which has an orange border) for more important and
  immediate alerts, and **style** (yellow border) for less important
  warnings. Messageboxes of these types should ideally be *transitory*:
  they should not be expected to remain on a talkpage indefinitely.
- **move** and **protection** should only be used for messageboxes
  relating to moves and merges, and page protection, respectively.
- The **notice** type should be used for the majority of talkpage
  messageboxes; those that are intended to convey or summarise
  information. If a talkpage messagebox does not obviously fit into one
  of the other types, it is probably a notice type.

### Usage

Simple usage example:

    {{tmbox | text = Some text.}}

Complex example:

    {{tmbox
    | type      = style
    | image     = [[Image:Emblem-question-yellow.svg|40px]]
    | style     = width: 400px;
    | textstyle = color: red; font-weight: bold; font-style: italic;
    | text      = The message body text.
    }}

### Talk page message box types

The following examples use different **type** parameters but use no
image parameters thus they use the default images for each type.

### Special

Some other parameter combinations.

### Parameters

List of all parameters:

    {{tmbox
    | type  = speedy / delete / content / style / notice / move / protection
    | image = none / [[Image:Some_image.svg|40px]]
    | imageright = [[Image:Some_image.svg|40px]]
    | style = CSS values
    | textstyle = CSS values
    | text  = The message body text.
    | small = {{{small|}}} / yes
    | smallimage = none / [[Image:Some_image.svg|30px]]
    | smallimageright = none / [[Image:Some_image.svg|30px]]
    | smalltext  = A shorter message body text.
    }}

**type**


If no **type** parameter is given the template defaults to type
**notice**. That means it gets a gray border.

**image**


**No parameter** = If no **image** parameter is given the template uses
a default image. Which default image it uses depends on the **type**
parameter.

**An image** = Should be an image with usual wiki notation. 40px - 50px
width are usually about right depending on the image height to width
ratio. (But the message box can handle images of any size.) For example:


`image = [[Image:Crystal_package_settings.png|40px]]`

**none** = Means that no image is used.

**imageright**


**No parameter** = If no **imageright** parameter is given then no image
is shown on the right side.

**An image** = Should be an image with usual wiki notation. 40px - 50px
width are usually about right depending on the image height to width
ratio. (But the message box can handle images of any size.) For example:


`imageright = [[Image:Nuvola_apps_bookcase.png|40px]]`

**Anything** = Any other object that you want to show on the right side.

**style**


Optional [CSS](Cascading_Style_Sheets "wikilink") values used by the
entire message box table. Without quotation marks `" "` but with the
ending semicolons `;`. For example:


`style = margin-bottom: 0.5em;`

**textstyle**


Optional [CSS](Cascading_Style_Sheets "wikilink") values used by the
text cell. For example:


`textstyle = text-align: center;`

**text**


The message body text.

#### The small parameters

**small**


**yes** = Makes it a smaller right floating message box. This also makes
the default images smaller. Note that any data fed to the
**smallimage**, **smallimageright** and **smalltext** parameters is only
used if "small=yes". To make it so your template also understands the
small parameter you can use this code:


`small = {{{small|}}}`

**smallimage**


**No parameter** = If no **smallimage** parameter is given then this
template falls back to use the **image** parameter. If the **image**
parameter also is empty then a small default image is used.

**An image** = Should be an image with usual wiki notation. 30px width
is usually about right. For example:


`smallimage = [[Image:Crystal_package_settings.png|30px]]`

**none** = Means that no image is used. This overrides any image fed to
**image**, when "small=yes".

**smallimageright**


**No parameter** = If no **smallimageright** parameter is given then
this template falls back to use the **imageright** parameter. If the
**imageright** parameter also is empty then no image is shown on the
right side.

**An image** = Should be an image with usual wiki notation. 30px width
is usually about right. For example:


`smallimageright = [[Image:Nuvola_apps_bookcase.png|30px]]`

**Anything** = Any other object that you want to show on the right side.

**none** = Means that no right side image is used. This overrides any
image fed to **imageright**, when "small=yes".

**smalltext**


A shorter version of the message body text. If no **smalltext**
parameter is given then this template falls back to use the **text**
parameter.

### Technical details

If you need to use special characters in the text parameter then you
need to escape them like this:

    {{tmbox
    | text  = <div>
    Equal sign = and a start and end brace { } work fine as they are.
    But here is a pipe {{!}} and two end braces <nowiki>}}</nowiki>.
    And now a pipe and end braces <nowiki>|}}</nowiki>.
    </div>
    }}

and two end braces }}. And now a pipe and end braces \|}}.

</div>

}}

This template uses the tmbox CSS classes in
[MediaWiki:Common.css](MediaWiki:Common.css "wikilink") for most of its
looks, thus it is fully skinnable.

This template calls which holds most of the code for , while itself does
parameter preprocessing.

Internally this meta-template uses HTML markup instead of wiki markup
for the table code. That is the usual way we make meta-templates since
wiki markup has several drawbacks. For instance it makes it harder to
use [parser functions](m:Help:ParserFunctions "wikilink") and special
characters in parameters.

For more technical details see the [talk
page](Template_talk:Tmbox "wikilink"). Since this template works almost
exactly like , , and their talk pages and related pages might also
contain more details.

### See also

Similar templates:

-

Other pages:

- [Wikipedia:Talk page
  templates](Wikipedia:Talk_page_templates "wikilink") – The guideline
  specifying the styles for talk page message boxes.

WikiProject banners:

- and – A system for collapsing, wrapping and creating WikiProject
  banners.

- – Another system for collapsing WikiProject banners.

<includeonly>{{#ifeq:\|sandbox\|\|

}}</includeonly>

[](Category:Wikipedia_metatemplates "wikilink")
[Talk_namespace_templates](Category:Talk_namespace_templates "wikilink")