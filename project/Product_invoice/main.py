from fastapi import FastAPI,Depends,HTTPException
from database import Base,engine,create_engine,get_db
from schemas import ProductCreate,ProductResponse
from sqlalchemy.orm import Session
import crud
import models
from typing import List

Base.metadata.create_all(bind=engine)
app = FastAPI(
    title="Product Invoice API",
    description="Product Invoice CRUD Application",
    version="1.0"
)

@app.get("/test")
def home():
    return{
            "message":"Welcome To Product Invoice Application"
        }
@app.post("/insert",response_model=ProductResponse)
def insertProduct(product:ProductCreate,db:Session=Depends(get_db)):
    return crud.insertProduct(product,db)

@app.get("/getOne/{pid}",response_model=ProductResponse)
def getProduct(pid:int,db:Session=Depends(get_db)):
    return crud.getOneProduct(pid,db)

@app.get("/getAll",response_model=List[ProductResponse])
def getAll(db:Session=Depends(get_db)):
    return crud.getAllProduct(db)

@app.delete("/delete/{pid}")
def delete_product(pid:int,db:Session=Depends(get_db)):
    result=crud.delete_product(db,id)
    if not result:
        raise HTTPException(
            status_code=404,
            detail="Product not found"
        )
    return {
        "message": "Product deleted successfully"

    }

@app.put("/update/{id}",response_model=ProductResponse)
def update_product(id: int,product: ProductCreate,db: Session = Depends(get_db)):
    updated_product = crud.update_product(db,id,product)
    if not updated_product:

        raise HTTPException(
            status_code=404,
            detail="Product not found"
        )
    return updated_product
