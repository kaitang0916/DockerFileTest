from flask import Flask

app = Flask(__name__)

@app.route('/')
def hello_docker():
    return "<h1>Hello Docker! 這是我第一個成功打包的容器(cached功能)!</h1>"

if __name__ == '__main__':
    # host='0.0.0.0' 代表允許外部連線進來，在 Docker 裡這行非常重要
    app.run(host='0.0.0.0', port=5000)