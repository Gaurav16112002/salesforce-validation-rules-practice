import { LightningElement , track , wire } from 'lwc';
import getaccountlist from '@salesforce/apex/wireDemo.getaccountlist';

const columns = [
    {label : 'Name' , fieldName : "Name"},
    {label : 'Id' , fieldName : "Id"}
];

export default class WireDatatable extends LightningElement {
    @track columns = columns;
    @track data = [];
    
    @wire (getaccountlist )
    wiredaccount({data,error}){
        if(data){
            this.data = data;
        }else if(error){
            console.log("error occupised")
        }
    }
}