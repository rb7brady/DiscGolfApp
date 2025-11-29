import SwiftUI
struct DemoSizingView: View {
    var body: some View {
        VStack {
            ZStack {
                RoundedRectangle(cornerRadius: 33)
                    .foregroundColor(.darkBrown)
                    .frame(maxWidth:200, maxHeight: 150)
                VStack{
                    Text("Roses are red, ")
                    Image("Rose")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth:50)
                        .foregroundColor(.blue)
                    Text("violets are bluee, ")
                        .bold(true)
                        .foregroundColor(.yellow)
                }
            }
            ZStack {
                RoundedRectangle(cornerRadius: 33)
                    .foregroundColor(.darkBrown)
                    .frame(maxWidth:200, maxHeight: 150)
                VStack{
                    Text("I just love")
                    Image("Heart")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth:50)
                        .foregroundColor(.red)
                    Text("Coding With You")
                }
            }
        }
        .foregroundColor(.white)
    }
}

#Preview {
    DemoSizingView()
}
