#include<stdio.h>
extern void rotateby90(short int* arr);
void main()
{
    
    
    short int A[8][8];
    printf("Enter the array\n");
    for(int i=0;i<8;++i)
    {
        for(int j=0;j<8;++j)
        {
            scanf("%hd",&A[i][j]);
        }
    }
    rotateby90(&A[0][0]);
    for(int i=0;i<8;++i)
    {
        for(int j=0;j<8;++j)
        {
            printf("%hd ",A[i][j]);
        }
        printf("\n");
    }

}