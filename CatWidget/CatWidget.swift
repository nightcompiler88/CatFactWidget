//
//  CatWidget.swift
//  CatWidget
//
//  Created by MrK on 13/12/2026.
//

import WidgetKit
import SwiftUI

struct CatFactEntry: TimelineEntry {
    let date: Date
    let fact: CatFact
}

struct CatFactProvider: TimelineProvider {
    func placeholder(in context: Context) -> CatFactEntry {
        CatFactEntry(date: Date(), fact: CatFact.sampleFacts.first!)
    }
    
    func getSnapshot(in context: Context, completion: @escaping (CatFactEntry) -> Void) {
        let entry = CatFactEntry(date: Date(), fact: CatFact.sampleFacts.first!)
        completion(entry)
    }
    
    func getTimeline(in context: Context, completion: @escaping (Timeline<CatFactEntry>) -> Void) {
        let entry = CatFactEntry(date: Date(), fact: CatFact.sampleFacts.randomElement()!)
        let timeline = Timeline(entries: [entry], policy: .after(Date().addingTimeInterval(3600)))
        completion(timeline)
    }
}

struct CatFactWidgetEntryView: View {
    var entry: CatFactProvider.Entry
    
    @ViewBuilder
    var body: some View {
        
        let content = VStack {
            Text("Cat fact")
                .font(.caption)
                .bold()
            Text(entry.fact.text)
                .font(.footnote)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(4)
        }
        
        if #available(iOS 17.0, macOS 14.0, *) {
            content.containerBackground(for: .widget) {
                Color.clear
            }
        } else {
            content.background(Color.clear)
        }
    }
}

struct CatFactWidget: Widget {
    
    let kind: String = "CatFactWidget"
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: CatFactProvider()) { entry in
        let base = CatFactWidgetEntryView(entry: entry)
            if #available(iOS 17.0, macOS 14.0, *) {
                base.containerBackground(for: .widget) {
                    Color.clear
                }
            } else {
                base.background(Color.clear)
            }
        }
        .configurationDisplayName("Cat fact of the hour!")
        .description("Learn something about cats.")
        
        #if os(iOS)
        .supportedFamilies([.systemSmall, .systemMedium])
        #elseif os(macOS)
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge])
        #endif
        
    }
}
