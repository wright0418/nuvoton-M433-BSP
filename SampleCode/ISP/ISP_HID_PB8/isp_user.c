/***************************************************************************/ /**
                                                                               * @file     isp_user.c
                                                                               * @brief    ISP Command source file
                                                                               * @version  0x32
                                                                               * @date     14, June, 2017
                                                                               *
                                                                               * @note
                                                                               * Copyright (C) 2017-2018 Nuvoton Technology Corp. All rights reserved.
                                                                               ******************************************************************************/
#include <stdio.h>
#include "string.h"
#include "isp_user.h"

uint8_t response_buff[64] __attribute__((aligned(4)));
uint32_t bUpdateApromCmd;
uint32_t g_apromSize, g_dataFlashAddr, g_dataFlashSize;

static uint16_t Checksum(unsigned char *buf, int len)
{
    int i;
    uint16_t c;

    for (c = 0, i = 0; i < len; i++)
    {
        c += buf[i];
    }

    return (c);
}

/* CalCheckSum function removed for code size optimization */

int ParseCmd(unsigned char *buffer, uint8_t len)
{
    static uint32_t StartAddress, StartAddress_bak, TotalLen, TotalLen_bak, LastDataLen, g_packno = 0;
    uint8_t *response;
    uint16_t lcksum;
    uint32_t lcmd, srclen, i, regcnf0, security;
    unsigned char *pSrc;
    static uint32_t gcmd;
    response = response_buff;
    pSrc = buffer;
    srclen = len;
    lcmd = inpw(pSrc);
    outpw(response + 4, 0);
    pSrc += 8;
    srclen -= 8;
    ReadData(Config0, Config0 + 16, (uint32_t *)(response + 8)); // read config
    regcnf0 = *(uint32_t *)(response + 8);
    security = regcnf0 & 0x2;

    /* Removed CMD_SYNC_PACKNO and CMD_CONNECT for code size optimization */

    if ((lcmd) && (lcmd != CMD_RESEND_PACKET))
    {
        gcmd = lcmd;
    }

    /* CMD_GET_FWVER and CMD_GET_DEVICEID removed for code size optimization */

    if (lcmd == CMD_RUN_APROM || lcmd == CMD_RESET)
    {
        outpw(&SYS->RSTSTS, 3);         // clear bit
        i = (FMC->ISPCTL & 0xFFFFFFFC); /* Run APROM */
        outpw(&FMC->ISPCTL, i);
        outpw(&SCB->AIRCR, (V6M_AIRCR_VECTKEY_DATA | V6M_AIRCR_SYSRESETREQ));

        /* Trap the CPU */
        while (1)
            ;
    }
    /* Removed CMD_CONNECT for code size optimization */
    else if ((lcmd == CMD_UPDATE_APROM))
    {
        EraseAP(FMC_APROM_BASE, g_apromSize);
        bUpdateApromCmd = TRUE;
    }

    if ((lcmd == CMD_UPDATE_APROM))
    {
        StartAddress = 0;
        // StartAddress = inpw(pSrc);
        TotalLen = inpw(pSrc + 4);
        pSrc += 8;
        srclen -= 8;
        StartAddress_bak = StartAddress;
        TotalLen_bak = TotalLen;
    }
    /* CMD_UPDATE_CONFIG removed for code size optimization */

    if ((gcmd == CMD_UPDATE_APROM))
    {
        if (TotalLen < srclen)
        {
            srclen = TotalLen; // prevent last package from over writing
        }

        TotalLen -= srclen;
        WriteData(StartAddress, StartAddress + srclen, (uint32_t *)pSrc); // WriteData(StartAddress, StartAddress + srclen, (uint32_t*)pSrc);
        /* memset removed for code size optimization */
        ReadData(StartAddress, StartAddress + srclen, (uint32_t *)pSrc);
        StartAddress += srclen;
        LastDataLen = srclen;

        if (TotalLen == 0)
        {
            /* CalCheckSum removed for code size optimization */
            outps(response + 8, 0);
        }
    }

out:
    lcksum = Checksum(buffer, len);
    outps(response, lcksum);
    ++g_packno;
    outpw(response + 4, g_packno);
    g_packno++;
    return 0;
}
