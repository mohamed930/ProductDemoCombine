//
//  UIImageView.swift
//  Kaber
//
//  Created by Mohamed Ali on 16/08/2023.
//

import UIKit
import Kingfisher
import SensorKit

extension UIImageView {
    func loadImageFromServer(_ url: String, placeHolderName: String = "placeholder") {
        // Start skeleton while waiting
        isSkeletonable = true
        showAnimatedGradientSkeleton()
        
        guard let url = URL(string: url) else {
            self.image = UIImage(named: placeHolderName)
            hideSkeleton()
            return
        }
        
        KF.url(url)
            .loadDiskFileSynchronously()
            .cacheMemoryOnly()
            .fade(duration: 0.25)
            .onProgress { [weak self] _, _ in
                self?.showAnimatedGradientSkeleton()
            }
            .onSuccess { [weak self] result in
                guard let self = self else { return }
                self.hideSkeleton()
                self.image = result.image
            }
            .onFailure { [weak self] _ in
                guard let self = self else { return }
                self.hideSkeleton()
                self.image = UIImage(named: placeHolderName)
            }
            .set(to: self)
    }
}
