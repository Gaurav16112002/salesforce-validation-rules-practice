import { LightningElement } from 'lwc';

export default class DigitalGreeting extends LightningElement {

    currentTime;
    greeting = 'Hello';
    colorIndex = 0;

    colors = [
        'lightblue',
        'lightgreen',
        'lightyellow',
        'lightpink',
        'lavender'
    ];

    connectedCallback() {
        this.updateTime();

        setInterval(() => {
            this.updateTime();
        }, 1000);
    }

    updateTime() {
        let now = new Date();

        this.currentTime = now.toLocaleTimeString();

        let hour = now.getHours();

        if (hour < 12) {
            this.greeting = 'Good Morning 🌅';
        }
        else if (hour >= 12 && hour < 15) {
            this.greeting = 'Good Afternoon ☀️';
        }
        else {
            this.greeting = 'Good Evening 🌇';
        }
    }

    changeColor() {
        this.colorIndex++;

        if (this.colorIndex >= this.colors.length) {
            this.colorIndex = 0;
        }

        this.template.querySelector('.main-container').style.backgroundColor =
            this.colors[this.colorIndex];
    }


    handleclick() {
        this.template.querySelector('c-child-component').function1();
    }
}