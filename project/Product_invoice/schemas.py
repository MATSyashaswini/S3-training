from pydantic import BaseModel

class ProductCreate(BaseModel):
    pid:int
    name:str
    quantity:float
    price:float

class ProductResponse(BaseModel):
    pid:int
    name:str
    quantity:float
    price:float
    total:float
    discount:float
    gst:float
    final_bill:float
class Config:
        from_attributes = True