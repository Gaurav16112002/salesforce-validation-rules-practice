trigger contactTrigger on Contact (before insert,before update) {
    
    /*
    1. Contact — Email Required
	Contact insert/update karte waqt agar Email blank ho, record save nahi hona chahiye.
	Error:Email is required.  
	Error:phone is required. 

	Contact insert/update karte waqt check karo ki same Email wala Contact already exist karta hai ya nahi.
	Agar duplicate mile:
	Contact with this email already exists.


	summary
	Simple Summary (Steps में)
	नए Contacts (Trigger.new) में से सारे phone numbers निकालकर एक list में रखा।
	उस list के आधार पर database से existing Contacts निकाले जिनका phone match करता है।
	हर नए record को, हर existing record के साथ compare किया (nested loop से)।
	अगर phone match मिला → error दे दिया, "ये phone पहले से है"।
	*/
    
    for (Contact c1 : trigger.new){
        
        if (string.isBlank(c1.Email)){
            c1.addError('email is required/Compulsary to save record');
    
        }if (c1.Phone == null){
            c1.addError('Phone is required');
        }
    }
    
    list<string> emailsList = new list<string>();
    for (contact c2 : trigger.new){
        if (c2.Email != null){
            emailsList.add(c2.Email);
        }
    }
    
    list<contact> mailAlredyExist = [select Id,Email from Contact where Email In : emailsList];
    
    for (contact c3 : trigger.new) {
    
    for(Contact c4 : mailAlredyExist) {
        if (c3.Email == c4.Email) {
            c3.addError('mail alredy Exist');
        }
    }
    }
}