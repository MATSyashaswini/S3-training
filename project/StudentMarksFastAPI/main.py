
from fastapi import FastAPI, Depends
from sqlalchemy.orm import Session

from database import engine, Base, get_db
from models import Student
from schemas import StudentSchema, StudentResponse
from crud import create_student,get_all_students, get_student_by_id,update_student, delete_student

from fastapi import HTTPException


Base.metadata.create_all(bind=engine)

app = FastAPI()


@app.get("/")
def home():
    return {"message": "Student Marks Management API is running"}


@app.post("/students", response_model=StudentResponse)
def add_student(student: StudentSchema, db: Session = Depends(get_db)):

    return create_student(db, student)

@app.get("/students", response_model=list[StudentResponse])
def get_students(db: Session = Depends(get_db)):

    return get_all_students(db)

@app.get("/students/{sid}", response_model=StudentResponse)
def get_student(sid: int, db: Session = Depends(get_db)):

    student = get_student_by_id(db, sid)

    if student is None:
        raise HTTPException(status_code=404, detail="Student not found")

    return student


@app.put("/students/{sid}", response_model=StudentResponse)
def edit_student(
    sid: int,
    student: StudentSchema,
    db: Session = Depends(get_db)
):
    updated_student = update_student(db, sid, student)

    if updated_student is None:
        raise HTTPException(status_code=404, detail="Student not found")

    return updated_student

@app.delete("/students/{sid}")
def remove_student(sid: int, db: Session = Depends(get_db)):

    deleted_student = delete_student(db, sid)

    if deleted_student is None:
        raise HTTPException(status_code=404, detail="Student not found")

    return deleted_student
