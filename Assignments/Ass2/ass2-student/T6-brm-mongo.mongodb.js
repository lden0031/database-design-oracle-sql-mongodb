// *****PLEASE ENTER YOUR DETAILS BELOW*****
// T6-brm-mongo.mongodb.js

// Student ID: 35894342
// Student Name: Lingsha Deng

// ===================================================================================
// DO NOT modify or remove any of the comments below (items marked with //)
// Do not use .pretty() in your code, it is not required
//
// -- Submission Declaration - must not be removed - removal will result in no marks being awarded --
// In submitting this SQL script, I confirm that this is my own work without coding assistance from Generative AI
// ===================================================================================

// Use (connect to) your database - you MUST update xyz001
// with your authcate username

//use("abc001");
use("lden0031");

// (b)
// PLEASE PLACE REQUIRED MONGODB COMMAND TO CREATE THE COLLECTION HERE
// YOU MAY PICK ANY COLLECTION NAME
// ENSURE that your query is formatted and has a semicolon
// (;) at the end of this answer

// Drop collection
db.customer.drop();

// Create collection and insert documents
db.customer.insertMany([{
    "_id": 1,
    "customer_name": "Michael Benjamin",
    "customer_business": "FreshBox",
    "customer_address": "55 Lonsdale Street, Melbourne, 3008",
    "customer_phone": "0478901017",
    "customer_stats": {
        "number_of_quotes": 5,
        "number_of_jobs": 4,
        "total_paid_jobcost": "$8950.00",
        "total_unpaid_jobcost": "-"
    },
    "quotes": [
        {
            "quote_no": 1,
            "quote_prepared_on": "02-May-2026",
            "preferred_start_date": "10-May-2026",
            "start_location": "Melbourne",
            "end_location": "Sydney",
            "quote_cost": "$1500.00",
            "assigned_to_job": "Y",
            "job_cost": "$1600.00"
        },
        {
            "quote_no": 2,
            "quote_prepared_on": "05-May-2026",
            "preferred_start_date": "12-May-2026",
            "start_location": "Melbourne",
            "end_location": "Brisbane",
            "quote_cost": "$2200.00",
            "assigned_to_job": "Y",
            "job_cost": "$2100.00"
        },
        {
            "quote_no": 3,
            "quote_prepared_on": "10-May-2026",
            "preferred_start_date": "18-May-2026",
            "start_location": "Sydney",
            "end_location": "Adelaide",
            "quote_cost": "$1800.00",
            "assigned_to_job": "Y",
            "job_cost": "$1950.00"
        },
        {
            "quote_no": 4,
            "quote_prepared_on": "15-May-2026",
            "preferred_start_date": "22-May-2026",
            "start_location": "Perth",
            "end_location": "Melbourne",
            "quote_cost": "$3500.00",
            "assigned_to_job": "Y",
            "job_cost": "$3300.00"
        },
        {
            "quote_no": 27,
            "quote_prepared_on": "10-Jun-2026",
            "preferred_start_date": "20-Jun-2026",
            "start_location": "Melbourne",
            "end_location": "Mildura",
            "quote_cost": "$950.00",
            "assigned_to_job": "N",
            "job_cost": "-"
        }
    ]
},
{
    "_id": 4,
    "customer_name": "Alexander Noah",
    "customer_business": "-",
    "customer_address": "56 Bourke Street, Melbourne, 3001",
    "customer_phone": "0478901007",
    "customer_stats": {
        "number_of_quotes": 6,
        "number_of_jobs": 4,
        "total_paid_jobcost": "$2550.00",
        "total_unpaid_jobcost": "$1600.00"
    },
    "quotes": [
        {
            "quote_no": 5,
            "quote_prepared_on": "03-May-2026",
            "preferred_start_date": "11-May-2026",
            "start_location": "Melbourne",
            "end_location": "Geelong",
            "quote_cost": "$500.00",
            "assigned_to_job": "Y",
            "job_cost": "$550.00"
        },
        {
            "quote_no": 6,
            "quote_prepared_on": "06-May-2026",
            "preferred_start_date": "14-May-2026",
            "start_location": "Ballarat",
            "end_location": "Melbourne",
            "quote_cost": "$600.00",
            "assigned_to_job": "Y",
            "job_cost": "$600.00"
        },
        {
            "quote_no": 7,
            "quote_prepared_on": "12-May-2026",
            "preferred_start_date": "20-May-2026",
            "start_location": "Melbourne",
            "end_location": "Sydney",
            "quote_cost": "$1600.00",
            "assigned_to_job": "Y",
            "job_cost": "$1600.00"
        },
        {
            "quote_no": 8,
            "quote_prepared_on": "18-May-2026",
            "preferred_start_date": "25-May-2026",
            "start_location": "Sydney",
            "end_location": "Brisbane",
            "quote_cost": "$1400.00",
            "assigned_to_job": "Y",
            "job_cost": "$1400.00"
        },
        {
            "quote_no": 28,
            "quote_prepared_on": "11-Jun-2026",
            "preferred_start_date": "22-Jun-2026",
            "start_location": "Sydney",
            "end_location": "Dubbo",
            "quote_cost": "$880.00",
            "assigned_to_job": "N",
            "job_cost": "-"
        },
        {
            "quote_no": 29,
            "quote_prepared_on": "12-Jun-2026",
            "preferred_start_date": "19-Jun-2026",
            "start_location": "Adelaide",
            "end_location": "Melbourne",
            "quote_cost": "$1400.00",
            "assigned_to_job": "N",
            "job_cost": "-"
        }
    ]
},
{
    "_id": 5,
    "customer_name": "Jack Ethan",
    "customer_business": "-",
    "customer_address": "61 Ann Street, Brisbane, 4101",
    "customer_phone": "0434567013",
    "customer_stats": {
        "number_of_quotes": 7,
        "number_of_jobs": 6,
        "total_paid_jobcost": "$9912.50",
        "total_unpaid_jobcost": "$3400.00"
    },
    "quotes": [
        {
            "quote_no": 9,
            "quote_prepared_on": "01-May-2026",
            "preferred_start_date": "08-May-2026",
            "start_location": "Brisbane",
            "end_location": "Gold Coast",
            "quote_cost": "$400.00",
            "assigned_to_job": "Y",
            "job_cost": "$400.00"
        },
        {
            "quote_no": 10,
            "quote_prepared_on": "04-May-2026",
            "preferred_start_date": "15-May-2026",
            "start_location": "Brisbane",
            "end_location": "Sydney",
            "quote_cost": "$1900.00",
            "assigned_to_job": "Y",
            "job_cost": "$1900.00"
        },
        {
            "quote_no": 11,
            "quote_prepared_on": "14-May-2026",
            "preferred_start_date": "21-May-2026",
            "start_location": "Sydney",
            "end_location": "Melbourne",
            "quote_cost": "$1700.00",
            "assigned_to_job": "Y",
            "job_cost": "$1700.00"
        },
        {
            "quote_no": 12,
            "quote_prepared_on": "20-May-2026",
            "preferred_start_date": "28-May-2026",
            "start_location": "Melbourne",
            "end_location": "Adelaide",
            "quote_cost": "$1650.00",
            "assigned_to_job": "Y",
            "job_cost": "$1650.00"
        },
        {
            "quote_no": 13,
            "quote_prepared_on": "01-Jun-2026",
            "preferred_start_date": "10-Jun-2026",
            "start_location": "Perth",
            "end_location": "Sydney",
            "quote_cost": "$4262.50",
            "assigned_to_job": "Y",
            "job_cost": "$4262.50"
        },
        {
            "quote_no": 14,
            "quote_prepared_on": "15-Jun-2026",
            "preferred_start_date": "22-Jun-2026",
            "start_location": "Darwin",
            "end_location": "Brisbane",
            "quote_cost": "$3400.00",
            "assigned_to_job": "Y",
            "job_cost": "$3400.00"
        },
        {
            "quote_no": 30,
            "quote_prepared_on": "14-Jun-2026",
            "preferred_start_date": "21-Jun-2026",
            "start_location": "Brisbane",
            "end_location": "Cairns",
            "quote_cost": "$2500.00",
            "assigned_to_job": "N",
            "job_cost": "-"
        }
    ]
},
{
    "_id": 8,
    "customer_name": "Emma ",
    "customer_business": "Kreate Curtain",
    "customer_address": "42 Collins Street, Melbourne, 3000",
    "customer_phone": "0423456002",
    "customer_stats": {
        "number_of_quotes": 7,
        "number_of_jobs": 6,
        "total_paid_jobcost": "$5800.00",
        "total_unpaid_jobcost": "$3100.00"
    },
    "quotes": [
        {
            "quote_no": 15,
            "quote_prepared_on": "02-May-2026",
            "preferred_start_date": "09-May-2026",
            "start_location": "Melbourne",
            "end_location": "Frankston",
            "quote_cost": "$300.00",
            "assigned_to_job": "Y",
            "job_cost": "$300.00"
        },
        {
            "quote_no": 16,
            "quote_prepared_on": "05-May-2026",
            "preferred_start_date": "13-May-2026",
            "start_location": "Melbourne",
            "end_location": "Sydney",
            "quote_cost": "$1550.00",
            "assigned_to_job": "Y",
            "job_cost": "$1550.00"
        },
        {
            "quote_no": 17,
            "quote_prepared_on": "11-May-2026",
            "preferred_start_date": "19-May-2026",
            "start_location": "Sydney",
            "end_location": "Canberra",
            "quote_cost": "$900.00",
            "assigned_to_job": "Y",
            "job_cost": "$900.00"
        },
        {
            "quote_no": 18,
            "quote_prepared_on": "20-May-2026",
            "preferred_start_date": "27-May-2026",
            "start_location": "Melbourne",
            "end_location": "Adelaide",
            "quote_cost": "$1600.00",
            "assigned_to_job": "Y",
            "job_cost": "$1600.00"
        },
        {
            "quote_no": 19,
            "quote_prepared_on": "25-May-2026",
            "preferred_start_date": "02-Jun-2026",
            "start_location": "Adelaide",
            "end_location": "Perth",
            "quote_cost": "$3100.00",
            "assigned_to_job": "Y",
            "job_cost": "$3100.00"
        },
        {
            "quote_no": 20,
            "quote_prepared_on": "05-Jun-2026",
            "preferred_start_date": "12-Jun-2026",
            "start_location": "Brisbane",
            "end_location": "Sydney",
            "quote_cost": "$1450.00",
            "assigned_to_job": "Y",
            "job_cost": "$1450.00"
        },
        {
            "quote_no": 21,
            "quote_prepared_on": "12-Jun-2026",
            "preferred_start_date": "20-Jun-2026",
            "start_location": "Sydney",
            "end_location": "Melbourne",
            "quote_cost": "$1471.74",
            "assigned_to_job": "N",
            "job_cost": "-"
        }
    ]
},
{
    "_id": 17,
    "customer_name": "Lily Charlotte",
    "customer_business": "-",
    "customer_address": "18 Chapel Street, Melbourne, 3004",
    "customer_phone": "0423456012",
    "customer_stats": {
        "number_of_quotes": 5,
        "number_of_jobs": 0,
        "total_paid_jobcost": "-",
        "total_unpaid_jobcost": "-"
    },
    "quotes": [
        {
            "quote_no": 22,
            "quote_prepared_on": "03-May-2026",
            "preferred_start_date": "10-May-2026",
            "start_location": "Melbourne",
            "end_location": "Geelong",
            "quote_cost": "$450.00",
            "assigned_to_job": "N",
            "job_cost": "-"
        },
        {
            "quote_no": 23,
            "quote_prepared_on": "08-May-2026",
            "preferred_start_date": "16-May-2026",
            "start_location": "Melbourne",
            "end_location": "Sydney",
            "quote_cost": "$1650.00",
            "assigned_to_job": "N",
            "job_cost": "-"
        },
        {
            "quote_no": 24,
            "quote_prepared_on": "15-May-2026",
            "preferred_start_date": "22-May-2026",
            "start_location": "Sydney",
            "end_location": "Newcastle",
            "quote_cost": "$750.00",
            "assigned_to_job": "N",
            "job_cost": "-"
        },
        {
            "quote_no": 25,
            "quote_prepared_on": "22-May-2026",
            "preferred_start_date": "30-May-2026",
            "start_location": "Sydney",
            "end_location": "Brisbane",
            "quote_cost": "$1550.00",
            "assigned_to_job": "N",
            "job_cost": "-"
        },
        {
            "quote_no": 26,
            "quote_prepared_on": "02-Jun-2026",
            "preferred_start_date": "09-Jun-2026",
            "start_location": "Brisbane",
            "end_location": "Rockhampton",
            "quote_cost": "$2081.00",
            "assigned_to_job": "N",
            "job_cost": "-"
        }
    ]
},
{
    "_id": 18,
    "customer_name": "Victoria Ella",
    "customer_business": "Flintstone Store",
    "customer_address": "94 Henley Beach Road, Adelaide, 5095",
    "customer_phone": "0401234020",
    "customer_stats": {
        "number_of_quotes": 1,
        "number_of_jobs": 0,
        "total_paid_jobcost": "-",
        "total_unpaid_jobcost": "-"
    },
    "quotes": [
        {
            "quote_no": 300,
            "quote_prepared_on": "17-May-2026",
            "preferred_start_date": "25-May-2026",
            "start_location": "29 Kuranda Road, Adelaide SA 5030",
            "end_location": "9 Albatros Drive, Mount Gambier SA 5270",
            "quote_cost": "$1000.00",
            "assigned_to_job": "N",
            "job_cost": "-"
        }
    ]
}]);

// List all documents you added
db.customer.find();

// (c)
// PLEASE PLACE REQUIRED MONGODB COMMAND/S FOR THIS PART HERE
// ENSURE that your query is formatted and has a semicolon
// (;) at the end of this answer
// Filters enterprise targets using specific regional criteria:
// 1. Applies a case-sensitive regular expression (/.*Melbourne.*/) to target values inside customer_address.
// 2. Uses dot notation path evaluation to restrict profiles to recurring interactions (number_of_quotes >= 2).
// Projection maps explicit boolean flag fields (1) to selectively display data attributes while hiding metadata.
db.customer.find(
    {
        "customer_address": /.*Melbourne.*/,
        "customer_stats.number_of_quotes": {
            "$gte": 2
        }
    },
    {
        "_id": 1, "customer_name": 1, "customer_address": 1, "customer_phone": 1, "customer_stats": 1
    }
);


// (d)
// PLEASE PLACE REQUIRED MONGODB COMMAND/S FOR THIS PART HERE
// ENSURE that your query is formatted and has a semicolon
// (;) at the end of this answer

// (i)  Add the new customer
// Initializes a baseline empty profile trace for corporate target 'Patrick Bosse'.
// Instantiates 'quotes' as a clean, empty array literal ready to receive structural updates.
db.customer.insertOne({
    "_id": 1001,
    "customer_name": "Patrick Bosse",
    "customer_business": "-",
    "customer_address": "6 Lily Street, Canberra ACT, 2601",
    "customer_phone": "0490824009",
    "customer_stats": {
        "number_of_quotes": 0,
        "number_of_jobs": 0,
        "total_paid_jobcost": '-',
        "total_unpaid_jobcost": '-'
    },
    "quotes": []
});

// Show the customer details
db.customer.find(
    { "_id": { "$eq": 1001 } }
);

// (ii) Add new quote
// 1. $inc simultaneously scales summary metrics up by 1 (+1 quote, +1 job).
// 2. $set re-evaluates financial stats with an updated formatted string.
// 3. $push injects a new sub-document map into the historical nested quotes array.
db.customer.updateOne(
    { "_id": 1001 },
    {
        "$inc": {
            "customer_stats.number_of_quotes": 1,
            "customer_stats.number_of_jobs": 1
        },
        "$set": {
            "customer_stats.total_paid_jobcost": "$3200.00"
        },
        "$push": {
            "quotes": {
                "quote_no": 2002,
                "quote_prepared_on": "04-Jun-2026",
                "preferred_start_date": "09-Jun-2026",
                "start_location": "Adelaide SA",
                "end_location": "Melbourne VIC",
                "quote_cost": "$3200.00",
                "assigned_to_job": "Y",
                "job_cost": "$3200.00"
            }
        }
    }
);

// Show the customer details
db.customer.find(
    { "_id": { "$eq": 1001 } }
);

// End of file - do not remove