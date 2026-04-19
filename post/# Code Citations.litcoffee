# Code Citations

## License: unknown
https://github.com/chenyue0102/mytestchenyue/blob/558d8cbbc839f3b2fdb8921cd2ee35e1eab22e46/python/project/test_model/topic.html

```
{% extends 'base.html' %}
{% block content %}
 <p>Topic: {{ topic }}</p>
<p>Entries:</p>
<p>
<a href="{% url 'new_entry' topic.id %}">Add new entry</a>
</p>
 <ul>
 {% for entry in entries %}
<li>
 <p>{{ entry.date_added|date:'M d, Y H:i' }}</p>
 <p>{{ entry.text|linebreaks }}</p>
 <p>
<a href="{% url 'edit_entry' entry.id %}">Edit entry</a>
</p>
</li>
 {% empty %}
<li>There are no entries for this topic yet.</li>
{% endfor %}
</ul>
{% endblock content %
```


## License: unknown
https://github.com/nflondo/myprog/blob/f3fff489426011042eca8449bef483d9d2197ac3/python/crash_course/learning_log/learning_logs/templates/learning_logs/topic.html

```
{% extends 'base.html' %}
{% block content %}
 <p>Topic: {{ topic }}</p>
<p>Entries:</p>
<p>
<a href="{% url 'new_entry' topic.id %}">Add new entry</a>
</p>
 <ul>
 {% for entry in entries %}
<li>
 <p>{{ entry.date_added|date:'M d, Y H:i' }}</p>
 <p>{{ entry.text|linebreaks }}</p>
 <p>
<a href="{% url 'edit_entry' entry.id %}">Edit entry</a>
</p>
</li>
 {% empty %}
<li>There are no entries for this topic yet.</li>
{% endfor %}
</ul>
{% endblock content %
```


## License: unknown
https://github.com/maximdv34/learn_dir/blob/20ede78b22f569e191e5004279e1711e6a50e539/Learning%20Log/learning_log/learning_logs/templates/topic.html

```
{% extends 'base.html' %}
{% block content %}
 <p>Topic: {{ topic }}</p>
<p>Entries:</p>
<p>
<a href="{% url 'new_entry' topic.id %}">Add new entry</a>
</p>
 <ul>
 {% for entry in entries %}
<li>
 <p>{{ entry.date_added|date:'M d, Y H:i' }}</p>
 <p>{{ entry.text|linebreaks }}</p>
 <p>
<a href="{% url 'edit_entry' entry.id %}">Edit entry</a>
</p>
</li>
 {% empty %}
<li>There are no entries for this topic yet.</li>
{% endfor %}
</ul>
{% endblock content %
```


## License: unknown
https://github.com/ghousekw/LearningLogs/blob/b0dce7f27034ce206013dbf4d958076f82b07b25/Django/LearningLogs/learning_log/logs_app/templates/logs_app/topic.html

```
{% extends 'base.html' %}
{% block content %}
 <p>Topic: {{ topic }}</p>
<p>Entries:</p>
<p>
<a href="{% url 'new_entry' topic.id %}">Add new entry</a>
</p>
 <ul>
 {% for entry in entries %}
<li>
 <p>{{ entry.date_added|date:'M d, Y H:i' }}</p>
 <p>{{ entry.text|linebreaks }}</p>
 <p>
<a href="{% url 'edit_entry' entry.id %}">Edit entry</a>
</p>
</li>
 {% empty %}
<li>There are no entries for this topic yet.</li>
{% endfor %}
</ul>
{% endblock content %
```


## License: unknown
https://github.com/cromartie1020/newuser11/blob/7c70733a6653e9718c8cf98f9380adfe96bed8d0/newuser1/learning/templates/learning/topic.html

```
{% extends 'base.html' %}
{% block content %}
 <p>Topic: {{ topic }}</p>
<p>Entries:</p>
<p>
<a href="{% url 'new_entry' topic.id %}">Add new entry</a>
</p>
 <ul>
 {% for entry in entries %}
<li>
 <p>{{ entry.date_added|date:'M d, Y H:i' }}</p>
 <p>{{ entry.text|linebreaks }}</p>
 <p>
<a href="{% url 'edit_entry' entry.id %}">Edit entry</a>
</p>
</li>
 {% empty %}
<li>There are no entries for this topic yet.</li>
{% endfor %}
</ul>
{% endblock content %
```


## License: unknown
https://github.com/namank11/learning-partner/blob/cf1c53c915b7c189b3d64052c2bf78af6c723789/learning_partners/templates/learning_partners/topic.html

```
{% extends 'base.html' %}
{% block content %}
 <p>Topic: {{ topic }}</p>
<p>Entries:</p>
<p>
<a href="{% url 'new_entry' topic.id %}">Add new entry</a>
</p>
 <ul>
 {% for entry in entries %}
<li>
 <p>{{ entry.date_added|date:'M d, Y H:i' }}</p>
 <p>{{ entry.text|linebreaks }}</p>
 <p>
<a href="{% url 'edit_entry' entry.id %}">Edit entry</a>
</p>
</li>
 {% empty %}
<li>There are no entries for this topic yet.</li>
{% endfor %}
</ul>
{% endblock content %
```


## License: unknown
https://github.com/christian-saldana/Learning-Log/blob/da8d76fc413b83770909f34101cced0febfb42c3/templates/pages/topic.html

```
{% extends 'base.html' %}
{% block content %}
 <p>Topic: {{ topic }}</p>
<p>Entries:</p>
<p>
<a href="{% url 'new_entry' topic.id %}">Add new entry</a>
</p>
 <ul>
 {% for entry in entries %}
<li>
 <p>{{ entry.date_added|date:'M d, Y H:i' }}</p>
 <p>{{ entry.text|linebreaks }}</p>
 <p>
<a href="{% url 'edit_entry' entry.id %}">Edit entry</a>
</p>
</li>
 {% empty %}
<li>There are no entries for this topic yet.</li>
{% endfor %}
</ul>
{% endblock content %
```


## License: unknown
https://github.com/chenyue0102/mytestchenyue/blob/558d8cbbc839f3b2fdb8921cd2ee35e1eab22e46/python/project/test_model/new_entry.html

```
.html" %}
{% block content %}
 <p><a href="{% url 'topic' topic.id %}">{{ topic }}</a></p>
<p>Add a new entry:</p>
 <form action="{% url 'new_entry' topic.id %}" method='post'>
{% csrf_token %}
{{ form.as_p }}
<button name='submit'>Add entry</button>
</form>
{% endblock content
```


## License: unknown
https://github.com/BENZJ/PythonStrudyDemo/blob/9a7aff8891fb6ad0cdd63aaf13f3062f73443bc1/Django/learning_log/templates/learning_log/new_entry.html

```
.html" %}
{% block content %}
 <p><a href="{% url 'topic' topic.id %}">{{ topic }}</a></p>
<p>Add a new entry:</p>
 <form action="{% url 'new_entry' topic.id %}" method='post'>
{% csrf_token %}
{{ form.as_p }}
<button name='submit'>Add entry</button>
</form>
{% endblock content
```


## License: unknown
https://github.com/christian-saldana/Learning-Log/blob/da8d76fc413b83770909f34101cced0febfb42c3/templates/pages/new_entry.html

```
.html" %}
{% block content %}
 <p><a href="{% url 'topic' topic.id %}">{{ topic }}</a></p>
<p>Add a new entry:</p>
 <form action="{% url 'new_entry' topic.id %}" method='post'>
{% csrf_token %}
{{ form.as_p }}
<button name='submit'>Add entry</button>
</form>
{% endblock content
```

