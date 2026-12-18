
from fastapi import FastAPI, Depends
from sqlalchemy.orm import Session

from database import engine, Base, get_db
from models import Employee
from schemas import EmployeeSchema, EmployeeResponse
from crud import (
    create_employee,
    get_all_employees,
    get_employee_by_id,
    update_employee,
    delete_employee
)
Base.metadata.create_all(bind=engine)

app = FastAPI()


@app.get("/")
def home():
    return {"message": "Employee Management API is running"}


@app.post("/employees", response_model=EmployeeResponse)
def add_employee(employee: EmployeeSchema, db: Session = Depends(get_db)):

    return create_employee(db, employee)


@app.get("/employees", response_model=list[EmployeeResponse])
def get_employees(db: Session = Depends(get_db)):
    return get_all_employees(db)


from fastapi import HTTPException

@app.get("/employees/{eid}", response_model=EmployeeResponse)
def get_employee(eid: int, db: Session = Depends(get_db)):

    employee = get_employee_by_id(db, eid)

    if employee is None:
        raise HTTPException(status_code=404, detail="Employee not found")

    return employee


@app.put("/employees/{eid}", response_model=EmployeeResponse)
def edit_employee(
    eid: int,
    employee: EmployeeSchema,
    db: Session = Depends(get_db)
):
    updated_employee = update_employee(db, eid, employee)

    if updated_employee is None:
        raise HTTPException(status_code=404, detail="Employee not found")

    return updated_employee



@app.delete("/employees/{eid}")
def remove_employee(eid: int, db: Session = Depends(get_db)):

    deleted_employee = delete_employee(db, eid)

    if deleted_employee is None:
        raise HTTPException(status_code=404, detail="Employee not found")

    return deleted_employee
