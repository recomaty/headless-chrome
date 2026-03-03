IMAGE = idcttech/headless-chrome
DOCKERHUB_REPO = idcttech/headless-chrome

.PHONY: build push push-readme

build:
	docker build . -t $(IMAGE)

push: push-readme
	docker push $(IMAGE)

push-readme:
	@echo "Pushing README to Docker Hub..."
	@TOKEN=$$(curl -s -X POST "https://hub.docker.com/v2/users/login" \
		-H "Content-Type: application/json" \
		-d '{"username": "$(DOCKER_USERNAME)", "password": "$(DOCKER_PASSWORD)"}' \
		| grep -o '"token":"[^"]*"' | cut -d'"' -f4); \
	curl -s -X PATCH "https://hub.docker.com/v2/repositories/$(DOCKERHUB_REPO)/" \
		-H "Authorization: Bearer $$TOKEN" \
		-H "Content-Type: application/json" \
		-d "{\"full_description\": $$(cat README.md | python3 -c 'import json,sys; print(json.dumps(sys.stdin.read()))')}" \
		> /dev/null && echo "README pushed."
