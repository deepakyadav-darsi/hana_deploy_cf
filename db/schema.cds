namespace employee;

using { managed } from '@sap/cds/common';

entity demographics : managed {
  key  employee_id : String(100);
    name : String(100) @mandatory;
    role : String(100) ;
    age : Integer @mandatory ;
    
   critct1 : Integer;

   empDetails : Association to demog2
    on empDetails.employee_id = employee_id;

   empeducation : Association to education
    on empeducation.employee_id = employee_id;


}

entity demog2 : managed {
key employee_id : String(100);
salary : String(100);
city : String(100);
department : String(100);
employment_type : String(100)

}

entity education : managed {

  key employee_id  : String(100);
  tenth_school_name : String(100);
  high_school_name : String(100);
  university_name : String(100)

}




