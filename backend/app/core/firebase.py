import firebase_admin
from firebase_admin import credentials, auth, firestore, storage, messaging
from app.core.config import settings
import logging

logger = logging.getLogger(__name__)

def initialize_firebase():
    """Initializes the Firebase Admin SDK."""
    try:
        if not firebase_admin._apps:
            cred = credentials.Certificate(settings.FIREBASE_SERVICE_ACCOUNT_JSON)
            firebase_admin.initialize_app(cred, {
                'storageBucket': f"{settings.PROJECT_NAME.lower()}.appspot.com"
            })
            logger.info("Firebase Admin SDK initialized successfully.")
    except Exception as e:
        logger.error(f"Error initializing Firebase Admin SDK: {e}")
        raise

# Initialize on module load
initialize_firebase()

# Export common tools
db = firestore.client()
bucket = storage.bucket()
