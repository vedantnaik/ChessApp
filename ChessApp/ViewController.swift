//
//  ViewController.swift
//  ChessApp
//
//  Created by Vedant Naik on 9/27/25.
//

import UIKit

class ViewController: UIViewController {

    var chessGame = ChessGame()
    var squareViews: [[UIView]] = []
    var selectedSquare: (row: Int, col: Int)? = nil
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        view.backgroundColor = .systemBackground
        setupChessBoard()
        displayPieces()
    }

    func setupChessBoard() {
        // create an 8*8 grid of squares
        let boardSize: CGFloat = 320  // 320 points square
        let squareSize = boardSize / 8
        
        // center the board on screen
        let boardX = (view.frame.width - boardSize) / 2
        let boardY = (view.frame.height - boardSize) / 2
        
        squareViews = Array(repeating: Array(repeating: UIView(), count: 8), count: 8)
        
        for row in 0..<8 {
            for col in 0..<8 {
                let square = UIView()
                
                // calculate position of square
                let x = boardX + CGFloat(col) * squareSize
                let y = boardY + CGFloat(row) * squareSize
                square.frame = CGRect(x: x, y: y, width: squareSize, height: squareSize)
                
                // Alternate colors
                if (row + col) % 2 == 0 {
                    square.backgroundColor = .systemGray5 // light square
                } else {
                    square.backgroundColor = .systemGray2 // Dark square
                }
                
                // border
                square.layer.borderWidth = 0.5
                square.layer.borderColor = UIColor.black.cgColor
                
                // add gesture recognizer (like event listener)
                let tapGesture = UITapGestureRecognizer(target: self, action: #selector(squareTapped(_:)))
                square.addGestureRecognizer(tapGesture)
                square.tag = row * 8 + col  // this converts 2d positions to 1d value
                
                squareViews[row][col] = square
                view.addSubview(square)
            }
        }
    }
    
    @objc func squareTapped(_ gesture: UITapGestureRecognizer) {
        guard let tappedSquare = gesture.view else { return }
        
        let position = tappedSquare.tag
        let row = position / 8
        let col = position % 8
        
        handleSquareTap(at: row, col: col)
    }
    
    func handleSquareTap(at row: Int, col: Int) {
        if let selected = selectedSquare {
            if selected.row == row && selected.col == col {
                deselectSquare()
            } else {
                attemptMove(from: selected, to: (row: row, col: col))
            }
        } else {
            if let piece = chessGame.getPiece(at: row, col: col) {
                if piece.color == chessGame.currentPlayer {
                    selectSquare(at: row, col: col)
                }
            }
        }
    }
    
    func selectSquare(at row: Int, col: Int) {
        selectedSquare = (row: row, col: col)
        highlightSquare(at: row, col: col, highlight: true)
    }
    
    
    func deselectSquare() {
        if let selected = selectedSquare {
            highlightSquare(at: selected.row, col: selected.col, highlight: false)
        }
        selectedSquare = nil
    }
    
    func highlightSquare(at row: Int, col: Int, highlight: Bool) {
        let square = squareViews[row][col]
        
        if highlight {
            square.layer.borderWidth = 3.0
            square.layer.borderColor = UIColor.systemBlue.cgColor
        } else {
            square.layer.borderWidth = 0.5
            square.layer.borderColor = UIColor.systemGray.cgColor
        }
    }
    
    func attemptMove(from start: (row: Int, col: Int), to end: (row: Int, col: Int)) {
        if chessGame.movePiece(from: start, to: end) {
            deselectSquare()
            displayPieces()
            
            let currentPlayerText = chessGame.currentPlayer == .white ? "White" : "Black"
            print("\(currentPlayerText) to move.")
        } else {
            print("Invalid move.")
        }
    }
    
    
    func displayPieces() {
        for row in 0..<8 {
            for col in 0..<8 {
                let squareView = squareViews[row][col]
                
                squareView.subviews.forEach { $0.removeFromSuperview() }
                
                if let piece = chessGame.getPiece(at: row, col: col) {
                    let pieceLabel = UILabel()
                    pieceLabel.text = piece.symbol
                    pieceLabel.font = UIFont.systemFont(ofSize: 30)
                    pieceLabel.textAlignment = .center
                    pieceLabel.frame = squareView.bounds
                    squareView.addSubview(pieceLabel)
                }
            }
        }
    }

}

