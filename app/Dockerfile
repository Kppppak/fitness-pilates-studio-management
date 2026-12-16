FROM python:3.12-slim

WORKDIR /srv
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY .streamlit ./.streamlit
COPY app ./app
COPY queries ./queries
COPY database ./database
COPY docs ./docs

EXPOSE 8501
# Polling lets Streamlit notice edits made on Windows to the mounted app/ folder.
CMD ["streamlit", "run", "app/app.py", \
     "--server.address=0.0.0.0", "--server.port=8501", "--server.headless=true", \
     "--server.fileWatcherType=poll", "--server.runOnSave=true", \
     "--browser.gatherUsageStats=false"]
