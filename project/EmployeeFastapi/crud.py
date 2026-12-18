
from sqlalchemy.orm import Session
from models import Employee
from schemas import EmployeeSchema


def create_employee(db: Session, employee: EmployeeSchema):

    db_employee = Employee(
        name=employee.name,
        salary=employee.salary,
        designation=employee.designation,
        dob=employee.dob,
        doj=employee.doj,
        companyname=employee.companyname,
        address=employee.address,
        email=employee.email,
        password=employee.password
    )

    db.add(db_employee)
    db.commit()
    db.refresh(db_employee)

    return db_employee

def get_all_employees(db: Session):
    employees = db.query(Employee).all()
    return employees


def get_employee_by_id(db: Session, eid: int):
    employee = db.query(Employee).filter(Employee.eid == eid).first()
    return employee


def update_employee(db: Session, eid: int, employee: EmployeeSchema):

    db_employee = db.query(Employee).filter(Employee.eid == eid).first()

    if db_employee is None:
        return None

    db_employee.name = employee.name
    db_employee.salary = employee.salary
    db_employee.designation = employee.designation
    db_employee.dob = employee.dob
    db_employee.doj = employee.doj
    db_employee.companyname = employee.companyname
    db_employee.address = employee.address
    db_employee.email = employee.email
    db_employee.password = employee.password

    db.commit()
    db.refresh(db_employee)

    return db_employee


def delete_employee(db: Session, eid: int):

    db_employee = db.query(Employee).filter(Employee.eid == eid).first()

    if db_employee is None:
        return None

    db.delete(db_employee)
    db.commit()

    return {"message": "Employee deleted successfully"}
