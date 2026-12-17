RELEASE_VERSION ?= v1.0.0

ifneq (,$(wildcard ./.env))
	include .env
	export
endif

.PHONY: run release
run:
	./gradlew :bootRun

release:
	./gradlew :build -x test
	mv ./build/libs/ss3.jar ./bin/

release-zip: release
	zip -r ./release/SS3_$(RELEASE_VERSION).zip \
		./docker-compose*.yml ./bin/ss3.jar ./migrations ./docs ./LICENSE ./*.md ./openbao-config \

clean:
	./gradlew :clean
	rm ./bin/*.jar ./release/*.zip
