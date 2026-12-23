deps:
	pip install -r requirements.txt; \
	pip install -r test_requirements.txt

lint:
	flake8 hello_world test

run:
	python main.py

.PHONY: test
test:
	PYTHONPATH=. py.test --verbose -s

DOCKER_USER = rosiak02
IMAGE_NAME = hello-world-printer

docker_build:
	docker build -t $(DOCKER_USER)/$(IMAGE_NAME):latest .

docker_run:
	docker run -p 5000:5000 $(DOCKER_USER)/$(IMAGE_NAME):latest

docker_push:
	docker push $(DOCKER_USER)/$(IMAGE_NAME):latest
