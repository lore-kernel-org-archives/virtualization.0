Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565642;
	b=df2nR0fPfa0exIhmJtJEp1qRRLv8q94jmCZ0HTjfMmAj3gTsJhn6qDYQwZ4HvqtLkVjI
	 v2YykQRe8jgPXBrr34zF7b2GLI2YKbLqXHbjXyKoDSuy1I+L6Ib9HDpuN96ihVMmqZ1Ft
	 eyXgfPIZx8i08l/zC9HhsPPUilfiz9V5pyuAqJKTq1jvX3Bme60z+2AEucK4Ql7KRj7SI
	 uB4U5tINns4Jrbm4Y5KnoqopwLmFIaqghMCEGIMDe82E18pAowosxxguRDXWQveDnRWCK
	 ehRqivBKO+yMOmbbO+dEcaGWQMyJZYPwi1mAoXB7yDOmKTyoMJsJZS1k1Fo4FJA3Hsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7dPoToi7wqDqD/cLD6+V9OsYASUpbwH1+CIUPKKfxPM=;
	b=4/2CQlRqgdogOgqilWBRUZhwUKQvaGq9CquBdPQbb8fIuCQtmGjF6qTZDPxb6e3KwHZ8
	 OFQ6sMx0iGGfYdo7r2FY5Z0gw0w3YS1CN0Yv/P5EgDXcdlmqegupYPA3HCgVQiYsf/Dq+
	 1yIIWmNK3AWSFAx/ZvHpUAORO9laUi6cK0o6dT7yITQxl5gpo0LzZfazimLvUmlrRXgCv
	 4aTTKoNh0TxQ4PRRb2Aoenb5OzrVjuzoio9krKI+XuTNK8SmqBk4z3wQffYvhTqwyMl28
	 VeHHYaUr1e5xjgUF5J2LH3nN+goUbFcYvqHjHnRB4BAXHnlM+eNT2jCDaXcNK9q5ubg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kXClp9QP;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842BA606A31D
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 03:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 842BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kXClp9QP
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI0vEt42378589;
	Fri, 18 Dec 2026 03:47:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=7dPoTo
	i7wqDqD/cLD6+V9OsYASUpbwH1+CIUPKKfxPM=; b=kXClp9QPE+q9mzWypvRCAS
	wTeMSiCa47IOBYbM01tqFDlOh0ow3GfgYA/pDkkiAAYom9S5B7d2Vw2nQKkjilPY
	Hv/1H3hiZvp6yEn5UB34mnjxOk7IIVsEag2FURYZ/z98qwW4ZTddOwN4hzGMjy8X
	vkHJ048UoJkR5x9qtHhTV77+7Cad7KETgu5RyLUcberq1GSvTEZrXKqEJltf0LAN
	Sm80BWG1UGtPedDA2PnMngsc+Wv2YFeuShMQPOjlnsqX9DjTD5ZaXc1VvVJ2Mxo8
	mRXq2yCvsVkgnH/2dgdwMaoRM/OEiCMgdcQWQwiGa5ILRCOplvWKrwn5nWVLqXOg
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemx9me-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 03:47:20 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3hAKU1359772;
	Fri, 18 Dec 2026 03:47:19 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jmw5x808s-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 03:47:19 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BI3lI9Q63832450
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 03:47:18 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7E74D5805E;
	Fri, 18 Dec 2026 03:47:18 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5464B5805A;
	Fri, 18 Dec 2026 03:47:18 +0000 (GMT)
Received: from [9.61.249.199] (unknown [9.61.249.199])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 03:47:18 +0000 (GMT)
Message-ID: <d5d18c61-c07b-4bf1-8e27-91fa9703c406@linux.ibm.com>
Date: Thu, 17 Dec 2026 21:47:18 -0600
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
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
        davem@davemloft.net, kvm@vger.kernel.org,
        virtualization@lists.linux.dev, netdev@vger.kernel.org,
        michael.christie@oracle.com, mjrosato@linux.ibm.com
References: <20261216213207.455768-1-kshk@linux.ibm.com>
 <OS3PR01MB10251785149A4554B5E416186E75D2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: Konstantin Shkolnyy <kshk@linux.ibm.com>
In-Reply-To: <OS3PR01MB10251785149A4554B5E416186E75D2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMyBTYWx0ZWRfX92F4ZUsv/XOV
 FY5+41ZJuVoXx2FiqjDgyQdVqBy4dAOlMhz9jocS/xVpBYLnqUiXjNTKnmgdYIkf+FZWc0ELpgs
 E3DpIKLE9JbyRcdMtvHoZF9hArj3RrE=
X-Proofpoint-GUID: SD7CqBuSRYvrLRW4eNyxosw-fE7XlOeW
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b24acc9 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=JmNXbkE1y8DAgYOhQWEA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: WPsQ1ATDVdPBd7-XS5P7ukVCno1rkm0w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMyBTYWx0ZWRfXxb/yNbs5QCHg
 1k6O+bJwoThagrSAfwkhUpiU8P2+OdGSOiLzBtGiyXaCYTWy1S1w/UTxEPcRQX9fXWccFteCRft
 WbHMC8I2XVBq51T2FoQHDmYonhJofDtlsoYrjy2S+PHlQNfWuhYJWVHAfffWANjiNienDMbQPCE
 UkxSwhj1+In6YBkmQA/Vown1KgH96/R2Z6GVHlqTEbIghkLgdZUviSwU93k+2or32AhOTsotcYC
 3es+1s0pwOhwuNdQp3BOALxvGuvxBNRZTKCmYVkOYjKXw6gnFwZHWFScjDiJSWOqVBf6GZ9+aAq
 GGn5Z0PmjSGt85FmREy1wP3lrPIEgdqWmjafJfI0sFDuWulmG3H8gJ+/+3RfMkpIrJEzWYQMr+2
 3qLsEbdBBbR787pKqAi7J1/15dxkZtx0UKKdQOw4JvoWWmeQGTgZZcTOB6kpT8SxitWmCmZQTvE
 2hKE3YJM5jwOJi6bZcQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180013

On 261217 06:18, Jiaming Fan wrote:
> I don't understand what this fix does.
> 
> is it simply fixing a return value that no one is receiving?
> 
> maybe this cannot be a bugfix and carry `Fixes` ?
> 
I agree, this patch is no good. After spending more time with 
log_write_hva() I have more questions than answers.

The function is passed a HVA range as hva and len and its job is to call 
log_write() for corresponding GPA ranges.

The outer loop, at the end of each iteration, increments hva and 
decrements len by the same amount.
Then it does the next iteration on the resulting, now smaller, HVA range 
- a "tail" of the previous range.
This continues until len drops to 0.

Inside each iteration, an inner loop walks a list of HVA ranges 
umem->list and, for each, intersects it with the above (hva, len) range, 
then translates the intersection to a GPA range and calls log_write() on 
it. This part I understand.

But I don't understand the purpose of the outer loop - why do we need to 
iterate on an ever-shrinking HVA range?
Wouldn't the very first iteration already call log_write() for every 
existing intersection and completely finish the work already?

Another question - what, if anything, needs to be done if intersections 
with umem->list don't completely cover the HVA range passed to the 
function? Right now it returns -EFAULT only when absolutely no 
intersections exist, otherwise it just silently processes whatever 
intersections exist.

