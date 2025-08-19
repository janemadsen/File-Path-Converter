//
//  ContentView.swift
//  File Path Converter
//
//  Created by Jane Madsen on 8/7/25.
//

import SwiftUI

struct ContentView: View {
    @State var text = ""
    
    var convertedText: String {
        let fileName = URL(string: String(text.dropLast()))?.lastPathComponent ?? ""
        let url = text.dropFirst().dropLast().replacingOccurrences(of: "/Users/janemadsen", with: "~").replacingOccurrences(of: " ", with: "%20")
        
        return "Complete [\(fileName)](openany://file/open?path=\(url))\n\n## Rubric\n\nAll lab exercises are complete and correct."
    }
    
    var body: some View {
        TextField("", text: $text)
        
        Text(convertedText)
        
        Button("Copy") {
            let pasteboard = NSPasteboard.general
            pasteboard.clearContents()
            pasteboard.setString(String(convertedText.debugDescription.dropFirst().dropLast()), forType: .string)
        }
    }
}

#Preview {
    ContentView()
}
