# Twenty CRM image for Railway (used by BOTH the server and worker services)
#
# Pin a specific stable tag for reproducible deploys. Check the latest stable
# release at https://hub.docker.com/r/twentycrm/twenty/tags and bump as needed.
FROM twentycrm/twenty:latest

# Twenty listens on NODE_PORT (default 3000). On Railway we set
# NODE_PORT=${{PORT}} via a variable so it binds to the assigned port.
EXPOSE 3000

# The base image's default CMD starts the SERVER.
# The WORKER service reuses this same image but overrides the start command
# with `yarn worker:prod` (set in the Railway service settings).
