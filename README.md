# Movie-Recommendation-System
A machine learning-based system that recommends movies, built using natural language processing and cosine similarity on movie metadata, with Streamlit for an interactive interface and TMDB API integration for movie posters.

## Features

- 🎯 **Content-based recommendation** using cosine similarity
- 🧠 **Machine learning powered suggestions** based on movie metadata
- 🎥 **Poster fetching** using TMDB API
- ⚡ **Fast recommendations** with precomputed similarity matrix
- 🔍 **Interactive movie selection** with dropdown UI
- 🌐 **Real-time API integration** for movie posters
- 🎨 **Modern Streamlit UI** with responsive layout
- 📦 **Automated setup** using uv and virtual environments
- 🛠️ **Production-ready project structure**
- ☁️ **Cloud and Docker deployment ready**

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


### Setup
**Refer `SETUP.md` file.**

### Workflow

1. **Select Movie** – Choose a movie from the dropdown list
2. **Recommendation Engine** – ML model finds similar movies
3. **Poster Fetching** – TMDB API retrieves movie posters
4. **Results Display** – Top 5 recommended movies shown visually

## How It Works

### 1. Feature Engineering
Movie metadata such as genres, keywords, cast, and crew are cleaned and transformed into a structured format. Text processing and vectorization are applied to create meaningful feature representations.

### 2. Similarity Computation
A cosine similarity matrix is generated using the transformed features. This matrix is precomputed and stored to ensure fast recommendations during runtime.

### 3. Recommendation Algorithm
The system compares the selected movie with all others and returns the most similar ones based on cosine similarity scores.

### 4. API Integration
The TMDB API dynamically fetches movie posters, enhancing the user experience with visual results.

### 5. Fast Inference
Since similarity is precomputed, recommendations are generated instantly without heavy runtime processing.

## Technical Stack

- **Python**
- **Streamlit**
- **Pandas**
- **Scikit-learn**
- **Requests**
- **Pickle**
- **TMDB API**
- **Cosine Similarity**

## Deployment

The project can be deployed on:

- Streamlit Cloud  
- Docker  
- Render  
- AWS / GCP / Azure  
- Heroku  

## License

MIT License – Free to use and modify.

## Contributing

Contributions are welcome! Please open an issue or submit a PR.

## Troubleshooting

**Q: Posters not loading?**  
A: Check your internet connection and TMDB API key.

**Q: Slow first run?**  
A: Similarity matrix loads once; later runs are faster.

**Q: App not launching?**  
A: Run `bootstrap.bat` before `run.bat`.

## Credits

Built with ❤️ using Python, Machine Learning, and modern UI/UX practices.

## Author

**Saurabh Singh Yadav**