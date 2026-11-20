// public class ClassName {
 //   public static void animal() {
   //     string name = 'Dog'
   // }
//}


//public class ClassName {
  //  public static void animal() {
    //    String name = 'Dog';
      //  System.debug(name);
    //}
//}


//public class ClassName {
  //  public String name = 'Dog';
//}


//public class employee{
  //  public string name = 'gaurav';
    //public integer age = 23;
//}


public class myfirstclass{
    public string name = 'Gaurav';
    
    public void sayhello(){
        system.debug('hello my name is' + name);
    }
    
    public static void greek(String personName){
        system.debug('hello' + personName);
     }
    
    public static void sum(integer a, integer b){
        integer total = a+b;
        system.debug('sum of ' + a + ' & ' + b + '=' + total);
    }
    
    public static void fullname(String firstName, String lastName){
        string concat = firstName + ' ' + lastName;
        system.debug('full name = ' + concat);
    }
    
    public static void multiplication(integer a , integer b){
        integer total = a*b;
        system.debug('multiplication of'+ a + '&' + b + '=' + total);
    }
}