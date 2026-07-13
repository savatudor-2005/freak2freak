import SwiftUI

struct RecievedGivenSegment: View {
    @State private var selected: String = "Received"
    
    @Namespace var name
    
    enum Selection:String{
        case received = "Received"
        case given = "Given"
    }
    
    let segments: [Selection] = [Selection.received, Selection.given]
    let topSpacing: CGFloat = 180
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack(spacing: Padding.none) {
                ForEach(segments, id: \.self) { segment in
                    Button {
                        (selected = segment.rawValue)
                    } label: {
                        VStack {
                            Text(segment.rawValue)
                                .fontWeight(.bold)
                                .foregroundColor(
                                    selected == segment.rawValue
                                        ? .textPrimary : .textMuted
                                )
                            
                            ZStack {
                                Capsule()
                                    .fill(Color.clear)
                                    .frame(width: 100, height: 4)
                                if selected == segment.rawValue {
                                    Capsule()
                                        .fill(Color.accentDefault)
                                        .frame(width: 80, height: 4)
                                        .padding(.bottom, Padding.xs)
                                        .matchedGeometryEffect(
                                            id: "Tab",
                                            in: name
                                        )
                                }
                            }
                        }
                    }
                }
            }
            .background(.bgSurface)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, topSpacing)

        Spacer()
    }
}

#Preview {
    RecievedGivenSegment()
}
