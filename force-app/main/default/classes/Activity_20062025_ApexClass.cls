public class Activity_20062025_ApexClass {

    public static string TodayDate;
    public static string Name = 'Roop Kiran reddy';
    public static Date  DynamicDate = system.today(); 
    public Activity_20062025_ApexClass(){
        string TodayDate = '20-06-2025';
        system.debug('This is Constructor Class and Today Date :'+TodayDate);
    }
    public static  void IntializationMethod(){
        system.debug ('Execution of intialization Values Name :'+Name+' And Date'+DynamicDate);
    }
    public static void Dynamic_Calclator( integer A ,integer B){
        
        integer Add = A+B;
        integer Sub = A-B;
        integer Mul = A*B;
        integer Divi = A/B;
        
        system.debug ('Additon :'+Add);
        system.debug ('Substraction :'+Sub);
        system.debug ('Multiplication :'+Mul);
        system.debug ('Division :'+Divi);
    }
    public Static void DoCreate_Account(List<String> name){
        List<Account> acntList = new List<Account>();
        for(string Namevar: name ){
            Account acnt = new Account (Name = Namevar ,Phone ='7659938591' ,customer_status__c = 'Retail');
            acntList.add(acnt);
        }
        insert acntList;
    }
    public string bulk_Acc_Relat_Con(List<string> nameChVar, List<string> Lastname){
        List<Account> AcntLists = new List<Account>();
        for(string inputvar : nameChVar){
            Account CreAccount =new Account(Name = inputvar, phone = '7659810279',Customer_status__c ='Prospect');
            AcntLists.add(CreAccount);
        }
        insert AcntLists;   
        system.debug(AcntLists.size());
        // system.debug ('Account Id'+CreAccount.id); --> how to write bulk data with using for each loop.
        List<Contact> CreContact = new List<Contact>();
        for(integer i=0; i< AcntLists.size(); i++){
            Contact Convar = new Contact (LastName = Lastname[i] , Phone = '8074763277');
            Convar.AccountId = AcntLists[i].id;
            CreContact.add(Convar);
        }
        insert CreContact;
        system.debug (CreContact.size());
        return null;
    }
}



/*Activity_20062025_ApexClass InstanceVar = new Activity_20062025_ApexClass();
List<string> nameChVar = new List<string>{'Kiran Kumars','Lokeshwari Reddy','Satya varalaxmi Reddy', 'Sai Teja reddy'};
List<string> Lastname = new List<string>{'kumar', 'Reddy','S reddy','Teja'};
string Result = InstanceVar.bulk_Acc_Relat_Con(nameChVar , Lastname);
system.debug('Rsuult :'+Result);

List<string> var = new List<string>{'lovely','Radha shyam','Sahoo'};
Activity_20062025_ApexClass.DoCreate_Account(var);

Activity_20062025_ApexClass.Dynamic_Calclator(10,20);

Activity_20062025_ApexClass.IntializationMethod();*/