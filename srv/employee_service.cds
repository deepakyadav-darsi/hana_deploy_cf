using { employee as emp } from '../db/schema';

@path : 'service/risk'

service empsrv {

    @odata.draft.enabled
   entity demographics as projection on emp.demographics {
      *,
      case 
      when age > 30 then 1
      else 2
       end as critct : Integer,
       
       cast(0 as Integer) as critct1





   }

      @odata.draft.enabled
     entity demog2 as projection on emp.demog2;

     @odata.draft.enabled
     entity education as projection on emp.education;

     

}

annotate empsrv.demographics with  @(UI:

{

  HeaderInfo  : {
      $Type : 'UI.HeaderInfoType',
      TypeName : '',
      TypeNamePlural : 'id_details',
  },
      
  Title: {
        $Type: 'UI.DataField',
        Value: name
      },

      
  Description: {
        $Type: 'UI.DataField',
        Value: employee_id


  },

LineItem  : [
    
  {
    Value : employee_id
  },
  {
    Value : name
  },
  {
     Value : age,
     Criticality : critct
  },
    {
     Value : role,
    Criticality : critct1

  }


],

FieldGroup #GRP1 : {

    $Type : 'UI.FieldGroupType',
    Data : [
        {
    Value : employee_id
  },
  {
    Value : name
  },
  {
     Value : age,
     Criticality : critct
  },
    {
     Value : role
  }
    ]
    
},

FieldGroup #GRP2 : {

    $Type : 'UI.FieldGroupType',
    Data : [
        {
    Value : employee_id
  },
  {
    Value : name
  },
  {
     Value : age,
     Criticality : critct
  },
    {
     Value : role
  }
    ]
    
},

FieldGroup #GRP3 : {

    $Type : 'UI.FieldGroupType',
    Data : [
        {
    Value : employee_id,
    

  },
  {
    Value : name
  },
  {
     Value : age,
     Criticality : critct
  },
    {
     Value : role
  }
    ]
    
},
Facets : [

  {
        $Type  : 'UI.ReferenceFacet',
              Label  : 'Facet_1',
                    Target : '@UI.FieldGroup#GRP1'
                        },

                        
  {
      $Type  : 'UI.ReferenceFacet',
      Label  : 'Facet_2',
      Target : '@UI.FieldGroup#GRP2'
    },
    
  {
      $Type  : 'UI.ReferenceFacet',
      Label  : 'Facet_3',
      Target : '@UI.FieldGroup#GRP3'
    },
    
      {
        $Type : 'UI.ReferenceFacet',
        Label : 'Association_demog2',
        Target : 'empDetails/@UI.FieldGroup#fld_grp1'
      },

         
      {
        $Type : 'UI.ReferenceFacet',
        Label : 'Association_edu',
        Target : 'empeducation/@UI.FieldGroup#edu1'
      }


]

});

annotate empsrv.demog2 with @(UI:
{

    LineItem   : [
          {
    Value : employee_id
  },
  {
    Value : salary
  },
  {
     Value : city,
  },
    {
     Value : department
  },
   {
     Value : employment_type
  }
        
    ],

    FieldGroup #fld_grp1 : {

    $Type : 'UI.FieldGroupType',
    Data : [
        {
    Value : employee_id
  },
  {
    Value : salary
  },
  {
     Value : city,
  },
    {
     Value : department
  },
   {
     Value : employment_type
  }
    ]
    },
    Facets : [

  {
        $Type  : 'UI.ReferenceFacet',
              Label  : 'Facet_1_ent2',
                    Target : '@UI.FieldGroup#fld_grp1'
                        },

                        
    

]

    
},



);

annotate empsrv.education with @(
 UI: 
  {
     
  LineItem   : [
          {
    Value : employee_id
  },
  {
    Value : tenth_school_name
  },
  {
     Value : high_school_name,
  },
    {
     Value : university_name
  }
        
    ],

    FieldGroup #edu1 : {

    $Type : 'UI.FieldGroupType',
    Data : [
        {
    Value : employee_id
  },
  {
    Value : tenth_school_name
  },
  {
     Value : high_school_name,
  },
    {
     Value : university_name
  }
    ]
    },
    Facets : [

  {
        $Type  : 'UI.ReferenceFacet',
              Label  : 'Facet_education',
                    Target : '@UI.FieldGroup#edu1'
                        },

                        
    

]

  }

  


) ;