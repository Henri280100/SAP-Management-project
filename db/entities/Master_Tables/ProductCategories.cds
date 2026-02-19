namespace Practice.Master_Tables;

entity ProductCategories {
  key ProductCategoryCode : String(8)  @title: 'Category Code';
      CategoryName        : String(40) @title: 'Category Name';
      CategoryDescription : String(60) @title: 'Description';
}
