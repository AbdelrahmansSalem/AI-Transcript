from langchain_ollama import ChatOllama
from flask import Flask, jsonify ,request

llm = ChatOllama(model='llama3.2:1b')


app = Flask(__name__)

@app.route('/process', methods=['put'])
def process():
    data = request.get_json()
    text = data.get('Text','') 
    print(text)
    answer = llm.invoke(text)
    print (answer.content)

    return jsonify({'message': answer.content})


app.run(debug=True,host='0.0.0.0', port=50162)