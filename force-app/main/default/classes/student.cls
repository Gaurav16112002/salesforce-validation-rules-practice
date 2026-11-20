public class student {
    private string Name;
    private integer Age;
    private integer Studentsmarks;
    
    
    public string getName(){
        return Name;
    }
    public void setName(string Name1){
        Name = Name1;
    }
    
    
    public integer getAge(){
        return age;
    }
    public void setAge(integer age1){
        age = age1;
    }
    
    
    public integer getStudentsmarks() {
        if (Studentsmarks > 0) {
            return Studentsmarks;
        } else {
            return 0;
        }
    }

    public void setStudentsmarks(Integer marks) {
        Studentsmarks = marks;
    }
    
}