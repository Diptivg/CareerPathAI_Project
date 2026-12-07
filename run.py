"""Start CareerPath AI."""
import os
from careerpath import create_app

app = create_app()

if __name__ == "__main__":
    host = os.getenv("CAREERPATH_HOST", "127.0.0.1")
    port = int(os.getenv("PORT", "5000"))
    debug = os.getenv("CAREERPATH_DEBUG", "0") == "1"
    print("CareerPath AI is starting...")
    print(f"Open http://{host}:{port}")
    app.run(host=host, port=port, debug=debug, use_reloader=False, threaded=True)
