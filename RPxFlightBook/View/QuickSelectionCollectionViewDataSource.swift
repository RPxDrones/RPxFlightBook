//
// Created by Anton Matosov on 8/10/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import UIKit

class QuickSelectionCollectionViewDataSource: NSObject, UICollectionViewDataSource, UICollectionViewDelegate {

//    weak var presenter: QuickSelectionPresenter!
    var presenter = QuickSelectionPresenter()
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var owner: UIViewController?

    override func awakeFromNib() {
        super.awakeFromNib()

        DispatchQueue.main.async {
            self.doInit()
        }
    }
    
    func doInit() {
        self.collectionView.register(nibWithCellNamed: "QuickSelectCell")
        self.collectionView.register(nibWithCellNamed: "QuickSelectAddNewCell")

        self.collectionView.delegate = self
        self.collectionView.dataSource = self


        presenter.items.producer.startWithResult {
            newItems in
            self.collectionView.reloadData()
            let newItem = IndexPath(item: newItems.value!.count - 1, section: 0)
            self.collectionView.scrollToItem(at: newItem,
                    at: [.centeredHorizontally],
                    animated: false)
        }
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        print("selected item \(indexPath)")

        if indexPath.row == self.presenter.items.value.count {
//            self.presenter.addNewItem()
            self.owner?.performSegue(withIdentifier: "NewModel", sender: self)
        } else {
            presenter.selectedItem(atIndex: indexPath.row)
        }
    }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.presenter.items.value.count + 1
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if indexPath.row < self.presenter.items.value.count {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "QuickSelectCell", for: indexPath) as! QuickSelectionCollectionViewCell

            let item = self.presenter.items.value[indexPath.row];
            cell.image.image = item.image
            cell.title.text = item.name
            return cell
        } else {
            return collectionView.dequeueReusableCell(withReuseIdentifier: "QuickSelectAddNewCell", for: indexPath)
        }
    }


}
