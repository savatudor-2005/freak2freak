import SwiftUI

struct ReceivedGivenSegment: View {
    @Binding var selected: Feedback.DirectionType

    @Namespace var name

    let segments: [Feedback.DirectionType] = [.received, .given]
        let topSpacing: CGFloat = 180

    var body: some View {
        VStack(alignment: .leading) {
            HStack(spacing: Padding.none) {
                ForEach(segments, id: \.self) { segment in
                    Button {
                        selected = segment
                    } label: {
                        VStack {
                            Text(segment.rawValue.capitalized)
                                .fontWeight(.bold)
                                .foregroundColor(selected == segment ? .textPrimary : .textMuted)

                            ZStack {
                                Capsule()
                                    .fill(Color.clear)
                                    .frame(width: 100, height: 4)
                                if selected == segment {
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
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    ReceivedGivenSegment(selected: .constant(.received))
}
