from django.shortcuts import render,redirect
from django.contrib import messages
from .forms import TopicForm, EntryForm,RegisterForm
from .models import Topic,Entry
from django.contrib.auth import authenticate, login
from django.contrib.auth.models import User

def home(request):
    """Home page view."""
    recent_topics = Topic.objects.order_by('-date_added')#[:5]  # Get 5 most recent topics
    context = {'recent_topics': recent_topics}
    return render(request, 'home.html', context)

def topics(request):
    topics = Topic.objects.order_by('date_added')
    context = {'topics' : topics}
    return render(request,'topics.html',context)

def topic(request, topic_id):
    """Show a single topic and all its entries."""
    topic = Topic.objects.get(id=topic_id)
    entries = topic.entry_set.order_by('-date_added')
    context = {'topic': topic, 'entries': entries}
    return render(request, 'topic.html', context)

def new_topic(request):
    if request.method == "POST":
        form = TopicForm(request.POST)
        if form.is_valid():
            form.save()
            messages.success(request, "Your Topic Saved Successfully")
            return redirect('topics')
        messages.error(request, "Invalid data")
    form = TopicForm()
    return render(request, 'new_topic.html', {'form': form})


def new_entry(request, topic_id):
    """Add a new entry for a particular topic."""
    topic = Topic.objects.get(id = topic_id)
    if request.method == 'POST':
        
        # POST data submitted; process data.
        
        form = EntryForm(data=request.POST)
        if form.is_valid():
            new_entry = form.save(commit=False)
            new_entry.topic = topic
            new_entry.save()
            return redirect('topic', topic_id=topic_id)
    form = EntryForm()
    
   # Display a blank or invalid form.
   
    context = {'topic': topic, 'form': form}
    return render(request, 'new_entry.html', context)

def edit_entry(request, entry_id):
    """Edit an existing entry."""
    entry = Entry.objects.get(id=entry_id)
    topic = entry.topic
    if request.method != 'POST':
        # Initial request; pre-fill form with the current entry.
       form = EntryForm(instance=entry)
    else:
        # POST data submitted; process data.
        form = EntryForm(instance=entry, data=request.POST)
        if form.is_valid():
            form.save()
            return redirect('topic', topic_id=topic.id)
    context = {'entry': entry, 'topic': topic, 'form': form}
    return render(request, 'edit_entry.html', context)
    


# def register(request):
#     if request.method == "POST":
#         username = request.POST.get('username', '').strip()
#         email = request.POST.get('email', '').strip()
#         password = request.POST.get('password')
#         password2 = request.POST.get('password2')

#         # ✅ Check empty fields
#         if not username or not email or not password:
#             messages.error(request, "All fields are required")
#             return redirect('register')

#         # ✅ Password match
#         if password != password2:
#             messages.error(request, "Passwords do not match")
#             return redirect('register')

        # # ✅ Username exists
        # if User.objects.filter(username=username).exists():
        #     messages.error(request, "Username already exists")
        #     return redirect('register')

        # # ✅ Email exists
        # if User.objects.filter(email=email).exists():
        #     messages.error(request, "Email already exists")
        #     return redirect('register')

        # # ✅ Password strength (basic)
        # if len(password) < 6:
        #     messages.error(request, "Password must be at least 6 characters")
        #     return redirect('register')

        # # ✅ Create user
        # user = User.objects.create_user(
        #     username=username,
        #     email=email,
        #     password=password
        # )

    #     login(request, user)
    #     messages.success(request, "Registration successful! Welcome!")
    #     return redirect('topics')

    # return render(request, 'register.html')


def register(request):
    if request.user.is_authenticated:
        return redirect('home')

    if request.method == "POST":
        form = RegisterForm(request.POST)

        if form.is_valid():
            user = form.save(commit=False)
            user.set_password(form.cleaned_data['password'])  # 🔐 hash password
            user.save()

            login(request, user)
            messages.success(request, "Registration successful!")
            return redirect('home')
        else:
            messages.error(request, "Please fix the errors below")

    else:
        form = RegisterForm()

    return render(request, 'register.html', {'form': form})

