#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

#define True                1==1
#define False               !True
#define MAX_ACCOUNTS        1000
#define SEPERATOR           ','

FILE* fp;

typedef struct account_data {
    char fName[30];
    char lName[40];
    char accountN[17];
    double balance;
}accountData;

accountData allAccounts[MAX_ACCOUNTS];
accountData currentAccount;

int readDataToMemory(void);
void menu(void);

int openFile(char type[2])
{ 
    fp = fopen("C:\\Work\\Programming\\C\\Banking System\\data.db", type);
    if(fp != NULL) {
        return True;
    }
    else {
        return False;
    }
}

int closeFile()
{
    if(fp != NULL) {
        fflush(fp);
        fclose(fp);
        return True;
    }
    else {
        printf("File couldn't be closed!\n");
        return False;
    }
}

int deleteFile()
{
    closeFile();
    if(remove("C:\\Work\\Programming\\C\\Banking System\\data.db") == 0) {
        return True;
    }
    else {
        printf("\nFile failed to delete!\n");
        return False;
    }
}

void printAccountInfo(accountData myAccount)
{
    printf("Name: %s, %s\nBalance: %.2lf\nAccount Number: %s\n", myAccount.fName, myAccount.lName, myAccount.balance, myAccount.accountN);
}

char *createID()
{
    int size;
    int tmp;
    char plh = '0';
    char tmpS[4];
    int i = 0;
    static char ID[17];

    strcpy(ID, "");

    if (fp != NULL) {
        fseek (fp, 0, SEEK_END);
        size = ftell(fp);

        if (size == 0) {
            //printf("file is empty\n");
            strcpy(ID, "0000");
        }
        else {
            i = 0;
            readDataToMemory();
            while(allAccounts[i].accountN[0] != '\0') {
                i++;
            }
            for(int j = 0; j < (4 - (floor(log10(i))+1)); j++) {
                strncat(ID, &plh, 1);
            }
            sprintf(tmpS, "%d", i);
            for(int j = 0; j < strlen(tmpS); j++) {
                strncat(ID, &tmpS[j], 1);
            }
        }
    }

    return ID;
}

accountData createNewAccount()
{
    accountData newAccount;

    printf("Please input first name: ");
    scanf("%s", &newAccount.fName);

    printf("Please input last name: ");
    scanf("%s", &newAccount.lName);

    printf("Please input initial deposit: ");
    scanf("%lf", &newAccount.balance);

    strcpy(newAccount.accountN, createID());

    return newAccount;
}

int writeDataToFile(accountData newAccount)
{
    int size;

    if (fp != NULL) {
        fseek (fp, 0, SEEK_END);
        size = ftell(fp);

        if (size == 0) {
            //printf("file is empty\n");
            fprintf(fp, "%s,%s,%s,%.2lf", newAccount.fName, newAccount.lName, newAccount.accountN, newAccount.balance);
            return True;
        }
    }
    fprintf(fp, "\n%s,%s,%s,%.2lf", newAccount.fName, newAccount.lName, newAccount.accountN, newAccount.balance);
    return True;
}

int readDataToMemory(void)
{
    char strTemp[1000];
    char strTempBalance[40];
    int iCurrentPosition, iRecordLen, currentAccount;
    int i, j, iWhichInfo;

    if(fp) {
        closeFile(fp);
    }

    openFile("r");      // make it rb later (Add binary)

    currentAccount = 0;
    j = 1;

    while(!feof(fp)) {
        fscanf(fp, "%s", strTemp);

        i = 0;
        iWhichInfo = 1;
        iCurrentPosition = 0;
        iRecordLen = strlen(strTemp);

        while(strTemp[iCurrentPosition]) {
            switch(iWhichInfo) {
                case 1:
                    if(strTemp[iCurrentPosition] != SEPERATOR) {
                        allAccounts[currentAccount].fName[i++] = strTemp[iCurrentPosition];
                    }
                    else {
                        allAccounts[currentAccount].fName[i] = '\0';
                        iWhichInfo++;
                        i = 0;
                    }
                    break;

                case 2:
                    if(strTemp[iCurrentPosition] != SEPERATOR) {
                        allAccounts[currentAccount].lName[i++] = strTemp[iCurrentPosition];
                    }
                    else {
                        allAccounts[currentAccount].lName[i] = '\0';
                        iWhichInfo++;
                        i = 0;
                    }
                    break;

                case 3:
                    if(strTemp[iCurrentPosition] != SEPERATOR) {
                        allAccounts[currentAccount].accountN[i++] = strTemp[iCurrentPosition];
                    }
                    else {
                        allAccounts[currentAccount].accountN[i] = '\0';
                        iWhichInfo++;
                        i = 0;
                    }
                    break;

                case 4:
                    strcpy (strTempBalance, &strTemp[iCurrentPosition]);
                    strTempBalance[iRecordLen - iCurrentPosition + 1] = '\0';
                    allAccounts[currentAccount].balance = (double)atof(strTempBalance);
                    iWhichInfo++;
                    iCurrentPosition = iRecordLen;
                    break;
                default:
                    /*printf("\nEither it's done or broken\n");*/
                    break;
            }

            iCurrentPosition++;

        }

        currentAccount++;
        j++;
    }

    allAccounts[currentAccount].fName[0] = '\0';
    allAccounts[currentAccount].lName[0] = '\0';
    allAccounts[currentAccount].accountN[0] = '\0';
    allAccounts[currentAccount].balance = 0.0;

    closeFile();
    openFile("a+");

    return True;
}

int deleteAccount(void)
{
    char prID[17];
    int i, deletedIndex, size;

    readDataToMemory();

    if(deleteFile() == False) {
        return False;
    }

    printf("\nEnter ID of Account you wish to delete: ");
    scanf("%s", &prID);

    i = 0;
    size = 0;
    deletedIndex = 0;
    while(allAccounts[i].accountN[0] != '\0') {
        if(strcmp(prID, allAccounts[i].accountN) == 0) {
            deletedIndex = i;
        }
        i++;
        size++;
    }
    
    if (openFile("a+") == False) {
        return False;
    }

    for(i = 0; i < size; i++) {
        if(deletedIndex == i) {
            continue;
        }
        writeDataToFile(allAccounts[i]);
    }

    fflush (fp);

    return True;
}

int addMoney(void)
{
    char prID[17];
    int i, modifiedIndex, size;
    float balance = 0.0;

    readDataToMemory();

    if(deleteFile() == False) {
        return False;
    }

    printf("\nEnter ID of Account you wish to add money to: ");
    scanf("%s", &prID);

    i = 0;
    size = 0;
    modifiedIndex = 0;
    while(allAccounts[i].accountN[0] != '\0') {
        if(strcmp(prID, allAccounts[i].accountN) == 0) {
            modifiedIndex = i;
        }
        i++;
        size++;
    }
    
    printf("\nEnter the amount you wish to add: ");
    scanf("%f", &balance);

    allAccounts[modifiedIndex].balance = balance + allAccounts[modifiedIndex].balance;

    if (openFile("a+") == False) {
        return False;
    }

    for(i = 0; i < size; i++) {
        writeDataToFile(allAccounts[i]);
    }

    fflush (fp);

    return True;
}

int removeMoney(void)
{
    char prID[17];
    int i, modifiedIndex, size;
    float balance = 0.0;

    readDataToMemory();

    if(deleteFile() == False) {
        return False;
    }

    printf("\nEnter ID of Account you wish to remove money from: ");
    scanf("%s", &prID);

    i = 0;
    size = 0;
    modifiedIndex = 0;
    while(allAccounts[i].accountN[0] != '\0') {
        if(strcmp(prID, allAccounts[i].accountN) == 0) {
            modifiedIndex = i;
        }
        i++;
        size++;
    }
    
    printf("\nEnter the amount you wish to remove: ");
    scanf("%f", &balance);

    if((allAccounts[modifiedIndex].balance - balance) < 0) {
        printf("\nAmount to great to deduct!\n\n"); // add debt feature
        if (openFile("a+") == False) {
            return False;
        }
        for(i = 0; i < size; i++) {
            writeDataToFile(allAccounts[i]);
        }
        printf("Exiting...\n");
        fflush (fp);
        return False;
    }

    allAccounts[modifiedIndex].balance = allAccounts[modifiedIndex].balance - balance;

    if (openFile("a+") == False) {
        return False;
    }

    for(i = 0; i < size; i++) {
        writeDataToFile(allAccounts[i]);
    }

    fflush (fp);

    return True;
}

void addOrRemoveMoney(void)
{
    int choice = 0;
    printf("\n\n(1)\tWould you like to add\n(2)\tor remove money?\n\n");
    scanf("%d", &choice);
    switch (choice) {
        case 1:
            addMoney();
            break;

        case 2:
            removeMoney();
            break;

        default:
            printf("exiting...\n");
            menu();
            break;
    }
}

void adminMenu(void)
{
    int choice = 100;
    int iAcc = 0;

    printf("\n\n\n\n\n\n\n\t\t-----------WELCOME TO THE ADMIN PANEL-----------\t\t\n");
    printf("\n\nWhat would you like to do?\n");

    while (choice < 6 && choice > 0 || choice == 100) {
        printf("Create Account (1)\nDelete Account (2)\nAdd or Withdraw Money (3)\nEdit Account Info (4)\nSee All Accounts (5)\nManually Read Data to Memory (6)\nExit (9)");
        printf("\nOption: ");
        scanf("%d", &choice);
        switch (choice)
        {
        case 1:
            currentAccount = createNewAccount();
            writeDataToFile(currentAccount);
            break;
        case 2:
            deleteAccount();
            break;
        case 3:
            addOrRemoveMoney();
            break;
        case 4:
            printf("\nWIP\n");
            break;
        case 5:
            iAcc = 0;
            printf("\n\n-----------All Account Info-----------\n\n");
            while(allAccounts[iAcc].fName[0] != '\0') {
                printAccountInfo(allAccounts[iAcc]);
                iAcc++;
            }
            printf("\n\n---------------------------------------\n\n");
            break;
        case 6:
            readDataToMemory();
            break;
        
        default:
            printf("Exiting\n");
            choice = 99;
            break;
        }
    }
}

void menu(void)
{
    int choice = 100;

    printf("\n\n\n\n\n\n\n\t\t-----------WELCOME TO THE STACKY'S BANK-----------\t\t\n");
    printf("\n\nWhat would you like to do?\n");

    readDataToMemory();

    while (choice < 6 && choice > 0 || choice == 100) {
        printf("Create Account (1)\nDelete Account (2)\nAdd or Withdraw Money (3)\nEdit Account Info (4)\nAdmin (5)\nExit (9)");
        printf("\nOption: ");
        scanf("%d", &choice);
        switch (choice)
        {
        case 1:
            currentAccount = createNewAccount();
            writeDataToFile(currentAccount);
            readDataToMemory();
            break;
        case 2:
            deleteAccount();
            break;
        case 3:
            addOrRemoveMoney();
            break;
        case 4:
            printf("\nWIP\n");
            break;
        case 5:
            adminMenu();
            break;
        
        default:
            printf("Exiting\n");
            choice = 99;
            break;
        }
    }

}

void main(void)
{
    if(!openFile("a+")) {
        printf("ERROR OPENING FILE!\n");
        exit(0);
    }

    menu();

    closeFile();
}