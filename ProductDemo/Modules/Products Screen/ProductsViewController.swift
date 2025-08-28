//
//  ProductsViewController.swift
//  ProductDemo
//
//  Created by Mohamed Ali on 27/08/2025.
//

import UIKit
import Combine
import SkeletonView

class ProductsViewController: UIViewController {
    
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var collectionViewHieht: NSLayoutConstraint!
    @IBOutlet weak var loadingIndecator: UIView!
    @IBOutlet weak var loadingProgress: UIActivityIndicatorView!
    @IBOutlet weak var horizentalLoadingIndecator: UIView!
    @IBOutlet weak var horizentalLoadingProgress: UIActivityIndicatorView!
    @IBOutlet weak var connectionBannerView: UIView!
    @IBOutlet weak var statusImageView: UIImageView!
    @IBOutlet weak var statusLabel: UILabel!

    var viewmodel: ProductsViewModel!
    private var cancellables = Set<AnyCancellable>()
    var verticalFlag: Bool = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        configureUI()
        registerCollection()
        subscribeToIsLoadingPublisher()
        subscribeToDataPublisher()
        subscribeToPagingLoadingPublisher()
        subscribeToInterConnectionRestore()
//        fetchData()
    }
    
    func configureUI() {
        connectionBannerView.addGeusterToView().sink(receiveValue: { [weak self] tap in
            guard let self else { return }
            
            if tap == .recognized {
                UIView.animate(withDuration: 1.0) { [weak self] in
                    guard let self else { return }
                    
                    connectionBannerView.isHidden = true
                }
            }
            
        }).store(in: &cancellables)
    }
    
    func registerCollection() {
        collectionView.registerNib(cell: ProductsVerticalCell.self)
        collectionView.registerNib(cell: ProductsHorizentalCell.self)
        
        collectionView.isSkeletonable = true
        
    }
    
    func subscribeToIsLoadingPublisher() {
        viewmodel.isloadingPublisher.sink(receiveValue: { [weak self] isloading in
            guard let self = self else { return }
            
            if isloading {
                collectionView.showAnimatedGradientSkeleton()
                collectionView.reloadData()
            }
            else {
                self.collectionView.hideSkeleton()
            }
            
        }).store(in: &cancellables)
    }
    
    func subscribeToDataPublisher() {
        viewmodel.productsObservable.sink(receiveValue: { [weak self] data in
            
            self?.viewmodel.handlePagaingLogic(arr: data)
            self?.collectionView.reloadData()
        }).store(in: &cancellables)
    }
    
    func subscribeToInterConnectionRestore() {
        NetworkManagerReachability.sharedInstance.connectionBehaviour.sink(receiveValue: { [weak self] isConnected in
            guard let self = self else { return }
            
            guard let isConnected = isConnected else { return }
            
            if isConnected == true {
                // Connection is available
                print("Connected to the internet")
                connectionBannerView.isHidden = true
                fetchData()

            } else {
                // No connection
                print("No internet connection")
                connectionBannerView.isHidden = false
                fetchProductsFromLocalStorage()
//                dismissLoading()
            }
        }).store(in: &cancellables)
    }
    
    func subscribeToPagingLoadingPublisher() {
        viewmodel.pagaignLoadingBehaviour.sink(receiveValue: { [weak self] isloading in
            guard let self else { return }
            
            if isloading {
                if verticalFlag {
                    loadingIndecator.isHidden = false
                    loadingProgress.startAnimating()
                }
                else {
                    horizentalLoadingIndecator.isHidden = false
                    horizentalLoadingProgress.startAnimating()
                }
            }
            else {
                if verticalFlag {
                    loadingIndecator.isHidden = true
                    loadingProgress.stopAnimating()
                }
                else {
                    horizentalLoadingIndecator.isHidden = true
                    horizentalLoadingProgress.stopAnimating()
                }
                
            }
            
        }).store(in: &cancellables)
    }
    
    
    @IBAction func verticalButtonAction(_ sender: UIButton) {
        if verticalFlag == true {
            // horizental.
            verticalFlag = false
            let layout = UICollectionViewFlowLayout()
            layout.scrollDirection = .horizontal
            collectionView.collectionViewLayout = layout
            collectionViewHieht.constant = -364
            statusImageView.image = UIImage(named: "vertical")
            statusLabel.text = "Horizental view"
            collectionView.reloadData()
        }
        else {
            verticalFlag = true
            let layout = UICollectionViewFlowLayout()
            layout.scrollDirection = .vertical
            collectionView.collectionViewLayout = layout
            collectionViewHieht.constant = 0
            statusImageView.image = UIImage(named: "list")
            statusLabel.text = "Vertical view"
            collectionView.reloadData()
        }
    }
    
    func fetchData() {
        viewmodel.fetchData()
    }
    
    func fetchProductsFromLocalStorage() {
        viewmodel.fetchLocalStorageOffline()
    }
}

extension ProductsViewController: UICollectionViewDelegate,UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewmodel.data.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        if verticalFlag {
            let cell: ProductsVerticalCell = collectionView.dequeue(for: indexPath)
            
            cell.configureData(viewmodel.data[indexPath.row])
            
            return cell
        }
        else {
            let cell: ProductsHorizentalCell = collectionView.dequeue(for: indexPath)
            
            cell.configureData(viewmodel.data[indexPath.row])
            
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        viewmodel.moveToProductDetailsScreen(index: indexPath.row)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if verticalFlag {
            return CGSize(width: collectionView.frame.width, height: 180)
        }
        else {
            return CGSize(width: 180, height: 334)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        if !verticalFlag {
            return 16.0
        }
        else {
            return 0.0
        }
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        
        if NetworkManagerReachability.sharedInstance.connectionBehaviour.value ?? true && verticalFlag {
            let threshold: CGFloat = 200 // Adjust this value as needed
            let contentOffsetY = scrollView.contentOffset.y
            let contentHeight = scrollView.contentSize.height
            let distanceFromBottom = contentHeight - contentOffsetY - scrollView.bounds.height
                
            if distanceFromBottom < threshold && !viewmodel.pagaignLoadingBehaviour.value {
                viewmodel.fetchData()
            }
        }
        else if NetworkManagerReachability.sharedInstance.connectionBehaviour.value ?? true && !verticalFlag {
            // 🔹 Horizontal pagination
            let threshold: CGFloat = 200
            let contentOffsetX = scrollView.contentOffset.x
            let contentWidth = scrollView.contentSize.width
            let distanceFromRight = contentWidth - contentOffsetX - scrollView.bounds.width
            
            if distanceFromRight < threshold && !viewmodel.pagaignLoadingBehaviour.value {
                viewmodel.fetchData()
            }
        }
    }
}

extension ProductsViewController: SkeletonCollectionViewDataSource {
    
    func collectionSkeletonView(_ skeletonView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 7 // number of skeleton cells you want to display while loading
    }
    
    func collectionSkeletonView(_ skeletonView: UICollectionView, cellIdentifierForItemAt indexPath: IndexPath) -> ReusableCellIdentifier {
        if verticalFlag {
            return String(describing: ProductsVerticalCell.self)
        } else {
            return String(describing: ProductsHorizentalCell.self)
        }
    }
}
