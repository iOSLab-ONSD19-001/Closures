//
//  main.swift
//  closures
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 18/10/25.
//

import Foundation
import SwiftUI



func greet(de nome: String, _ completion: @escaping (String) -> String) {
	let meuNome = nome
	print("\(meuNome): Olá! Me chamo \(meuNome)")
	print("\(meuNome): Qual é o seu nome?")
	let seuNome = completion(meuNome)
	print("\(meuNome): Olá, \(seuNome)!")
}

greet(de: "Paulo") { outroNome in
	let meuNome = "Rogerio"
	print("\(meuNome): Olá \(outroNome)")
	print("\(meuNome): Me chamo \(meuNome)")
	return meuNome
}









let saudacao = { (nome: String, idade: Int) in
	print("Olá, \(nome), de idade \(idade)")
}

//saudacao("Paulo", 10)










func openFunc(_ action: @escaping () -> Void) {
	print("Starting function")
	action()
	print("Function ended")
}

//openFunc {
//	for i in 0...100 {
//		print(i)
//	}
//	print("Hello, World!")
//}









func escapingSum(_ completion: @escaping (Int) -> Int) {
	var sum = 0
	
	for i in 0...30 {
		sum += i
	}
	// sum = 100
	
	let r = completion(sum)
	
	print(r)
}

//escapingSum { result in
//	return result + 10
//}

//let result = func() -> guard let
//
//func() { result in -> if let
//
//}








enum DownloadState {
	case started
	case progress(Double)   // porcentagem 0.0 a 1.0
	case completed(Data)
	case failed(Error)
}

func baixarArquivo(callback: @escaping (DownloadState) -> Void) {
	callback(.started)
	
	for i in 1...100 {
		DispatchQueue.main.asyncAfter(deadline: .now() + 10) {
			let progresso = Double(i) / 100
			callback(.progress(progresso))
			
			if i == 100 {
				let dados = Data() // resultado final
				callback(.completed(dados))
			}
		}
	}
}


//baixarArquivo { state in
//	switch state {
//	case .started:
//		print("Download iniciado")
//	case let .progress(progresso):
//		print("Progresso: \(progresso * 100)%")
//	case let .completed(dados):
//		print("Download completo. Tamanho: \(dados.count) bytes")
//	case let .failed(error):
//		print("Erro: \(error)")
//	}
//}



func genericType<T>(something: T) {
	print(type(of: something))
}


func hello() {
	print("Hello")
}

func goodbye() {
	print("Goodbye")
}

genericType(something: hello())

// @Sendable () -> ()
// ()


let funcList: [() -> ()] = [hello, goodbye]

funcList.forEach { f in
	f()
}






