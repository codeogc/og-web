# Use a lightweight web server as the base image
FROM nginx:alpine

# Set the working directory in the container
WORKDIR /usr/share/nginx/html

# Copy the static files to the container
COPY . .

# Install pnpm (we'll use this to run serve)
RUN apk add --no-cache nodejs npm && npm install -g pnpm

# Expose port 3000
EXPOSE 3000

# Use pnpm dlx serve to serve the static files
CMD ["pnpm", "dlx", "serve", "-s", ".", "-p", "3000"]