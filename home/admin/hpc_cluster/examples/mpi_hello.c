#include <mpi.h>
#include <stdio.h>

int main(int argc, char **argv) {
    MPI_Init(NULL, NULL);

    // Rank of processes
    int rank;
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);

    // Number of processes
    int size;
    MPI_Comm_size(MPI_COMM_WORLD, &size);

    // Get name of processor
    char host[MPI_MAX_PROCESSOR_NAME];
    int len;
    MPI_Get_processor_name(host, &len);
    printf("Hello from processor %s, rank %d out of %d processors\n", host, rank, size);
    MPI_Finalize();
    return 0;
