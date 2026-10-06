import { LightningElement, wire, track } from 'lwc';
import getAccounts from '@salesforce/apex/AgentforceVibesAccountListController.getAccounts';

/**
 * Displays a list of all Account records with Account ID, Account Name (clickable link),
 * and Agentforce Vibes (Agentforce_Vibes__c) columns in a data table.
 * Includes a search box to filter accounts by name client-side.
 *
 * Data source: AgentforceVibesAccountListController.getAccounts()
 * Surface: lightning__Tab, lightning__AppPage
 */

const COLUMNS = [
    {
        label: 'Account ID',
        fieldName: 'Id',
        type: 'text',
        sortable: false
    },
    {
        label: 'Account Name',
        fieldName: 'accountUrl',
        type: 'url',
        typeAttributes: {
            label: { fieldName: 'Name' },
            target: '_blank',
            tooltip: { fieldName: 'Name' }
        },
        sortable: true
    },
    {
        label: 'Agentforce Vibes',
        fieldName: 'Agentforce_Vibes__c',
        type: 'boolean',
        sortable: true,
        cellAttributes: { alignment: 'center' }
    }
];

export default class AgentforceVibesAccountList extends LightningElement {
    /** Column definitions for lightning-datatable */
    columns = COLUMNS;

    /** All processed account records from Apex */
    accounts;

    /** Error returned from the wire adapter */
    error;

    /** True while data is being fetched */
    isLoading = true;

    /** Current value of the search input */
    @track searchTerm = '';

    /**
     * Wire adapter to retrieve accounts from Apex.
     * Maps each record to include a relative URL for the Account Name link.
     *
     * @param {Object} result - Wire result containing data or error
     */
    @wire(getAccounts)
    wiredAccounts({ data, error }) {
        this.isLoading = false;
        if (data) {
            this.accounts = data.map((account) => ({
                ...account,
                accountUrl: `/${account.Id}`
            }));
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.accounts = undefined;
        }
    }

    /**
     * Handles changes to the search input and updates the search term.
     * @param {Event} event - Input change event
     */
    handleSearch(event) {
        this.searchTerm = event.target.value;
    }

    /**
     * Returns accounts filtered by the current search term (case-insensitive).
     * Returns all accounts when search term is empty.
     * @return {Array}
     */
    get filteredAccounts() {
        if (!Array.isArray(this.accounts)) {
            return [];
        }
        const term = this.searchTerm.trim().toLowerCase();
        if (!term) {
            return this.accounts;
        }
        return this.accounts.filter((acc) =>
            acc.Name.toLowerCase().includes(term)
        );
    }

    /**
     * Returns true when there is an error to display.
     * @return {boolean}
     */
    get hasError() {
        return !!this.error;
    }

    /**
     * Returns true when filtered accounts list is non-empty.
     * @return {boolean}
     */
    get hasAccounts() {
        return this.filteredAccounts.length > 0;
    }

    /**
     * Returns true when data loaded successfully but the filtered list is empty.
     * @return {boolean}
     */
    get isEmpty() {
        return !this.isLoading && !this.error && this.filteredAccounts.length === 0;
    }

    /**
     * Formats the wire error into a human-readable message.
     * @return {string}
     */
    get errorMessage() {
        if (!this.error) {
            return '';
        }
        if (Array.isArray(this.error.body)) {
            return this.error.body.map((e) => e.message).join(', ');
        }
        return this.error?.body?.message ?? 'An unexpected error occurred while loading accounts.';
    }
}