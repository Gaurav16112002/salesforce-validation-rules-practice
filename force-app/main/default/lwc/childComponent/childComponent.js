import { LightningElement, api, track } from 'lwc';
export default class ChildComponent extends LightningElement {
    itemname = 'Salesforce Noob';
    component = 'first salesforce component';
    @api myname = 'Gaurav';

    @track fullname = {firstname:"",lastname:""}

    handlechange(event) {
        const field = event.target.name;

        if (field === 'firstname'){
            this.fullname.firstname = event.target.value;
        }
        else if (field === 'lastname'){
            this.fullname.lastname = event.target.value;
        }
    }

    @api function1(){
        this.myname = 'Gaurav Dadhore Kajli Betul Madhya Pradesh';
    }

}