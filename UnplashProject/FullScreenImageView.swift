




import SwiftUI

struct FullScreenImageView: View {
    let image: UnsplashImage
    @State private var isLoading = true

    var body: some View {
        VStack {
            ZStack {
                if isLoading {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: .orange))
                        .scaleEffect(2)
                }

                AsyncImage(url: URL(string: image.urls.full)) { phase in
                    switch phase {
                    case .empty:
                        Color.clear
                    case .success(let img):
                        img
                            .resizable()
                            .scaledToFit()
                            .cornerRadius(15)
                            .onAppear {
                                isLoading = false                            }
                    case .failure:
                        Image(systemName: "photo")
                            .resizable()
                            .scaledToFit()
                            .cornerRadius(15)
                            .foregroundColor(.gray)
                            .onAppear {
                                isLoading = false
                            }
                    @unknown default:
                        EmptyView()
                    }
                }
            }

            Text("Photo by: \(image.user.name)")
                .font(.headline)
                .padding()

            if let url = URL(string: image.urls.full) {
                ShareLink(item: url) {
                    Label("Share Photo", systemImage: "square.and.arrow.up")
                        .font(.headline)
                        .padding()
                        .background(Color.orange.opacity(0.8))
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }

            Spacer()
        }
        .padding()
    }
}
struct FullScreenImageView_Previews: PreviewProvider { static var previews: some View { FullScreenImageView(image: UnsplashImage( id: "1", urls: UnsplashImage.ImageURLs( small: "https://images.unsplash.com/photo-1682685794504-d63d5e97f8e7", full: "https://images.unsplash.com/photo-1682685794504-d63d5e97f8e7" ), user: UnsplashImage.User(name: "John Doe") )) }
}
