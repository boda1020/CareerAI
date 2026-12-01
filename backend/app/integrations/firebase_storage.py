from datetime import timedelta
from app.core.firebase import bucket
import logging

logger = logging.getLogger(__name__)

class FirebaseStorageService:
    @staticmethod
    def upload_file(file_content, destination_path: str, content_type: str):
        """Uploads a file to Firebase Storage."""
        try:
            blob = bucket.blob(destination_path)
            blob.upload_from_string(file_content, content_type=content_type)
            logger.info(f"File uploaded to {destination_path}")
            return destination_path
        except Exception as e:
            logger.error(f"Error uploading file: {e}")
            raise Exception(f"Failed to upload file to storage: {str(e)}")

    @staticmethod
    def get_signed_url(file_path: str, expiration_minutes: int = 60):
        """Generates a temporary signed URL for a file."""
        try:
            blob = bucket.blob(file_path)
            url = blob.generate_signed_url(expiration=timedelta(minutes=expiration_minutes))
            return url
        except Exception as e:
            logger.error(f"Error generating signed URL: {e}")
            return None

    @staticmethod
    def delete_file(file_path: str):
        """Deletes a file from Firebase Storage."""
        try:
            blob = bucket.blob(file_path)
            blob.delete()
            logger.info(f"File deleted from {file_path}")
            return True
        except Exception as e:
            logger.error(f"Error deleting file: {e}")
            return False
