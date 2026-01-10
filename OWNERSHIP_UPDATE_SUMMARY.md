# Project Ownership Update Summary

## Changes Made - Updated to Chaitanya

All credentials and author information in the Car Rental System project have been successfully updated from the original author (Dasun) to **Chaitanya**.

### Files Modified:

#### 1. Database Credentials
**File:** `Back_End/src/main/resources/properties.properties`
- **Changed:** Database password from `Dasun1234@` to `Chaitanya@123`
- **Note:** You may want to update this password to your preferred secure password

#### 2. Frontend Metadata
**File:** `Front_End/index.html`
- **Changed:** Author meta tag from "Dasun thamash" to "Chaitanya"
- **Changed:** Owner meta tag from "Dasun thamash" to "Chaitanya"

#### 3. Repository Information
**File:** `README.md`
- **Changed:** Git clone URL from placeholder to `https://github.com/ChaitanyaAndhale/Car-rental-System.git`

#### 4. Java Source Files (47+ files)
All Java source files in the `Back_End/src` directory have been updated:
- **Changed:** All `@author Dasun` tags to `@author Chaitanya`

**Affected directories:**
- `lk/ijse/spring/controller/` (7 files)
- `lk/ijse/spring/service/` (6 files)
- `lk/ijse/spring/service/impl/` (7 files)
- `lk/ijse/spring/entity/` (6 files)
- `lk/ijse/spring/dto/` (6 files)
- `lk/ijse/spring/repo/` (6 files)
- `lk/ijse/spring/config/` (3 files)
- `lk/ijse/spring/advisor/` (1 file)
- `lk/ijse/spring/util/` (1 file)
- `lk/ijse/spring/` (1 file - WebAppInitializer.java)

### Important Notes:

1. **Database Password:** The database password has been changed to `Chaitanya@123`. You should update this to a more secure password of your choice in the `properties.properties` file.

2. **Target/Build Files:** The compiled files in the `target` directory still contain old references. These will be automatically regenerated when you rebuild the project. You can clean them by running:
   ```bash
   mvn clean
   ```

3. **Git Repository:** If you plan to push this to your GitHub repository, make sure the repository URL in README.md matches your actual GitHub repository.

4. **Database Setup:** When you run the application, it will use the new password. Make sure your MySQL database is configured accordingly.

### Next Steps:

1. **Update the database password** in `properties.properties` to your preferred secure password
2. **Clean and rebuild** the project to regenerate compiled files:
   ```bash
   cd Back_End
   mvn clean install
   ```
3. **Update your MySQL password** to match the new password in properties.properties
4. **Test the application** to ensure everything works correctly

---
**Date Updated:** January 10, 2026
**Updated By:** Chaitanya
