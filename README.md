# SAP PR Request Management System

> A complete backend implementation for Purchase Request management using SAP S/4HANA ABAP, CDS Views, and OData services.

## 📋 Project Overview

This project demonstrates end-to-end SAP backend development by implementing a Purchase Request (PR) management system. The solution enables employees and vendors to raise purchase requests, which are stored, managed, and exposed through modern SAP technologies.

**Key Achievement**: Built a production-ready backend architecture following SAP best practices, from database design to OData service exposure.

---

## 🛠️ Technology Stack

| Technology | Purpose |
|------------|---------|
| SAP S/4HANA 2023 | Core Platform |
| ABAP DDL | Database Table Definition |
| Core Data Services (CDS) | Business Logic Layer |
| SAP Gateway / OData V2 | RESTful Service Exposure |
| Eclipse ADT | Development Environment |

---

## 🏗️ System Architecture
```
┌─────────────────────────────────────┐
│   User Interface Layer              │
│   (UI5 / Postman / Browser)         │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   OData Service Layer               │
│   Z_CDS_PR_REQUEST_CDS              │
│   (RESTful API)                     │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   Business Logic Layer              │
│   CDS View: Z_CDS_PR_REQUEST        │
│   (Data Transformation)             │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   Data Persistence Layer            │
│   Table: ZPR_REQUEST                │
│   (ABAP Transparent Table)          │
└─────────────────────────────────────┘
```

---

## 📊 Database Design

### Table: `ZPR_REQUEST`

The transparent table stores purchase request information with the following structure:

| Field | Type | Length | Description |
|-------|------|--------|-------------|
| `MANDT` | MANDT | - | Client (Key) |
| `PR_ID` | NUMC | 10 | PR Request ID (Key) |
| `REQUESTORID` | CHAR | 12 | Employee/Vendor ID |
| `MATERIAL` | CHAR | 40 | Material Description |
| `QUANTITY` | NUMC | 13 | Requested Quantity |
| `STATUS` | CHAR | 10 | Request Status |
| `CREATED_AT` | TIMN | - | Creation Timestamp |
| `APPROVED_BY` | CHAR | 12 | Approver ID |
| `REMARKS` | CHAR | 100 | Additional Comments |

**Status Values**: NEW | APPROVED | REJECTED | PENDING

---

## 🔍 CDS View Implementation

### View: `Z_CDS_PR_REQUEST`

**Features**:
- Built on top of the transparent table `zpr_request`
- Preserves primary keys for data integrity
- Field-level annotations for metadata
- Direct OData exposure using `@OData.publish: true`
- Authorization check disabled for development purposes

**SQL View Name**: `ZVPRREQUEST`

The CDS view provides a clean, consumption-ready interface for the underlying database table with proper field mappings and annotations.

---

## 🌐 OData Service

### Service Details

- **Service Name**: `Z_CDS_PR_REQUEST_CDS`
- **Entity Set**: `Z_CDS_PR_REQUEST`
- **Protocol**: OData V2
- **Format Support**: JSON, XML

### Endpoints

#### Get All PR Requests
```
GET /sap/opu/odata/sap/Z_CDS_PR_REQUEST_CDS/Z_CDS_PR_REQUEST?$format=json
```

#### Get Single PR Request
```
GET /sap/opu/odata/sap/Z_CDS_PR_REQUEST_CDS/Z_CDS_PR_REQUEST(PR_ID='0000000001')?$format=json
```

#### Filter by Status
```
GET /sap/opu/odata/sap/Z_CDS_PR_REQUEST_CDS/Z_CDS_PR_REQUEST?$filter=Status eq 'NEW'&$format=json
```

### Supported Operations

| Operation | Status | Description |
|-----------|--------|-------------|
| GET | ✅ Implemented | Retrieve PR requests |
| POST | 🔄 Planned | Create new PR requests |
| PUT | 🔄 Planned | Update existing PR requests |
| DELETE | 🔄 Planned | Delete PR requests |

---

## 📁 Repository Structure
```
sap-pr-request-management/
│
├── abap/
│   ├── table/
│   │   └── zpr_request.ddl          # Table definition
│   └── cds/
│       └── z_cds_pr_request.ddl     # CDS view definition
│
├── odata/
│   └── service-details.md            # OData documentation
│
├── screenshots/
│   ├── se11-table.png                # Table structure
│   ├── cds-activation.png            # CDS activation
│   ├── odata-get-browser.png         # Browser test
│   └── gateway-client-get.png        # Gateway client test
│
└── README.md                         # This file
```

---

## 🚀 Getting Started

### Prerequisites
- SAP S/4HANA system access
- Eclipse with ADT (ABAP Development Tools)
- SAP Gateway activated
- Developer key for ABAP development

### Installation Steps

1. **Create Database Table**
   - Open Eclipse ADT
   - Create new ABAP DDL source for table
   - Copy content from `abap/table/zpr_request.ddl`
   - Activate the table

2. **Create CDS View**
   - Create new DDL source for CDS view
   - Copy content from `abap/cds/z_cds_pr_request.ddl`
   - Activate the CDS view

3. **Verify OData Service**
   - Service is auto-generated due to `@OData.publish: true`
   - Check service in transaction `/IWFND/MAINT_SERVICE`
   - Test using SAP Gateway Client or browser

4. **Test the Service**
```bash
   # Using curl
   curl -X GET "https://your-sap-system/sap/opu/odata/sap/Z_CDS_PR_REQUEST_CDS/Z_CDS_PR_REQUEST?$format=json" \
   -u username:password
```

---

## 🧪 Testing

The service has been tested using:

1. **SAP Gateway Client** (`/IWFND/GW_CLIENT`)
   - Verified GET operations
   - Validated JSON/XML responses
   - Confirmed metadata retrieval

2. **Web Browser**
   - Direct URL access
   - JSON format testing
   - Filter and select operations

3. **Expected Response Structure**
```json
   {
     "d": {
       "results": [
         {
           "Client": "100",
           "PR_ID": "0000000001",
           "RequestorID": "EMP001",
           "Material": "Laptop Dell XPS 15",
           "Quantity": "5",
           "Status": "NEW",
           "CreatedAt": "PT12H30M00S",
           "ApprovedBy": "",
           "Remarks": "Urgent requirement for new team"
         }
       ]
     }
   }
```

---

## 🎯 Key Features

- ✅ Clean database design with proper primary keys
- ✅ CDS-based business logic layer
- ✅ OData V2 service ready for consumption
- ✅ RESTful API architecture
- ✅ JSON/XML format support
- ✅ Query filters and selection support
- ✅ UI5-ready backend

---

## 🔮 Future Enhancements

### Phase 1: Backend Completion
- [ ] Implement POST operation for PR creation
- [ ] Add PUT operation for PR updates
- [ ] Add DELETE operation for PR removal
- [ ] Implement validation logic in CDS view

### Phase 2: Business Logic
- [ ] Add approval workflow
- [ ] Implement role-based access control (Employee/Admin/Approver)
- [ ] Add email notifications on status changes
- [ ] Create audit trail functionality

### Phase 3: Frontend Development
- [ ] Build SAP UI5 application
- [ ] Create employee dashboard
- [ ] Develop admin approval interface
- [ ] Add analytics and reporting

### Phase 4: Integration
- [ ] Integrate with SAP MM module
- [ ] Connect to material master data
- [ ] Link with vendor management
- [ ] Add purchase order conversion

---

## 📚 Learning Outcomes

This project demonstrates proficiency in:

- SAP ABAP programming
- Database design using DDL
- Core Data Services (CDS) development
- OData service creation and exposure
- SAP Gateway configuration
- RESTful API design principles
- SAP S/4HANA best practices

---

## 👤 Author

**Harshad Raurale**  
CSE Graduate | SAP ABAP Developer

**Skills**: SAP S/4HANA | ABAP | CDS Views | OData | SAP Gateway | Eclipse ADT

**Connect**:
- GitHub: [@yourusername](https://github.com/yourusername)
- LinkedIn: [your-linkedin-profile](https://linkedin.com/in/yourprofile)
- Email: your.email@example.com

---

## 📄 License

This project is created for educational and portfolio purposes.

---

## 🙏 Acknowledgments

- SAP Community for documentation and best practices
- SAP Learning Hub for training resources
- Open source SAP development community

---

## 📞 Contact & Support

For questions, suggestions, or collaboration opportunities:
- Open an issue in this repository
- Reach out via email or LinkedIn

---

**⭐ If you find this project helpful, please consider giving it a star!**