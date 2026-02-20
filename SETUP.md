# Setup Instructions

# 🚀 Two Ways to Run the Project

You can choose **one of the following methods**:

* ✅ **Option A — Fully Automated (Recommended):**
* ✅ **Option B — Manual Setup (Terminal only):**

Both are fully described below.

# ✅ OPTION A — FULLY AUTOMATED SETUP (Recommended)

**Simply double-click:** `bootstrap.bat`

This will automatically:

1. Download and install `uv.exe` **inside your project folder**
2. Create a virtual environment `.venv` (with Python downloaded locally)
3. Install all dependencies (`uv sync`)
4. **Automatically launch the Movie Recommendation System dashboard.**

After the first setup, whenever you want to run the program again,
**Simply double-click:** `run.bat`.

After this finishes, your project will look like:

movie-recommendation-system/
├── .venv/
├── uv.exe
├── movies_dict.pkl
├── similarity.pkl
├── movies.pkl
├── uv.lock
├── bootstrap.bat
├── run.bat
└── (rest of your project files)


## Important
> In this automated method, you **do NOT need to install Python or UV system-wide**.
> Everything is downloaded and configured locally inside your project folder.

This application uses **Streamlit** for its dashboard UI, which will run automatically using the Python inside `.venv`.

# ✅ OPTION B — MANUAL SETUP (Terminal Only)

## Prerequisites (for manual setup)
* Python 3.10 or later
* UV package manager: https://github.com/astral-sh/uv

## Follow the below steps:
### 1. Create Virtual Environment
```bash
uv venv --python 3.11
```

### 2. Activate Virtual Environment

**macOS/Linux:**
```bash
source .venv/bin/activate
```

**Windows (PowerShell / CMD):**
```cmd
.venv\Scripts\activate
```

### 3. Install Dependencies
```bash
uv sync
```

### 4. Run the Preprocessing program to create .pkl files.
```bash
python preprocess.py
```

### 5. Run the Streamlit Application
```bash
streamlit run app.py
```

## Project Structure

movie-recommendation-system/
│
├── app.py                          # Main Streamlit application (UI + recommendation logic)
├── preprocess.py                   # Data Processing of raw dataset
├── movies_dict.pkl                 # Preprocessed movie metadata used for recommendations
├── similarity.pkl                  # Cosine similarity matrix for fast movie matching
├── movies.pkl                      # Original processed dataset used during training and feature engineering
├── bootstrap.bat                   # Automated first-time setup (uv + virtual environment + dependencies)
├── run.bat                         # Quick run script to launch the app after setup
├── pyproject.toml                  # Project configuration and dependency management using uv
├── README.md                       # Project overview, features, and documentation
├── QUICKSTART_UI.md                # Visual guide explaining UI elements and interactions
├── SETUP.md                        # Detailed setup and installation instructions (automatic + manual)
├── LICENSE                         # MIT license file defining usage and distribution rights
├── movies-recommender-system.ipynb # Jupyter Notebook for data preprocessing, model building, and experimentation
├── tmdb_5000_credits.csv           # Raw dataset containing cast and crew information
├── tmdb_5000_movies.csv            # Raw dataset containing movie metadata (genres, overview, etc.)
└── .gitignore                      # Files and folders excluded from version control (e.g., .venv, cache)

# Datasets
**Refer Website: `https://www.kaggle.com/datasets/tmdb/tmdb-movie-metadata`**

# For Preprocessing of Dataset:
**Refer `movies-recommender-system.ipynb`**

# Troubleshooting

## UV Not Found (Manual Setup)
Install UV:
```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

## Python Version Issues
Check your Python version:
```bash
python --version
```

Then activate and install dependencies:
```bash
uv sync
```

## Streamlit Not Found
Make sure dependencies are installed:
```bash
uv sync
```

Then activate environment:
```bash
source .venv/bin/activate   # macOS/Linux
# OR
.venv\Scripts\activate      # Windows
```

## Posters Not Loading
This application uses the TMDB API. Ensure:

* Your internet connection is active
* The API key in app.py is valid
* No firewall is blocking the API request

## Port Already in Use
If Streamlit port 8501 is busy:
```bash
streamlit run app.py --server.port 8502
```

## Configuration
You can modify the application behavior inside app.py:

* Number of recommended movies
* Similarity logic
* UI layout and design
* TMDB API key
* Poster resolution

## Development
Install development dependencies:
```bash
uv sync --extra dev
```

## Add New Dependencies
```bash
uv add package-name
```
## Summary — Which file should you run?

| Scenario                             | What to run         |
| ------------------------------------ | ------------------- |
| **First time / New PC / No `.venv`** | `bootstrap.bat`     |
| **Every time after setup**           | `run.bat`           |
| **If you prefer terminal only**      | Follow **Option B** |

**End of SETUP.md**
