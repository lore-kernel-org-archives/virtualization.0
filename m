Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617345;
	b=vfQh+WZ/s0kMIGviEcgcGEfObz2p9FVtUr/3ZMymGYC0x2OOWKvLrKVHQy2sUMD3ImoE
	 xy3F692vIVtRtWPR2sUN6cM/zj29cOCCu4fSO/Yan+vYl9JJvkmSnUbj1rmYAVEV0fC/g
	 rEwCE0AZ9ZTOUXgJhiqCjfcvfqM3zPl+ErIAV+w+CcNjI70mD4eaqOdNS/72KGIRo8kLf
	 UnTFUzlZLmG5ZD2x0D5c2pGLSdkW8o3NCozKTuFRji730VwueueHPrcbnaCcLdhg+oTed
	 i9cBWML09hQcSw+QKVoQVzO++PQNdRoJiUqIlvrLhcI0r21o8b7ySxJo4Qbessbu8Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617345;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LA1zekCb38+2GOu1YLSVvMjCwLOk6yGPSo+rRZ7Z6Bo=;
	b=vUm9627Z1TdaWPAD1yF5oHsgJd2nutwb8wqvpObUg17Y0GW/2g0HfOezofiE5g3p/UcZ
	 CMB6A4g1tdofFigr/Vaniru4tcQVEf2KPzK2sBlhUcmpoNZRVzIwTNxQWseXepHHAUrdN
	 F6NrnTJDEU7jsQb3P1AtOS/v1WrBgTRXr4Zu0CwnE9T5QeyNfRhrXwHtbkO2trxtDZXUJ
	 Q5cXt8D9LvJD+jOFRhqvu7rd03lPmAXNgNaQFmGOP9fnxvHL0Lp62VqJXI3v3phFeHTVh
	 I3hE67X0X4AkVMbexCuqiSD/+We0MmXIyd1SeZ18ig4SATKXcacNwA+xDIBb2T9nkpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gqlNAjK+;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C548606A32D
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 18:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C548606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gqlNAjK+
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIG0778082135;
	Fri, 18 Dec 2026 18:09:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=LA1zek
	Cb38+2GOu1YLSVvMjCwLOk6yGPSo+rRZ7Z6Bo=; b=gqlNAjK+oNgIBtE13tlxnf
	J28yN55zdGGmzm8dGb6G3StfRWyE7ObFR7BFwnPPRiEAWMwVYEKFPrWe2XIoRrgX
	zt4Kz1CEYmZ/3DmK/cEzryPu52OPJy+xSbgsJd9WR//+3rPlajSGlaoXwmtBhNKR
	U4DnKL3/zJYMy4EhZEYCGroQ4Kp6tIboscTw/GfG5FQ3XNxk54O+n9xtZ2hgsGuO
	+c5U1jUIl/vyLaJuWPjxqddxNT56yPwWq8gz2g0QVY6vUFsno26Hjv1fdOSBNVzM
	lxAmmHouroHB3nEJGu6xNDctSRhXrw/j+TJU8wWpZkZozPEOf9QAOA++/jpJnazg
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyen26rb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 18:09:03 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIG4Mh13284621;
	Fri, 18 Dec 2026 18:09:02 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jmhp95b6u-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 18:09:02 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com [10.241.53.105])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BII87wa12518042
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 18:08:07 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7318E58055;
	Fri, 18 Dec 2026 18:09:01 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3B17D58061;
	Fri, 18 Dec 2026 18:09:01 +0000 (GMT)
Received: from [9.61.240.249] (unknown [9.61.240.249])
	by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 18:09:01 +0000 (GMT)
Message-ID: <42686e91-9b9d-4605-b59d-125490578e98@linux.ibm.com>
Date: Fri, 18 Dec 2026 12:09:01 -0600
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
Subject: Re: [PATCH] vhost: properly report invalid HVA in dirty page logging
Content-Language: en-US
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
        davem@davemloft.net, kvm@vger.kernel.org,
        virtualization@lists.linux.dev, netdev@vger.kernel.org,
        michael.christie@oracle.com, mjrosato@linux.ibm.com
References: <20261216213207.455768-1-kshk@linux.ibm.com>
 <OS3PR01MB10251785149A4554B5E416186E75D2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
 <d5d18c61-c07b-4bf1-8e27-91fa9703c406@linux.ibm.com>
 <OS3PR01MB10251378CA8584C9ABB87BCD2E75C2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
From: Konstantin Shkolnyy <kshk@linux.ibm.com>
In-Reply-To: <OS3PR01MB10251378CA8584C9ABB87BCD2E75C2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MSBTYWx0ZWRfXyizV1OSGOk6W
 tQAxFKr5+C6QbYJ9aZVqwXUw84uu8b4/tXpgu05HR7BtBKUgqsYqhvS8KzGHw3OAU7/wq6hcNo5
 PV15aKzQV9PP9wbKcWBJ643FETP1v0M=
X-Proofpoint-GUID: 4EMP86t5vJCutfrjTvbxe5JGwgSGy8_M
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b2576c0 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=20KFwNOVAAAA:8 a=S0uuDp5ZTJSeLfBImG4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: KNLT63rthJL9zF80jvQ-VSvBc9uCULGl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MSBTYWx0ZWRfX1dw6BFV5AZ4j
 YV5e6ckw2fsdBsvh6Q6g1LDjR6qozJEf8r+qmJdKA0ifXSjdMSwtmK0xvhm/Z0nHpJFypLeZuHA
 wp8vgdY/D5C5b6KPiMDfeWmVhQyW0zVR+eSHxN4KDDtDmHbpvBxIN8z9qLKOpftLMWQwTO859Ql
 Y6vikxvlv8+He5IUM1EdXcV4LO12y5d2oBHPiWULutMe07KO+jfcm50LweDuy+D2F01CG1xAqtH
 0LQF7bNrcDYYZ6I2PjoLcgexTJU/+ZWnwJeLYKfOoF8E34l2htJ4d5oZisgjJGC+p63JNrDPF5p
 t8Sepod5wLr4MUF3eUfGU3mUy6/JX41Qh0l6ywNlGdbaBjUx76nSh2AObKslA0hV2Ch/Tdw/O9a
 3VSnZ/pZ203PMH0f0/RpV2g/172OPuN/ZaSq5v5hVHXpGDOAvrKgpm3rNjAaxN5EDURZTq9pr7/
 jhcsL4KeSKD38wewxYw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180071

On 261218 04:02, Jiaming Fan wrote:
>> On 261217 06:18, Jiaming Fan wrote:
>>> I don't understand what this fix does.
>>>
>>> is it simply fixing a return value that no one is receiving?
>>>
>>> maybe this cannot be a bugfix and carry `Fixes` ?
>>>
>> I agree, this patch is no good. After spending more time with
>> log_write_hva() I have more questions than answers.
>>
>> The function is passed a HVA range as hva and len and its job is to call
>> log_write() for corresponding GPA ranges.
>>
>> The outer loop, at the end of each iteration, increments hva and
>> decrements len by the same amount.
>> Then it does the next iteration on the resulting, now smaller, HVA range
>> - a "tail" of the previous range.
>> This continues until len drops to 0.
>>
>> Inside each iteration, an inner loop walks a list of HVA ranges
>> umem->list and, for each, intersects it with the above (hva, len) range,
>> then translates the intersection to a GPA range and calls log_write() on
>> it. This part I understand.
>>
>> But I don't understand the purpose of the outer loop - why do we need to
>> iterate on an ever-shrinking HVA range?
> There ?
> 
> MST requested that, and v4 added the loop:
> 
> https://lore.kernel.org/all/20190114125357-mutt-send-email-mst@kernel.org/
> https://lore.kernel.org/all/20190116085442.3836-1-jasowang@redhat.com/
>> Wouldn't the very first iteration already call log_write() for every
>> existing intersection and completely finish the work already?
>>
>> Another question - what, if anything, needs to be done if intersections
>> with umem->list don't completely cover the HVA range passed to the
>> function? Right now it returns -EFAULT only when absolutely no
>> intersections exist, otherwise it just silently processes whatever
>> intersections exist.
>>
>>

OK, according to your links, the initial implementation (v2) of 
log_write_hva() didn't have the outer loop.

Michael S. Tsirkin commented on it:
   "But there's one point left here: if len crosses a region boundary,
   but doesn't all fall within a region, we don't consistently report 
-EFAULT.

   So I suspect we need to start by finding a region that contains hva.
   If there are many of these - move right to the end of the
   leftmost one and then repeat until we run out of len
   or fail to find a region and exit with -EFAULT."

(It sounds like he wants -EFAULT whenever the HVA range passed to 
log_write_hva() has any area not covered by ranges in umem->list.)

In response, v3 added the outer loop, with a "check and log the case of 
range overlap" comment. But, it looks like this new v3 (still the 
current implementation) is identical to v2 in when it returns -EFAULT. 
-EFAULT is still only returned when there is no coverage at all, and v3 
still forgives partial coverage.

It looks like trying to combine log_write()'s with coverage checking in 
the same pass results in complicated code.

Maybe it would be easier to do all log_write()'s as a first step 
(exactly as v2 does), and then follow with coverage checking as a 
separate step?

But introducing an exhaustive check now might break something...
A minimal cleanup could be to just return it to v2 - it'd be simpler and 
produce the same effects faster.

