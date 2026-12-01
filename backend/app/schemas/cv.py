from pydantic import BaseModel, Field
from typing import List, Optional

class CVExtractionResponse(BaseModel):
    name: Optional[str] = Field(None, description="Full name extracted from CV")
    email: Optional[str] = Field(None, description="Email address extracted from CV")
    phone: Optional[str] = Field(None, description="Phone number extracted from CV")
    skills: List[str] = Field(default_factory=list, description="List of technical and soft skills")
    experience_years: Optional[float] = Field(None, description="Total years of professional experience")
    education: List[str] = Field(default_factory=list, description="Education history summary")
    summary: Optional[str] = Field(None, description="A brief professional summary")

class CVAnalysisResponse(BaseModel):
    extraction: CVExtractionResponse
    missing_skills: List[str] = Field(default_factory=list, description="Skills missing for target track")
    readiness_score: int = Field(0, ge=0, le=100)
    recommendations: List[str] = Field(default_factory=list)
