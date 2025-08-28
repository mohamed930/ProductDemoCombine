//
//  ProductDetailsViewController.swift
//  ProductDemo
//
//  Created by Mohamed Ali on 28/08/2025.
//

import UIKit

class ProductDetailsViewController: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!

    var coordinator: ProductDetailsCoordinator?
    var headerHight: CGFloat = 280
    var headerHightResult: CGFloat = 280
    let minHeight: CGFloat = 140   // shrink to half
    
    weak var headerView: HeaderView? // keep reference to nib header
    
    var product: ProductModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if let header = Bundle.main.loadNibNamed("HeaderView", owner: nil, options: nil)?.first as? HeaderView {
            header.frame = CGRect(x: 0, y: 0, width: tableView.bounds.width, height: headerHight)
            header.imageHeightConstraint.constant = headerHight
            header.configureHeader(product?.image ?? "")
            tableView.tableHeaderView = header
            self.headerView = header
        }
        
        tableView.registerNib(cell: DetailsCell.self)
    }

}

extension ProductDetailsViewController: UITableViewDataSource, UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: DetailsCell = tableView.dequeue() as DetailsCell
        
        if let product {
            cell.configureCell(product)
        }
        
        return cell
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offsetY = scrollView.contentOffset.y

        if offsetY < 0 {
            // Stretch when pulling down
            headerView?.imageHeightConstraint.constant = headerHight - offsetY
        } else {
            // Shrink but never smaller than minHeight
            headerView?.imageHeightConstraint.constant = max(headerHight - offsetY, minHeight)
        }
    }
}
