from pydantic import BaseModel, Field

class StudentSchema(BaseModel):
    name:str=Field(min_length=3, max_length=100)
    courseName:str

    html:int=Field(ge=0,le=100)
    css:int=Field(ge=0,le=100)
    javascript:int=Field(ge=0,le=100)
    python:int=Field(ge=0,le=100)
    react:int=Field(ge=0,le=100)

class StudentResponse(BaseModel):
    sid:int
    name:str
    courseName:str

    html:int
    css:int
    javascript:int
    python:int
    react:int

    total:int
    avg:int
    grade:str
    result:str

    class Config:
        from_attributes =True