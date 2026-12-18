from sqlalchemy import Column,Integer,String,Float

from database import Base
class Product(Base):
    __tablename__="products"

    pid= Column(Integer, primary_key=True, index=True)
    name=Column(String(40))
    price=Column(Float)
    quantity=Column(Integer)
    total=Column(Float)
    discount=Column(Float)
    gst=Column(Float)
    final_bill=Column(Float)
