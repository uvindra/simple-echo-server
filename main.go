package main

import (
	"net/http"
	"github.com/labstack/echo/v4"
)

func main() {
    // 1. Create a new Echo instance
	e := echo.New()

	// 2. Define a route for GET requests to "/"
	e.GET("/", func(c echo.Context) error {
		return c.String(http.StatusOK, "Hello, World! 2222222222222222")
	})

	// 3. Start the server on port 1323
	e.Logger.Fatal(e.Start(":8080"))
}

