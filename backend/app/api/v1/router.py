from fastapi import APIRouter
from app.api.v1.endpoints import (
    health,
    skills,
    careers,
    profiles,
    roadmaps,
    cv_analysis,
    ai_coach,
    interviews,
    assessments,
    career_analysis,
    progress,
    notifications
)

api_router = APIRouter()

api_router.include_router(health.router, prefix='/health', tags=['health'])
api_router.include_router(skills.router, prefix='/skills', tags=['skills'])
api_router.include_router(careers.router, prefix='/careers', tags=['careers'])
api_router.include_router(profiles.router, prefix='/profiles', tags=['profiles'])
api_router.include_router(roadmaps.router, prefix='/roadmaps', tags=['roadmaps'])
api_router.include_router(cv_analysis.router, prefix='/cv-analysis', tags=['cv-analysis'])
api_router.include_router(ai_coach.router, prefix='/ai-coach', tags=['ai-coach'])
api_router.include_router(interviews.router, prefix='/interviews', tags=['interviews'])
api_router.include_router(assessments.router, prefix='/assessments', tags=['assessments'])
api_router.include_router(career_analysis.router, prefix='/career-analysis', tags=['career-analysis'])
api_router.include_router(progress.router, prefix='/progress', tags=['progress'])
api_router.include_router(notifications.router, prefix='/notifications', tags=['notifications'])
