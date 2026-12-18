from sqlalchemy.orm import Session
from models import Student
from schemas import StudentSchema

def create_student(db:Session,student:StudentSchema):
    total=(
        student.html + student.css + student.javascript + student.python + student.react
    )
    avg=total/5
    if avg>=70:
        grade="A"
    elif avg>=60:
        grade="B"
    elif avg>=50:
        grade="C"
    elif avg>=40:
        grade="D"
    else:
        grade="F"

    if(Student.html>35 and student.css>35 and student.javascript>35 and student.python>35 and student.react>35):
        result="PASS"
    else:
        result="Fail"

    db_student = Student(
        name=student.name,
        courseName=student.courseName,
        html=student.html,
        css=student.css,
        javascript=student.javascript,
        python=student.python,
        react=student.react,
        total=total,
        avg=avg,
        grade=grade,
        result=result
    )
    db.add(db_student)
    db.commit()
    db.refresh(db_student)

    return db_student

def get_all_students(db: Session):

    students = db.query(Student).all()

    return students

def get_student_by_id(db: Session, sid: int):

    student = db.query(Student).filter(Student.sid == sid).first()

    return student


def update_student(db: Session, sid: int, student: StudentSchema):

    db_student = db.query(Student).filter(Student.sid == sid).first()

    if db_student is None:
        return None

    db_student.name = student.name
    db_student.courseName = student.courseName

    db_student.html = student.html
    db_student.css = student.css
    db_student.javascript = student.javascript
    db_student.python = student.python
    db_student.react = student.react

    # Recalculate total
    total = (
        student.html +
        student.css +
        student.javascript +
        student.python +
        student.react
    )

    # Recalculate average
    avg = total / 5

    # Recalculate grade
    if avg >= 70:
        grade = "A"
    elif avg >= 60:
        grade = "B"
    elif avg >= 50:
        grade = "C"
    elif avg >= 40:
        grade = "D"
    else:
        grade = "F"

    # Recalculate result
    if (
        student.html > 35 and
        student.css > 35 and
        student.javascript > 35 and
        student.python > 35 and
        student.react > 35
    ):
        result = "PASS"
    else:
        result = "Fail"

    db_student.total = total
    db_student.avg = avg
    db_student.grade = grade
    db_student.result = result

    db.commit()
    db.refresh(db_student)

    return db_student

def delete_student(db: Session, sid: int):

    db_student = db.query(Student).filter(Student.sid == sid).first()

    if db_student is None:
        return None

    db.delete(db_student)
    db.commit()

    return {"message": "Student deleted successfully"}
