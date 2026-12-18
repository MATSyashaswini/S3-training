from sqlalchemy import Column, Integer, Float,String
from database import Base

class Student(Base):
    __tablename__="student"

    sid= Column(Integer, primary_key=True,index=True,autoincrement=True)
    name=Column(String(100),nullable=False)
    course_name= Column(String(40),nullable=False)

    html=Column(Integer, nullable=False)
    css=Column(Integer, nullable=False)
    javascript=Column(Integer,nullable=False)
    python=Column(Integer,nullable=False)
    react=Column(Integer,nullable=False)

    total=Column(Integer,nullable=False)
    avg=Column(Float,nullable=False)
    grade=Column(String(10),nullable=False)
    result=Column(String(299),nullable=False)