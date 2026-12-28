.PHONY: build-windows test clean
build-windows:
	GOOS=windows GOARCH=amd64 go build -trimpath -o bin/API/EXE/RookAPI.app.exe ./Scripts/Go/cmd/rookapi

test:
	go test ./...

clean:
	rm -f bin/API/EXE/RookAPI.app.exe
