//
//  ViewController.swift
//  MoodTracker
//
//  Created by Isaac Alvarez on 2/1/26.
//
import UIKit
class ViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    @IBOutlet weak var dateValue: UIDatePicker!
    @IBOutlet weak var feelingValue: UISlider!
    @IBOutlet weak var pastFeeling: UILabel!
    @IBOutlet weak var currentFeeling: UILabel!
    @IBAction func saveMoodPressed(_ sender: UIButton) {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        let dateText = formatter.string(from: dateValue.date)
        if (feelingValue.value < 0){
            pastFeeling.text = "FEELING VALUE ERROR: TOO LOW"
        } else if (feelingValue.value < 21){
            pastFeeling.text = "On \(dateText), you felt 😢"
        } else if (feelingValue.value < 41){
            pastFeeling.text = "On \(dateText), you felt 🙁"
        } else if (feelingValue.value < 61){
            pastFeeling.text = "On \(dateText), you felt 😐"
        } else if (feelingValue.value < 81){
            pastFeeling.text = "On \(dateText), you felt 🙂"
        } else if (feelingValue.value < 101){
            pastFeeling.text = "On \(dateText), you felt 😄"
        } else if (feelingValue.value > 100){
            pastFeeling.text = "FEELING VALUE ERROR: TOO HIGH"
        }
    }
    @IBAction func feelingChange(_ sender: UISlider) {
        if (feelingValue.value < 0){
            currentFeeling.text = "FEELING VALUE ERROR: TOO LOW"
        } else if (feelingValue.value < 21){
            currentFeeling.text = "Feeling: Very Sad 😢"
        } else if (feelingValue.value < 41){
            currentFeeling.text = "Feeling: Sad 🙁"
        } else if (feelingValue.value < 61){
            currentFeeling.text = "Feeling: Neutral 😐"
        } else if (feelingValue.value < 81){
            currentFeeling.text = "Feeling: Happy 🙂"
        } else if (feelingValue.value < 101){
            currentFeeling.text = "Feeling: Very Happy 😄"
        } else if (feelingValue.value > 100){
            currentFeeling.text = "FEELING VALUE ERROR: TOO HIGH"
        }
    }
}

