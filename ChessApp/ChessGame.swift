//
//  File.swift
//  ChessApp
//
//  Created by Vedant Naik on 9/28/25.
//

import UIKit

//import Foundation

enum PieceType: String,CaseIterable {
    case pawn, rook, knight, bishop, queen, king
    
    var blackSymbol: String {
        switch self {
        case .bishop: return "♝"
        case .knight: return "♞"
        case .queen: return "♛"
        case .rook: return "♜"
        case .pawn: return "♟"
        case .king: return "♚"
        }
    }
    
    var whiteSymbol: String {
        switch self {
        case .bishop: return "♗"
        case .knight: return "♘"
        case .queen: return "♕"
        case .rook: return "♖"
        case .pawn: return "♙"
        case .king: return "♔"
        }
    }
}

enum PieceColor: String {
    case white, black
}

struct ChessPiece: CustomStringConvertible {
    let type: PieceType
    let color: PieceColor
    var position: (row: Int, col: Int)
    
    var symbol: String {
        return color == .white ? type.whiteSymbol : type.blackSymbol
    }
    
    var description: String {
        return "\(color.rawValue) \(type.rawValue):\(symbol) at (\(position.row), \(position.col))"
    }
}

class ChessGame {
    var board: [[ChessPiece?]] = Array(repeating: Array(repeating: nil, count: 8), count: 8)
    var currentPlayer: PieceColor = .white
    
    init() {
        setupInitialBoard()
    }
    
    func setupInitialBoard() {
        let whiteBackRow: [PieceType] = [.rook, .knight, .bishop, .queen, .king, .bishop, .knight, .rook]
        for (col, pieceType) in whiteBackRow.enumerated() {
            board[7][col] = ChessPiece(type: pieceType, color: .white, position: (row: 7, col: col))
            board[6][col] = ChessPiece(type: .pawn, color: .white, position: (row: 6, col: col))
        }
        
        let blackBackRow: [PieceType] = [.rook, .knight, .bishop, .queen, .king, .bishop, .knight, .rook]
        for (col, pieceType) in blackBackRow.enumerated() {
            board[0][col] = ChessPiece(type: pieceType, color: .black, position: (row: 0, col: col))
            board[1][col] = ChessPiece(type: .pawn, color: .black, position: (row: 1, col: col))
        }
    }
    
    func getPiece(at row: Int, col: Int) -> ChessPiece? {
        guard row >= 0, row < 8, col >= 0, col < 8 else { return nil }
        return board[row][col]
    }
}
