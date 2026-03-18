package main

import (
	"fmt"
	"math/rand"
	"os"
	"path/filepath"
)

func main() {
	letters := []string{"A","B","C","D","E","F","G","H","I","J","K","L","M","N","Ñ","O","P","Q","R","S","T","U","V","W","X","Y","Z"}
	letter := letters[rand.Intn(len(letters))]

	exe, _ := os.Executable()
	dir := filepath.Dir(exe)
	path := filepath.Join(dir, "..", "haikus", letter+".txt")

	data, err := os.ReadFile(path)
	if err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}

	fmt.Printf("--- %s ---\n", letter)
	fmt.Println(string(data))
}
