//
//  Date.swift
//  Kaber
//
//  Created by Mohamed Ali on 17/08/2023.
//

import UIKit

extension UICollectionView {
    
    func registerNib<Cell: UICollectionViewCell>(cell: Cell.Type) {
        let nibName = Cell.identifier
        self.register(UINib(nibName: nibName, bundle: nil), forCellWithReuseIdentifier: nibName)
    }
    
    func dequeue<Cell: UICollectionViewCell>(for indexPath: IndexPath) -> Cell {
        let nibName = Cell.identifier
        guard let cell = self.dequeueReusableCell(withReuseIdentifier: nibName, for: indexPath) as? Cell else {
            fatalError("Error: Could not dequeue cell with identifier: \(nibName)")
        }
        return cell
    }
}

extension UICollectionViewCell: Reusable {}


protocol Reusable {
    static var identifier: String { get }
}

extension Reusable {
    static var identifier: String { return String(describing: self) }
}
