import { LightningElement, wire } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';

import { getObjectInfo, getPicklistValues } from 'lightning/uiObjectInfoApi';
import CRICKETER_OBJECT from '@salesforce/schema/Cricketer__c';
import NATIONALITY_FIELD from '@salesforce/schema/Cricketer__c.Nationality__c';


export default class PlayerSearchFilter extends NavigationMixin(LightningElement) {

    recordTypeId;
    optionsArray = [];
    selectedCricketerNationality = '';

    // Get Cricketer object information
    @wire(getObjectInfo, { objectApiName: CRICKETER_OBJECT })
    objectInfos({ data, error }) {
        if (data) {
            this.recordTypeId = data.defaultRecordTypeId;
            console.log('Record Type Id:', this.recordTypeId);
        } else if (error) {
            console.error('Object Info Error:', JSON.stringify(error));
        }
    }

    // Get Nationality picklist values
    @wire(getPicklistValues, {
        recordTypeId: '$recordTypeId',
        fieldApiName: NATIONALITY_FIELD
    })
    nationalityFieldValues({ data, error }) {
        if (data) {
            this.optionsArray = data.values.map(item => ({
                label: item.label,
                value: item.value
            }));

            console.log('Picklist Options:', JSON.stringify(this.optionsArray));
        } else if (error) {
            console.error('Picklist Error:', JSON.stringify(error));
        }
    }

    // Navigate to New Cricketer record page
    createCricketers() {
        this[NavigationMixin.Navigate]({
            type: 'standard__objectPage',
            attributes: {
                objectApiName: CRICKETER_OBJECT.objectApiName,
                actionName: 'new'
            }
        });
    }

    // Handle nationality selection
    handleOptionChange(event) {
        this.selectedCricketerNationality = event.detail.value;

        console.log(
            'Selected Nationality:',
            this.selectedCricketerNationality
        );
    }

    handleOptionChange(event) {
    this.selectedCricketerNationality = event.detail.value;

    console.log(
        'Selected Nationality:',
        this.selectedCricketerNationality
    );
}
}