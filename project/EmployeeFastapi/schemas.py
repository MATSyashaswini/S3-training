
from pydantic import BaseModel, Field, EmailStr
from datetime import date


class EmployeeSchema(BaseModel):
    name: str = Field(min_length=3, max_length=100)
    salary: float = Field(gt=0)
    designation: str
    dob: date
    doj: date
    companyname: str
    address: str
    email: EmailStr
    password: str = Field(min_length=8)


class EmployeeResponse(BaseModel):
    eid: int
    name: str
    salary: float
    designation: str
    dob: date
    doj: date
    companyname: str
    address: str
    email: EmailStr

    class Config:
        from_attributes = True
