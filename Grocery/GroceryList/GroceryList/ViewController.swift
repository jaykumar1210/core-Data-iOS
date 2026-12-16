//
//  ViewController.swift
//  GroceryList
//
//  Created by MacStudent on 2017-08-09.
//  Copyright © 2017 MacStudent. All rights reserved.
//

import UIKit
import CoreData

class ViewController: UIViewController {
    
    let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
    
    var nItem : List? = nil
    
    @IBOutlet weak var entryItem: UITextField!

    @IBOutlet weak var entryNote: UITextField!
    
    @IBOutlet weak var entryQty: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
        
        if nItem != nil
        {
            entryItem.text = nItem?.item
            entryNote.text = nItem?.note
            entryQty.text = nItem?.qty
            
        }
        
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

    
    @IBAction func cancelTapped(_ sender: Any) {
        dismissVC()
    }
    
    @IBAction func saveTapped(_ sender: Any) {
        guard let item = entryItem.text, !item.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            let alert = UIAlertController(title: "Item required", message: "Enter an item name before saving.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
            present(alert, animated: true, completion: nil)
            return
        }
        let record = nItem ?? List(context: context)
        record.item = item
        record.note = entryNote.text
        record.qty = entryQty.text
        do {
            try context.save()
            dismissVC()
        } catch {
            context.rollback()
            let alert = UIAlertController(title: "Save failed", message: error.localizedDescription, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
            present(alert, animated: true, completion: nil)
        }
    }
    func dismissVC()
    {
        navigationController?.popViewController(animated: true)
    }
    
}
