Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512366;
	b=h3xmS1PrJFq7MM9ZRjjoeyVjOOR/jrrbHIhN46U8LghmqCFUMisK7REYgY7D35+4gc39
	 iMM018KeTgFoZzByAADzWoJsv0C+p+ugo34yFrbBP8XvqAZShflZ+vA5k/YZ5xWNVLyv/
	 Oc/T9dsEtB0mwc+s7HI55+YTvFl6mLVtMQuV69jAShGHKxout8pHzrGYLtLI2Plr610ei
	 Wn7Lqskr2v5/f5f3asr3BgUTHRcUbonYPa6JZheVZpxN9GlMKHNbADV/CndD8TYScr4hs
	 4We9dz/iLy2OyT8uxbqRfOTVq/Gn+ejSxcmrLemY3pszluoPA6SaUcZbCQzG2mqOi9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512366;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=envENBk63TmbN/ckUMAWKQ2/Nj9fW1/DR9Mq4sQWlSk=;
	b=boWO0z6hLpvgvdPGKpFU5cOXgVXY5+r7WsN8fcDna05aJ3iblUWETOPsqz5JyGCJqyRH
	 pxTKGQMLmGZazxNxgdwcwe/U0DeJN1aFzGsm4/QVGlZux8w10FEoye71zS3VkcLewyZUb
	 OrjHon1oDKjdYSWr4gKlmj2BxDnYYLqvDnV44ViqnJgc9/uSSep6hEj9TSi2ZTiSMc0Vo
	 9kulrbVsM5v+1OgMYBWi5Xokshj0YZwxpE7cPWB7F0+7p+V1jLbz0aZ7M0mBgHPgyvRdI
	 XSxOuhXLBtQv26Xv+qSlYEe0IFywFCsUehjGkX93ma10GSusHCT5OjSdCGdg6Y7n0+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HvIsUUTI;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49BE4606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 12:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49BE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HvIsUUTI
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBV9ge2347335;
	Thu, 17 Dec 2026 12:59:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=envENB
	k63TmbN/ckUMAWKQ2/Nj9fW1/DR9Mq4sQWlSk=; b=HvIsUUTI42r4cC7KrxX2SD
	p7V6QSf+PMA7IOuwxCB7W0PqRTPMYV3Stvc5dLB+6fZ8KLdVPURIFx5j61KbLpTz
	aatdsSqvcXcxxLFurXKRli4EH3RipSyWZnCwooLO/x4EEcW4V/6QNhGM27Wv/QzZ
	CKBbg6ZTwkP+dliv6IC+I8IYiysYZinRzC7rOyJ2o9Pm5bOK529tO2K/wKouhqLl
	neXe+3mv7Z0Ghvjnp8ecMjezCJ8nAtmLu97lM6cmhgt+duIOX4rDX08BMAgDeOyt
	qKEfi1qGjSnl9Q7d/t5bayBFq6Z0avnx8YOwzH2MUBiSrCPIu7c/MzpCxM75r4Xw
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwk1af-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 12:59:24 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBYHI32512665;
	Thu, 17 Dec 2026 12:59:23 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jmbh00y2d-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 12:59:23 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BHCxMC238208156
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 12:59:23 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CA3AF58056;
	Thu, 17 Dec 2026 12:59:22 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8EA695805A;
	Thu, 17 Dec 2026 12:59:22 +0000 (GMT)
Received: from [9.16.42.19] (unknown [9.16.42.19])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 17 Dec 2026 12:59:22 +0000 (GMT)
Message-ID: <e51134f5-243c-4288-a725-d064b840db08@linux.ibm.com>
Date: Thu, 17 Dec 2026 06:59:22 -0600
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] vhost: fix potential used ring corruption during
 migration
Content-Language: en-US
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
        davem@davemloft.net, kvm@vger.kernel.org,
        virtualization@lists.linux.dev, netdev@vger.kernel.org,
        li.wang@windriver.com, michael.christie@oracle.com,
        mjrosato@linux.ibm.com
References: <20261216212859.455176-1-kshk@linux.ibm.com>
 <OS3PR01MB10251425F94B85C352B3EC984E75D2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
From: Konstantin Shkolnyy <kshk@linux.ibm.com>
In-Reply-To: <OS3PR01MB10251425F94B85C352B3EC984E75D2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b23dcac cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=9FA5dTSvAAAA:8 a=VnNF1IyMAAAA:8 a=EMlBudoB0bzwjXLLyWQA:9 a=QEXdDO2ut3YA:10
 a=SJrKH111sO7Rm7Y-nST0:22
X-Proofpoint-ORIG-GUID: vWcEBeGqk8ASAsJJdt61Hyc0ZUIqcylw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0OSBTYWx0ZWRfX9+7yGQ85lEdr
 nAiGIogGnwc3DjuZzgvGozmcbr0OHAQW7/odVW1AnuZDoygOfXNhRAMbMPFse7KSDBcv+9MJ8yS
 nnn9ZWWOlPMNqQ/bSlCNuQPI+rgzqUM=
X-Proofpoint-GUID: cTEdUQRGKP_7oh7t56ILhobi9raSQAMZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0OSBTYWx0ZWRfX6ZNApkRHPaJv
 UU4E4uT2F1jjZkLDB0CWh42kX3iaTSQrYpUgQssWmjLaq+kviF0VYiJZ0jYfliRm57dHvqe+2uZ
 GqYDLi0/g7hOPMwXIUPaN8OzwzdBnv9lVRPi5rOpK+Y0EYAx+vvIjUPDABM/xEn9jrTSSgdfH4m
 1WdeHGlfRy4IEmF11K6gANINsfSzx/0flFxRyo8Q8RjCqenar/tQJn4q4sBxgMaJ2Dsv/fH+p2U
 qjyb9A7Ws1dmn+BURnZ60pmeOU/NE5QFI1GfkWIqdaoFxMgvKSK8LEYhmfDLM6eEOcfJBiBtD7r
 iVVzR8Tu50I3DjWQWeVWRkEv37WIG0lrp3pe7vbkAxIi1PT6sl+z8SbciMMsYBNc/x3ROEusw80
 FZP/uAZb5x9Io4kuKZdjkaAoHPQWAvTJqKszvicJ6ImtJy6vH5GvOP19vfBs4d7sQqugZzlys9c
 jztPzvGq2S7E4gMpJ+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170049

Looks the same to me.

On 261217 06:05, Jiaming Fan wrote:
> Is this the same fix as Andrew's from last week ?
> https://lore.kernel.org/all/20261211142519.94248-1-bugs@stellman-greene.com/
> 
>> The loop in log_used() always does only 1 iteration because
>> successful log_write_hva() overwrites the loop limit with 0.
>>
>> Introduce a dedicated variable to store the loop limit.
>>
>> Fixes: 816db7663565 ("vhost: correctly check the return value of translate_desc() in log_used()")
>> Signed-off-by: Konstantin Shkolnyy <kshk@linux.ibm.com>
>> ---
>>   drivers/vhost/vhost.c | 12 ++++++------
>>   1 file changed, 6 insertions(+), 6 deletions(-)
>>
>> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
>> index 241a2e2a6e24..224c9b8d03df 100644
>> --- a/drivers/vhost/vhost.c
>> +++ b/drivers/vhost/vhost.c
>> @@ -2625,17 +2625,17 @@ static int log_write_hva(struct vhost_virtqueue *vq, u64 hva, u64 len)
>>   static int log_used(struct vhost_virtqueue *vq, u64 used_offset, u64 len)
>>   {
>>   	struct iovec *iov = vq->log_iov;
>> -	int i, ret;
>> +	int i, niov, ret;
>>
>>   	if (!vq->iotlb)
>>   		return log_write(vq->log_base, vq->log_addr + used_offset, len);
>>
>> -	ret = translate_desc(vq, (uintptr_t)vq->used + used_offset,
>> -			     len, iov, 64, VHOST_ACCESS_WO);
>> -	if (ret < 0)
>> -		return ret;
>> +	niov = translate_desc(vq, (uintptr_t)vq->used + used_offset,
>> +			      len, iov, 64, VHOST_ACCESS_WO);
>> +	if (niov < 0)
>> +		return niov;
>>
>> -	for (i = 0; i < ret; i++) {
>> +	for (i = 0; i < niov; i++) {
>>   		ret = log_write_hva(vq,	(uintptr_t)iov[i].iov_base,
>>   				    iov[i].iov_len);
>>   		if (ret)
>> --
>> 2.34.1
>>
>>

