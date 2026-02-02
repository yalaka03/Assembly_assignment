#include<stdio.h>
extern short int hamingdistance(short int A,short int B);
void main()
{
    short int A,B,C;
    printf("Enter A:");
    scanf("%hd",&A);
    printf("Enter B:");
    scanf("%hd",&B);
    C=hamingdistance(A,B);
    printf("%hd\n",C);
}