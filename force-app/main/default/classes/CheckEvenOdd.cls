/*
public class Employee22{
    public string name = 'jack';
    public string depart = 'it';
    public integer salary = 20000;
}


public class Calci {
    public Integer a = 11;
    public Integer b = 10;
    public void sum() {
        Integer add = a + b;
        System.debug('Sum = ' + add);
    }
}






public class EmployeeSalary {
    
    public Integer calculateSalary(Integer basic, Integer bonus) {
        Integer totalSalary = basic + bonus;
        return totalSalary;
    }
}

*/


public class CheckEvenOdd {
    public void checkNum(Integer number1) {
        if (number1 / 2 == 0) {
            System.debug(number1 + ' is even');
        } else {
            System.debug(number1 + ' is odd');
        }
    }
}