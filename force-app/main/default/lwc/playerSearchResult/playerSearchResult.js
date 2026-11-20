import { LightningElement, wire, api } from 'lwc';
import getCricketerList from '@salesforce/apex/CricketController.getCricketerList';

export default class PlayerSearchResult extends LightningElement {

    allCricketers = [];
    cricketersdata = [];

    selectedPlayer = null;
    selectedPlayerId = null;

    _nationality = '';

    // Receive nationality from parent component
    @api
    get nationality() {
        return this._nationality;
    }

    set nationality(value) {
        this._nationality = value || '';
        this.filterPlayers();
    }

    // Fetch all cricketer records from Apex
    @wire(getCricketerList)
    wiredCricketers({ error, data }) {

        if (data) {
            this.allCricketers = data;
            this.filterPlayers();

            console.log(
                'All Cricketers:',
                JSON.stringify(data)
            );

        } else if (error) {
            console.error(
                'Error fetching cricketers:',
                JSON.stringify(error)
            );
        }
    }

    // Filter players based on selected nationality
    filterPlayers() {

        let filteredPlayers = this.allCricketers;

        if (this._nationality) {
            filteredPlayers = this.allCricketers.filter(
                player =>
                    player.Nationality__c === this._nationality
            );
        }

        // Check whether previously selected player is still available
        const playerStillAvailable = filteredPlayers.some(
            player => player.Id === this.selectedPlayerId
        );

        // Select first available player when necessary
        if (!playerStillAvailable) {
            this.selectedPlayerId = filteredPlayers.length > 0
                ? filteredPlayers[0].Id
                : null;
        }

        // Store selected player's complete record
        this.selectedPlayer = filteredPlayers.find(
            player => player.Id === this.selectedPlayerId
        ) || null;

        // Update player cards and selected border
        this.cricketersdata = filteredPlayers.map(player => ({
            ...player,
            cardClass:
                player.Id === this.selectedPlayerId
                    ? 'title-wrapper selected'
                    : 'title-wrapper'
        }));

        console.log(
            'Filtered Players:',
            JSON.stringify(this.cricketersdata)
        );

        console.log(
            'Selected Player:',
            JSON.stringify(this.selectedPlayer)
        );
    }

    // Handle player card click
    handleClickPlayerCard(event) {

        const playerId = event.currentTarget.dataset.id;

        this.selectedPlayerId = playerId;

        this.filterPlayers();
    }
}