#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
#include <unistd.h>
#include <string.h>
#include <sys/stat.h>

/*
 * Unsupported program to add a comment to a SROFF file
 * Not tested on a QL
 */

main(int ac, char **av)
{
    int fd;
    unsigned char *p,*q,*r;
    struct stat s;
    unsigned char clen;
    char xx = 0;
    short ok = (ac == 4 || ac == 6);
    
    if(ok && (fd = open(av[1], O_RDONLY)) > 0)
    {
        fstat(fd, &s);
        p = (unsigned char * ) malloc(s.st_size);
        if(!p)
        {
            perror("out of memory ");
            exit(0);
        }
        read(fd, p, s.st_size);
        close(fd);
    }
    else
    {
        puts("scom infile outfile Comment [SYMBOL value]");
    }

    fd = creat(av[2], 0666);
    if(fd < 0)
    {
        perror("creat ");
        exit;
    }
    r = p + s.st_size;
    for(q = p; q < r;)
    {
        if(*q == 0xfb && *(q+1) == 0x1 && (q == p || *(p-1) != 0xfb)
           && xx == 0)
        {
            xx = 1;
            write(fd, q, 2);
            q += 2; 
            clen = *q++;
            write(fd, &clen, 1);
            write(fd, q, clen);
            q += clen;
            clen = strlen(av[3]);
            write(fd, "\xfb\x02", 2);
            write(fd, (char *) &clen, 1);
            write(fd, av[3], clen);
            if(ac == 6)
            {
                static unsigned char str1[] =
                    {0xfb,0x10,0xff,0xff,0x04,0x54,0x45,0x58,0x54,0xfb,0x06};
                static unsigned char str2[] =
                {0x00,0x00,0x00,0x00,0xff,0xff,0xfb,0x04,0xff,0xff};

                write(fd, str1,sizeof(str1));
                clen = strlen(av[4]);
                write(fd, (char *) &clen, 1);
                write(fd, av[4], clen);
                write(fd, str2,sizeof(str2));
                clen = strlen(av[5]);
                write(fd, av[5], clen);
                write(fd, "\0", 1);
            }
        }
        else
        {
            write(fd, q, 1);
            q++;
	}
    }
    free(p);
    close(fd);
}









