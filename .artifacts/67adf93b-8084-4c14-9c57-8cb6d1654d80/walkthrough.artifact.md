# Walkthrough - Lab A9: Adapter & ListView (Thực đơn quán ăn)

Implements Lab A9 instructions covering Custom Adapters (`BaseAdapter`), ListView, ViewHolder pattern, empty view handling (`setEmptyView`), item click/long click listeners, and dynamic item adding with validation.

## Changes

### Data Model & Resources
- [MonAn.java](file:///C:/Users/Dieu/AndroidStudioProjects/A9_231A290074/app/src/main/java/vn/edu/vhu/ltdd/a9listview/MonAn.java): Created data model for food items (`MonAn`) with name, description, price (stored as `int`), image resource ID, and price formatting (`dinhDangGia`).
- [strings.xml](file:///C:/Users/Dieu/AndroidStudioProjects/A9_231A290074/app/src/main/res/values/strings.xml): Added all required strings for titles, hints, buttons, empty state, toasts, and validation error messages.
- Vector Drawables (`mon1.xml` to `mon5.xml`): Created vector drawables in `res/drawable` to serve as food item placeholder images.

### Layouts
- [item_mon_an.xml](file:///C:/Users/Dieu/AndroidStudioProjects/A9_231A290074/app/src/main/res/layout/item_mon_an.xml): Designed single-row layout containing an `ImageView` and vertical `LinearLayout` for name/description, and price `TextView`.
- [activity_main.xml](file:///C:/Users/Dieu/AndroidStudioProjects/A9_231A290074/app/src/main/res/layout/activity_main.xml): Designed main screen with input fields (`edtTen`, `edtGia`), "Add" button, instruction text, `ListView`, and empty view `tvTrong`.

### Adapter & Activity
- [MonAnAdapter.java](file:///C:/Users/Dieu/AndroidStudioProjects/A9_231A290074/app/src/main/java/vn/edu/vhu/ltdd/a9listview/MonAnAdapter.java): Created custom adapter extending `BaseAdapter` with 4 required methods (`getCount`, `getItem`, `getItemId`, `getView`) and optimized with the `ViewHolder` pattern (`setTag`/`getTag`).
- [MainActivity.java](file:///C:/Users/Dieu/AndroidStudioProjects/A9_231A290074/app/src/main/java/vn/edu/vhu/ltdd/a9listview/MainActivity.java): Implemented activity logic with sample data initialization, adapter binding, `setEmptyView`, item click listener (Toast + Log), item long-click deletion (`remove` + `notifyDataSetChanged` + `return true`), and `themMon()` validation with smooth scrolling.

## Verification Results

- **Gradle Build**: Successfully built (`app:assembleDebug` passed with exit code 0).
- **Code Inspection**: All classes compile cleanly without errors.
