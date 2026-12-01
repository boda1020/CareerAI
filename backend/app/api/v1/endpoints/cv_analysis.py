from fastapi import APIRouter, UploadFile, File, Query
from ...services.cv_analysis_service import cv_analysis_service
from ...schemas.cv import CVAnalysisResponse

router = APIRouter()

@router.post("/analyze", response_model=CVAnalysisResponse)
async def analyze_resume(
    track: str = Query(..., description="The target career track"),
    file: UploadFile = File(...)
):
    content = await file.read()
    return await cv_analysis_service.analyze_cv(content, track)
