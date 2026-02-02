#include<stdio.h>
extern int findCapitals(char * A);
void main()
{
    char A[32];
    printf("Enter the charcter array:");
    for(int i=0;i<32;++i)
    {
        A[i]=getchar();
    }
    int num=findCapitals(A);
    printf("%d",num);
}