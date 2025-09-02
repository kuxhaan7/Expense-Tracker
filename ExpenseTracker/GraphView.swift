
import SwiftUI

struct GraphView: View {
    @ObservedObject var categoryData: CategoryData
    
    var body: some View {
        VStack {
            Text("Category Distribution")
                .font(.headline)
                .padding()
            
            HStack {
                ForEach(categoryData.categories, id: \.name) { category in
                    VStack {
                        Text(category.name)
                            .font(.caption)
                            .frame(height: 20)
                        Rectangle()
                            .fill(Color.blue)
                            .frame(width: 30, height: CGFloat(categoryData.categoryPercentage(category)) * 2)
                        Text("\(Int(categoryData.categoryPercentage(category)))%")
                            .font(.caption)
                            .frame(height: 20)
                    }
                    .padding(5)
                }
            }
            .padding()
        }
        .padding()
    }
}
