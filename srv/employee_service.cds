using { employee as emp } from '../db/schema';

@path : 'service/risk'
service empsrv {

    @odata.draft.enabled
    entity demographics as projection on emp.demographics {
        *,
        // Corrected virtual field for criticality logic
        case 
            when age > 30 then 1
            else 2
        end as critct : Integer
    }

    @odata.draft.enabled
    entity demog2 as projection on emp.demog2;

    @odata.draft.enabled
    entity education as projection on emp.education;
}

// --- Annotations ---

annotate empsrv.demographics with @(UI: {
    LineItem : [
        { Value : employee_id },
        { Value : name },
        { 
            Value : age,
            Criticality : critct // Reference fixed name
        },
        { 
            Value : role,
            Criticality : critct // Changed critct1 to critct to match definition
        }
    ],

    FieldGroup #GRP1 : {
        $Type : 'UI.FieldGroupType',
       Data : [
        { 
            Value : employee_id, 
            Label : 'Employee ID' 
        },
        { 
            Value : name, 
            Label : 'Full Name' 
        },
        { 
            Value : age, 
            Label : 'Age', 
            Criticality : critct 
        },
        { 
            Value : role, 
            Label : 'Job Role' 
        }
    ]
    },

    Facets : [
        {
            $Type  : 'UI.ReferenceFacet',
            Label  : 'General Information',
            Target : '@UI.FieldGroup#GRP1'
        },
        // {
        //     $Type : 'UI.ReferenceFacet',
        //     Label : 'Secondary Details',
        //     // Note: Ensure 'empDetails' association exists in your schema.cds
        //     Target : 'empDetails/@UI.FieldGroup#fld_grp1' 
        // },
        // {
        //     $Type : 'UI.ReferenceFacet',
        //     Label : 'Education Information',
        //     // Note: Ensure 'empeducation' association exists in your schema.cds
        //     Target : 'empeducation/@UI.FieldGroup#edu1'
        // }
    ]
});

annotate empsrv.demog2 with @(UI: {
    LineItem : [
        { Value : employee_id },
        { Value : salary },
        { Value : city },
        { Value : department },
        { Value : employment_type }
    ],
    FieldGroup #fld_grp1 : {
        $Type : 'UI.FieldGroupType',
        Data : [
            { Value : employee_id },
            { Value : salary },
            { Value : city },
            { Value : department },
            { Value : employment_type }
        ]
    },
    Facets : [{
        $Type  : 'UI.ReferenceFacet',
        Label  : 'Employment Details',
        Target : '@UI.FieldGroup#fld_grp1'
    }]
});

annotate empsrv.education with @(UI: {
    LineItem : [
        { Value : employee_id },
        { Value : tenth_school_name },
        { Value : high_school_name },
        { Value : university_name }
    ],
    FieldGroup #edu1 : {
        $Type : 'UI.FieldGroupType',
        Data : [
            { Value : employee_id },
            { Value : tenth_school_name },
            { Value : high_school_name },
            { Value : university_name }
        ]
    },
    Facets : [{
        $Type  : 'UI.ReferenceFacet',
        Label  : 'Education History',
        Target : '@UI.FieldGroup#edu1'
    }]
});