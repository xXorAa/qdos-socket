#include <stdio.h>
#include <sys/socket.h>
# include <netinet/in.h>
# include <netdb.h>

int main(int ac, char **av)
{
    struct hostent *h;
    unsigned int bro;
    struct sockaddr_in name;
    
    if(ac == 2)
    {
        h = gethostbyname(*(av+1));
        if(h)
        {
            name.sin_addr = *((struct in_addr *) h->h_addr);
            bro = name.sin_addr.s_addr;
            h = gethostbyaddr((char *)&bro, sizeof(long), AF_INET);
            printf("host = %s\n", h->h_name);
        }
        else
        {
            herror("hosts");
        }
    }
}
