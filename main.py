from fastapi import FastAPI
from sqlalchemy import create_engine, text
from sqlalchemy.orm import sessionmaker
DB_PASSWORD = '07067219' 
DATABASE_URL = f"postgresql://postgres:{DB_PASSWORD}@localhost:5432/fitness_db"

engine = create_engine(DATABASE_URL)
Session = sessionmaker(bind=engine)

app = FastAPI(title="Система Фитнес-Клуба")

@app.get("/")
def home():
    return {"status": "Сервер работает", "project": "Fitness Diploma"}

@app.get("/clients")
def get_clients():
    session = Session()
    try:
        result = session.execute(text("SELECT id, full_name, phone FROM users")).fetchall()
        return [{"id": r[0], "name": r[1], "phone": r[2]} for r in result]
    finally:
        session.close()

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="127.0.0.1", port=8000)