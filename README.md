# 🚀 TCP to HTTP Bridge

A lightweight Go-based tool that converts raw TCP communication into HTTP requests, making it easier to integrate legacy systems or custom protocols with modern web services.

---

## 📌 Overview

Many systems still communicate over raw TCP sockets, while modern applications rely on HTTP/REST APIs. This project acts as a **bridge**, allowing TCP clients to interact seamlessly with HTTP servers.

---

## ⚙️ Features

* 🔌 Accepts incoming TCP connections
* 🔄 Translates TCP data into HTTP requests
* 🌐 Sends requests to configurable HTTP endpoints
* 📥 Returns HTTP responses back over TCP
* ⚡ Lightweight and fast (written in Go)
* 🛠️ Easy to configure and extend

---

## 🏗️ Project Structure

```
tcp_to_http/
├── main.go          # Entry point
├── handler/         # TCP and HTTP handling logic
├── config/          # Configuration files
├── utils/           # Helper functions
└── README.md
```

---

## 🚀 Getting Started

### Prerequisites

* Go 1.18 or higher

### Installation

```bash
git clone https://github.com/<your-username>/tcp_to_http.git
cd tcp_to_http
go build -o tcp_to_http
```

---

## ▶️ Usage

```bash
./tcp_to_http
```

By default, the server listens on a TCP port and forwards requests to a configured HTTP endpoint.

---

## ⚙️ Configuration

You can configure:

* TCP listening port
* Target HTTP server URL
* Request method (GET, POST, etc.)
* Headers and payload mapping

Example (pseudo-config):

```json
{
  "tcp_port": 9000,
  "http_target": "http://localhost:8080/api",
  "method": "POST"
}
```

---

## 🔄 How It Works

1. A client connects via TCP
2. Data is received and parsed
3. An HTTP request is constructed
4. The request is sent to the target server
5. The response is returned back to the TCP client

---

## 🧪 Example

### TCP Input

```
Hello Server
```

### HTTP Request Sent

```
POST /api HTTP/1.1
Body: Hello Server
```

### TCP Output

```
HTTP/1.1 200 OK
Response received
```

---

## 📈 Use Cases

* Integrating legacy TCP systems with REST APIs
* IoT device communication
* Custom protocol bridging
* Testing and debugging network systems

---

## 🤝 Contributing

Contributions are welcome!

1. Fork the repo
2. Create a new branch (`feature/your-feature`)
3. Commit your changes
4. Push and open a Pull Request

---

## 📄 License

This project is licensed under the MIT License.

---

## 👨‍💻 Author

**Dheena B**

---

## ⭐ Support

If you find this project useful, consider giving it a star ⭐ on GitHub!
