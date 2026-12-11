{% if page.dir == '/' %}{% assign root = '' %}{% else %}{% assign root = '../' %}{% endif %}
{% assign excludexml = site.data.info.excludexml | downcase | slice: 0 %}
{% assign excludejson = site.data.info.excludejson | downcase | slice: 0 %}
{% assign excludettl = site.data.info.excludettl | downcase | slice: 0 %}

Packages:

* [R5 package]({{root}}package.tgz)
* [R4 package]({{root}}ihe.pharm.mpd.r4.tgz)


Download the entire implementation guide [here]({{root}}full-ig.zip)

|                     | XML{% unless excludexml == 'y' %}{% endunless %} | JSON{% unless excludejson == 'y' %}{% endunless %} | Turtle{% unless excludettl == 'y' %}{% endunless %} |
|---------------------|--------------------------------------------------|----------------------------------------------------|------------------------------------------------------|
| **Artifact Definitions** | {% unless excludexml == 'y' %}[XML]({{root}}definitions.xml.zip){% endunless %} | {% unless excludejson == 'y' %}[JSON]({{root}}definitions.json.zip){% endunless %} | {% unless excludettl == 'y' %}[Turtle]({{root}}definitions.ttl.zip){% endunless %} |
| **Examples**             | {% unless excludexml == 'y' %}[XML]({{root}}examples.xml.zip){% endunless %} | {% unless excludejson == 'y' %}[JSON]({{root}}examples.json.zip){% endunless %} | {% unless excludettl == 'y' %}[Turtle]({{root}}examples.ttl.zip){% endunless %} |


