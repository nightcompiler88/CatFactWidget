//
//  CatWidgetLiveActivity.swift
//  CatWidget
//
//  Created by MrK on 13/12/2026.
//

import ActivityKit
import WidgetKit
import SwiftUI

struct CatWidgetAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        // Dynamic stateful properties about your activity go here!
        var emoji: String
    }

    // Fixed non-changing properties about your activity go here!
    var name: String
}

struct CatWidgetLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: CatWidgetAttributes.self) { context in
            // Lock screen/banner UI goes here
            VStack {
                Text("Hello \(context.state.emoji)")
            }
            .activityBackgroundTint(Color.cyan)
            .activitySystemActionForegroundColor(Color.black)

        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded UI goes here.  Compose the expanded UI through
                // various regions, like leading/trailing/center/bottom
                DynamicIslandExpandedRegion(.leading) {
                    Text("Leading")
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("Trailing")
                }
                DynamicIslandExpandedRegion(.bottom) {
                    Text("Bottom \(context.state.emoji)")
                    // more content
                }
            } compactLeading: {
                Text("L")
            } compactTrailing: {
                Text("T \(context.state.emoji)")
            } minimal: {
                Text(context.state.emoji)
            }
            .widgetURL(URL(string: "http://www.apple.com"))
            .keylineTint(Color.red)
        }
    }
}

extension CatWidgetAttributes {
    fileprivate static var preview: CatWidgetAttributes {
        CatWidgetAttributes(name: "World")
    }
}

extension CatWidgetAttributes.ContentState {
    fileprivate static var smiley: CatWidgetAttributes.ContentState {
        CatWidgetAttributes.ContentState(emoji: "😀")
     }
     
     fileprivate static var starEyes: CatWidgetAttributes.ContentState {
         CatWidgetAttributes.ContentState(emoji: "🤩")
     }
}

#Preview("Notification", as: .content, using: CatWidgetAttributes.preview) {
   CatWidgetLiveActivity()
} contentStates: {
    CatWidgetAttributes.ContentState.smiley
    CatWidgetAttributes.ContentState.starEyes
}
