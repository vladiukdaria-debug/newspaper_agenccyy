# Newspaper Agency

Newspaper Agency is a Django-based web application for managing newspaper publications, topics, and editorial staff.

The application provides functionality for browsing and managing newspapers, topics, and redactors. Public users can view available content, while authenticated users can create, update, and delete records.

## Features

* Browse newspaper publications
* Manage newspaper topics
* Manage redactors
* Custom Django user model for redactors
* Create, update, and delete newspapers
* Create, update, and delete topics
* Create, update, and delete redactors
* Search newspapers by title
* Search redactors by username
* Pagination for list pages
* Authentication using Django's built-in authentication system
* Django Admin integration
* Optimized database queries with `select_related()` and `prefetch_related()`
* Automated tests for models, forms, views, authentication, and search

## Technologies Used

* Python
* Django 6
* SQLite
* Django ORM
* HTML
* CSS

## Data Models

### Topic

Represents a category for newspaper publications.

Fields:

* `name` - unique topic name

### Redactor

A custom Django user model based on `AbstractUser`.

Additional field:

* `years_of_experience` - number of years of professional experience

A redactor can be associated with multiple newspapers.

### Newspaper

Represents a newspaper publication.

Fields:

* `title` - newspaper title
* `content` - publication content
* `published_date` - publication date
* `topic` - related topic
* `publishers` - redactors associated with the publication

## Model Relationships

* One Topic can have multiple Newspapers.
* Each Newspaper belongs to one Topic.
* One Newspaper can have multiple Redactors.
* One Redactor can be associated with multiple Newspapers.

## Project Structure

```text
newspaper_agency/
│
├── manage.py
├── requirements.txt
│
├── news_agency/
│   ├── settings.py
│   ├── urls.py
│   ├── asgi.py
│   └── wsgi.py
│
├── newsroom/
│   ├── admin.py
│   ├── forms.py
│   ├── models.py
│   ├── tests.py
│   ├── urls.py
│   └── views.py
│
└── templates/
```

## Installation

Clone the repository:

```bash
git clone https://github.com/vladiukdaria-debug/newspaper_agency.git
cd newspaper_agency
```

Create a virtual environment:

```bash
python -m venv venv
```

Activate the virtual environment.

Windows:

```bash
venv\Scripts\activate
```

macOS or Linux:

```bash
source venv/bin/activate
```

Install the project dependencies:

```bash
pip install -r requirements.txt
```

## Environment Variables

The project requires the `SECRET_KEY` environment variable.

For local development, `DEBUG` can also be enabled.

Windows PowerShell:

```powershell
$env:SECRET_KEY="your-secret-key"
$env:DEBUG="True"
```

macOS or Linux:

```bash
export SECRET_KEY="your-secret-key"
export DEBUG="True"
```

Do not store a real production secret key directly in the repository.

## Database Setup

Apply database migrations:

```bash
python manage.py migrate
```

Create a superuser:

```bash
python manage.py createsuperuser
```

## Running the Project

Start the development server:

```bash
python manage.py runserver
```

Open the application in your browser:

```text
http://127.0.0.1:8000/
```

## Authentication

The application uses Django's built-in authentication system.

Public users can access:

* Home page
* Newspaper list and detail pages
* Topic list and detail pages
* Redactor list and detail pages

Authenticated users can additionally:

* Create records
* Update records
* Delete records

Login page:

```text
/accounts/login/
```

Admin panel:

```text
/admin/
```

## Search

Newspapers can be searched by title using the `title` query parameter.

Example:

```text
/newspapers/?title=Bitcoin
```

Redactors can be searched by username using the `username` query parameter.

Example:

```text
/redactors/?username=editor
```

## Testing

Run the test suite with:

```bash
python manage.py test
```

The tests cover:

* Model string representations
* Model relationships
* Absolute URLs
* Form validation
* Public page availability
* Newspaper search
* Redactor search
* Authentication requirements
* Protected CRUD pages

## Main Routes

| Route                 | Description        |
| --------------------- | ------------------ |
| `/`                   | Home page          |
| `/newspapers/`        | Newspaper list     |
| `/newspapers/create/` | Create a newspaper |
| `/topics/`            | Topic list         |
| `/topics/create/`     | Create a topic     |
| `/redactors/`         | Redactor list      |
| `/redactors/create/`  | Create a redactor  |
| `/accounts/login/`    | Login page         |
| `/admin/`             | Django Admin panel |

## Project Highlights

The project demonstrates the following Django concepts:

* Custom user models
* One-to-many relationships
* Many-to-many relationships
* Class-based views
* CRUD operations
* Authentication
* Model forms
* Search and filtering
* Pagination
* Django Admin customization
* Query optimization
* Automated testing
* Environment-based project configuration

## Author

vladiukdaria-debug

## Demo

Deployed project:
https://newspaper-agenccyy.onrender.com/

Test user:
- Username: reviewer
- Password: Reviewer2026!
- 