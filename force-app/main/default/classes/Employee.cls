// Ek class Employee banao jisme private variable salary ho aur public variable name ho. 
// Getter/Setter bhi banao salary ke liye jisme check ho ki salary negative na ho.


public class Employee{
    private integer salary;
    public string name;
    
    public integer getSalary() {
        return salary;
    }
    
    public void setSalary(integer newSalary) {
        if (salary >= 0) {
            salary = newSalary;
        }else{
            system.debug('invalid salary');
        }
    }
}