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
                
                squareViews[row][col] = square
                view.addSubview(square)
            }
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

