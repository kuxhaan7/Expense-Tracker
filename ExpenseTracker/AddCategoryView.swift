import SwiftUI

struct AddCategoryView: View {
    @ObservedObject var categoryData = CategoryData()
    
    @State private var categoryName = ""
    @State private var amount = ""
    
    var body: some View {
        VStack {
            TextField("Category Name", text: $categoryName)
                .padding()
                .textFieldStyle(RoundedBorderTextFieldStyle())
            
            TextField("Amount", text: $amount)
                .padding()
                .textFieldStyle(RoundedBorderTextFieldStyle())
            
            Button(action: {
                if let amountValue = Double(self.amount) {
                    categoryData.addCategory(name: categoryName, amount: amountValue)
                    categoryName = ""
                    self.amount = ""
                }
            }) {
                Text("Add Category")
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            
            GraphView(categoryData: categoryData)
        }
        .padding()
    }
}

struct AddCategoryView_Previews: PreviewProvider {
    static var previews: some View {
        AddCategoryView()
    }
}
