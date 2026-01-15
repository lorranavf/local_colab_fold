USERNAME=localcolabfold
IMAGE=localcolabfold
VERSION=latest

echo "Building $USERNAME/$IMAGE:$VERSION..."

docker build --build-arg VERSION=${VERSION} -t $USERNAME/$IMAGE:$VERSION . \
    && docker tag $USERNAME/$IMAGE:$VERSION $USERNAME/$IMAGE:latest

if [ $? -eq 0 ]; then
    echo "✅ Successfully built $USERNAME/$IMAGE:$VERSION"
else
    echo "❌ Failed to build $USERNAME/$IMAGE:$VERSION"
    exit 1
fi
