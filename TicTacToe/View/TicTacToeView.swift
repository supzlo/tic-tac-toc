//
//  TicTacToeView.swift
//  TicTacToe
//
//  Created by Allan on 3/12/25.
//

import SwiftUI

struct TicTacToeView: View {
    @State private var board: [[String]] = Array(repeating: Array(repeating: "", count: 3), count: 3)
    @State private var currentPlayer = "X"
    @State private var winner: String?
    
    var body: some View {
        VStack{
            Text(winner == nil ? "Player \(currentPlayer)'s Turn": "\(winner!) Wins!").font(.title).padding()
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 10){
                ForEach(0..<3, id:\.self){row in
                    ForEach(0..<3, id:\.self){ col in
                        Button(action: {makeMove(row: row, col: col)}){
                            Text(board[row][col]).frame(width: 80, height: 80)
                                .background(Color.gray.opacity(0.2))
                                .font(.largeTitle)
                                .foregroundColor(.black)
                                .cornerRadius(10)
                        }
                    }
                }
            }.padding()
            
            if winner != nil{
                Button("Reset Game"){
                    resetGame()
                } .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
        }
    }
    func makeMove(row: Int, col: Int) {
            if board[row][col].isEmpty && winner == nil {
                board[row][col] = currentPlayer
                if checkWinner(player: currentPlayer) {
                    winner = currentPlayer
                } else {
                    currentPlayer = (currentPlayer == "X") ? "O" : "X"
                }
            }else{
                winner = "Draw"
            }
        }

    func checkWinner(player: String) -> Bool {
        for i in 0..<3 {
            if board[i] == [player, player, player] ||
               [board[0][i], board[1][i], board[2][i]] == [player, player, player] {
                return true
            }
        }
        return (board[0][0] == player && board[1][1] == player && board[2][2] == player) ||
               (board[0][2] == player && board[1][1] == player && board[2][0] == player)
    }
    
    func checkDraw() -> Bool{
        for i in 0..<3{
            for j in 0..<3{
                return board[i][j].isEmpty
            }
        }
        return false
    }

    func resetGame() {
        board = Array(repeating: Array(repeating: "", count: 3), count: 3)
        currentPlayer = "X"
        winner = nil
    }
}

#Preview {
    TicTacToeView()
}
