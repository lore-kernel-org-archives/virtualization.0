Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629529;
	b=ObZwx5xGg3nBTnZ1bGw2yZiOp6OFv+1KIRPQFHHcQ2FvI5/K0vEtsXoXm04tMF1drgoW
	 xW6A+3IVwN6zjp4Pu+MBrxaK0sXgGEqQSPUlOU9rccNljRtGwekc4SJGFj5liVlfGH9ja
	 jYx0HMXgGyX/MxfbXfBPZzmf1I1QO7kpXuCwjc71lE2XpQdD8Tj/sD49JppY7rUsvpXPI
	 sQwEe6mbLeD/QayfEIMoZiX6Kcn4FWUbyqKpuhOBhhGP2p7TAI9zkr9aJ2h6pMcj+1fMx
	 4nct/7Vk2G+KY6R86u1DAtDC9S8gjm/0b4zkS6Ypg+nfvyRZWkXHHpIkBzT4fytYyRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629529;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oMPZKQr085NZuqmvbr6uf7yz9rfdvKeS8VfaPP+EJnk=;
	b=jT6KyDNk4Ngnf5H4hErS9o/vUgzVTyN0SRO7DoNdRAMrhMoJUqpYzpqXjLjzJ/Dc1pnk
	 t7VyR0wGAuV4nc/vxsXPjw8VQzuxqvgA6gUnQfF1tvMg0cctFy3Juo0cL6v9F41p0n4+u
	 /b6mdH2Z7QTlSHo57Y6DJOYjwtUCAqMtwLlceLLp9+kSU8AmVb/C0q4N6Eor6wTdNsWw8
	 roQ/7t9I1042tzJPhlojYKinMvpQegEGIKzzaCiVZq3Mz1AyfdrEmXqrbpSDQZ7uxcTyN
	 0bRc9mnuqXQJlxvT9z8vsbH6olclnTG2wg0Xg2tOJ+AjkJaeVHiYUDf1pNzc0Cf1oow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=D4YnXP4c;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CE5606A32D
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 21:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07CE5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=D4YnXP4c
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJU8sK2319987;
	Fri, 18 Dec 2026 21:32:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=oMPZKQr085NZuqmvb
	r6uf7yz9rfdvKeS8VfaPP+EJnk=; b=D4YnXP4cbgAPFp7qixTi54hpr8C4PVLld
	X+K7TX7EnNBGK6DI5E5IFPOH82T0rMxBX/VJUnzJb8Eims9SK+OQZnGPtkcu9Gmf
	sR+KkmWsOVl2iVOXncjwlUFuk8XprBHZTXyfIOFOUbLnLzutruFlsOuNXgrZDxNJ
	YLyVPMkE889Zt8DylQyZI6QW+W8PN8nbVVcjIxndBt306Wo4KZ3F2Yiq9cPr1i2D
	G399pH5dXkVA/MMQKqoDO0RFDmWvrD99x6CKOnqym8iAp6N964bzcUGmPPBNr31H
	UW9t0cm7FWRgzMpmw1x+p+1Cke9FL7yVz0ZcnPhLaljWVEfe+BWHg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jmy6ubesv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 21:32:07 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJYTCY459602;
	Fri, 18 Dec 2026 21:32:06 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jmbh0797r-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 21:32:06 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BILW6iJ8651718
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 21:32:06 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1338A5805A;
	Fri, 18 Dec 2026 21:32:06 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D0B0F58051;
	Fri, 18 Dec 2026 21:32:05 +0000 (GMT)
Received: from WIN-DU0DFC9G5VV.ibm.com (unknown [9.61.240.249])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 21:32:05 +0000 (GMT)
From: Konstantin Shkolnyy <kshk@linux.ibm.com>
To: bugs@stellman-greene.com
Cc: eperezma@redhat.com, jasowangio@gmail.com, kvm@vger.kernel.org,
        linux-kernel@vger.kernel.org, mst@redhat.com, netdev@vger.kernel.org,
        virtualization@lists.linux.dev,
        Konstantin Shkolnyy <kshk@linux.ibm.com>
Subject: Re: [PATCH] vhost: log all IOTLB segments of used-ring writes
Date: Fri, 18 Dec 2026 15:31:35 -0600
Message-Id: <20261218213135.67301-1-kshk@linux.ibm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211142519.94248-1-bugs@stellman-greene.com>
References: <20261211142519.94248-1-bugs@stellman-greene.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA4NSBTYWx0ZWRfX9O4dzmymgGWH
 Brd87IvX+DUaEB6IHqRxkivgWrfbsw6btyMcf1d1tjUGFFNRgaO5TiA09hXCfEy5nDDvM9mxRU8
 YohFPRDoDKtC9VyQPIpLN1BNQS87huqMpdqvKk/yffqREV8baNMoVHq3yPXW67Yu0Sz7E1Mw0fY
 MsTU/yMTzU8zUrtxQBrvEvBjozuzAeiRFWvJSI0VZEWfGZmjEBKjkS21Nv0VtL63ioeU/HAySwU
 FGjs4gTWuY55Cz3tdSENxl5cSkMbToxJ7BRAt/JnJrSWCxtk2+eofds+IyYiO8/tqESzNAUAlVM
 j1Hrq2PVZLC4fPHOQtpDdlU//ib4ESC3uM2ORzj1HDUwYJqX0XBiDXfi8hVZsMo9td63GDmVn48
 QDICGRegYenGC+dJh6UE9adRx2+QGaRsVZXtiRz+eKQmV7TF4+OpNIoeywPzr83UEDD68nQOOA5
 IjwL8AnP9ry0w7y3P0g==
X-Proofpoint-ORIG-GUID: Dyn82s84AWUVobMJihwrzc7vBlB1C0S2
X-Authority-Analysis: v=2.4 cv=WsG+otfv c=1 sm=1 tr=0 ts=6b25a658 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=_OV2BtxRv48CTC1h8C4A:9
X-Proofpoint-GUID: JVWuUNxl-28b1igKD-I0M7Fu-6u8HgHi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA4NSBTYWx0ZWRfX2JTytWwZe94W
 AA9QuVvLoweD1NYsxvHWHV7B8BBb1PEXNYSksCaL94gtRb1OMDCcfWtLilQXKZ8dW4gNBJ6UY6C
 fDHj5V36gJpuwkZ7+NnN8MFamzdTxH8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 spamscore=0 priorityscore=1501 suspectscore=0
 bulkscore=0 impostorscore=0 clxscore=1011 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180085

Reviewed-by: Konstantin Shkolnyy <kshk@linux.ibm.com>
