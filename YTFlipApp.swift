import SwiftUI

@main
struct YTFlipApp: App {
    var body: some Scene {
        WindowGroup {
            SetupView()
                .environment(\.layoutDirection, .rightToLeft)
        }
    }
}

struct SetupView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("YouTube Flip")
                    .font(.largeTitle.bold())

                Text("هذا التطبيق يحتوي على إضافة Safari. فعّلها مرة واحدة ثم تشتغل تلقائياً على يوتيوب.")
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 16) {
                    StepRow(number: 1, text: "افتح الإعدادات ← التطبيقات ← Safari ← الإضافات.\n(في iOS 17 وما قبل: الإعدادات ← Safari ← الإضافات)")
                    StepRow(number: 2, text: "فعّل إضافة YouTube Flip.")
                    StepRow(number: 3, text: "اضغط على YouTube Flip واختر «السماح» (Allow) لموقع youtube.com، ويفضّل «دائماً».")
                    StepRow(number: 4, text: "افتح فيديو في Safari. ستظهر أزرار القلب وملء الشاشة على يمين الفيديو، وأزرار السرعة داخل ملء الشاشة.")
                }

                Link(destination: URL(string: "https://m.youtube.com")!) {
                    Text("افتح يوتيوب في Safari")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 6)
                }
                .buttonStyle(.borderedProminent)
                .padding(.top, 8)
            }
            .padding(24)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

struct StepRow: View {
    let number: Int
    let text: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Text("\(number)")
                .font(.subheadline.bold())
                .foregroundStyle(.white)
                .frame(width: 28, height: 28)
                .background(Circle().fill(Color.accentColor))
            Text(text)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}
