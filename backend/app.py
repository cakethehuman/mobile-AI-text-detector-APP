from fastapi import FastAPI
from pydantic import BaseModel

import torch
from transformers import MobileBertForSequenceClassification, MobileBertTokenizer
import torch.nn.functional as F

app = FastAPI()

device = torch.device("cuda" if torch.cuda.is_available() else "cpu")

model = MobileBertForSequenceClassification.from_pretrained("mobilebert_model")
tokenizer = MobileBertTokenizer.from_pretrained("mobilebert_model")

model.to(device)
model.eval()



class TextRequest(BaseModel):
    text: str
    want_prob : bool
    
    
@app.get("/hello")
def hello():
    return {"hasil" : "Hello"}

@app.post("/y_pred")
def predict(request: TextRequest):
    encoding = tokenizer(
        request.text,
        return_tensors="pt",
        truncation=True,
        padding=True,
        max_length=256
    )

    encoding = {k: v.to(device) for k, v in encoding.items()}

    with torch.no_grad():
        outputs = model(**encoding)
        logits = outputs.logits
        prediction = torch.argmax(logits, dim=1)
        probs = F.softmax(logits, dim=1)
    print(probs)
    
    return {
    "Hasil prediksi": prediction.item(),
    "Probabilitas prediksi": round(float(probs.max()), 5)
    }
