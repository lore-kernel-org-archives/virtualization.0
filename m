Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681221;
	b=OqmAA77iqVAlcbjZNO8q0NavgyglfQBYr9j+TQk1+NcPfcxgMIBvJBIhbOvx9FOBK9uc
	 NgeRy0xN+N9N6DnKhrsxDIwCMRCCDcAttHGBMQztf37wudpJe3HoeDvpC9Q0uVwoz7C0U
	 zZO4DJh3PEE7aiNAi/uRL15jrH/FcmjQQG0szk6DVVqnzXmgnEfy42Ay8Ar1AVrlBr+dD
	 K497qimhwoz6HnUfHqNQ3A9QTWyjKLgxN0fNZFv4Gwexlc2EX6JxOeUmCvBqUX9U2O9qf
	 xx46J8+Lprk6bemDBrUJjxp/GbE5GBsdgNq+urSPz+ZgnKuy9GYJJ/4X7gtv4z9ymiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681221;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=XTALrX+buruvoUwyClHNwnO4IRkbppIDmOPsbh+kn2g=;
	b=Nu4UWcMXjO4NDmQqrM/cwpBXJdBgIQXqydgnvmjoz2dTCW4eJD8583JQpVI7FUwXOXLP
	 spygYYi7KE4SRiH3OTq15PAkqYYA/G+++9mWGKXupbU+Gl6vRrtiXihFVif0UVqsIvDWR
	 0uUUOe3RhWiJWSAFUW6mbYS2NDw1rzpQ/K3eCF71LQY4XXXyMWGaDE2JpI7KRRL/6F+0l
	 MaeBPOOvg6iz5BhqlpPUJNDBfmDZkrZ83SmVwXel0IdAwrPJfRQO1kD53KycNNbXprJtQ
	 8lYCAX6BByBD7p3WG+hkZQqEMbxJ02A6PA+P0Oqb8WjGRZspUfaAheBdkauo0T+cTYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ANfW0e1W;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB126606A31D
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 22:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB126606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ANfW0e1W
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVrcN2971633;
	Mon, 7 Dec 2026 14:06:49 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=XTALrX+buru
	voUwyClHNwnO4IRkbppIDmOPsbh+kn2g=; b=ANfW0e1WZ4xx/+zvULxTrUDg5+e
	lAjGrMGJhrSohbgckWT8p5dXNRZOqY+EAyJ7aqLLDVBrJNMhc1u4vb3HhSq+S3GP
	LDNep23kBMdpwL4sKDvYiFdPP3WKe1d7uOhzTvjXWO2gTlI93G1LNhNyqXVN2n8b
	6Y64/YuFYMSy0C3dj8O3h+l0BdEp0EeJad862NSdJ0jvPmptUx9jl1ZjCe1twICD
	ca69hmZkHJxpyyJP1cK7jo5egLQFGt0fPIcrfan3okMnKiwMJPSLgq4qkg0JfY8Z
	xCdSSrgoBPBDWXAm9lA33emXoq8DcSraadxqVRpdX347QUbr5NjL8uwms8A==
Received: from mail.thefacebook.com ([163.114.134.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jceysnf3d-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 07 Dec 2026 14:06:49 -0800 (PST)
Received: from localhost (2620:10d:c085:208::7cb7) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Mon, 7 Dec
 2026 22:06:47 +0000
Date: Mon, 7 Dec 2026 14:06:45 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
CC: <netdev-bot+sinfo@kernel.org>, <sgarzare@redhat.com>,
        <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
        <pabeni@redhat.com>, <willemb@google.com>, <horms@kernel.org>,
        <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>,
        <arseny.krasnov@kaspersky.com>, <yudai@ikotaslabs.com>,
        <satoki@ikotaslabs.com>
Subject: Re: [PATCH net] vsock: avoid narrowing the receive queue length to
 int
Message-ID: <axct9QPCql78ef5C@devvm29614.prn0.facebook.com>
References: <CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com>
 <179640224249.3305.2809250812772533091@kernel.org>
 <CAN2NGG5MQMDDwCmQRxLEwOCpjKHRPv6rhhnWFo+v0+4u9kJcjg@mail.gmail.com>
 <axcF9lQeP3CMkhe6@devvm29614.prn0.facebook.com>
 <CAN2NGG5VFcWfZ784KkdH8RRmzumwBVLWxs1by_Hs2FUEwUPbew@mail.gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <CAN2NGG5VFcWfZ784KkdH8RRmzumwBVLWxs1by_Hs2FUEwUPbew@mail.gmail.com>
X-Authority-Analysis: v=2.4 cv=CM2/zhrD c=1 sm=1 tr=0 ts=6b172df9 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22 a=efjCnv-hS_VpRUND10MA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX0Pg9bkPYrBC2
 lCtE7OLtylQkX2V2F3LEn6YNZ8LV7XNmyFF7UcjZLLDyfBHw24oJfkT0EfsIL+Grz/xoJabfHk/
 Pw1N66SOkYoNOSuDpzIdGvhMsJBEjok=
X-Proofpoint-GUID: 5f8NbdEyTEfN42AWZOzAU_I6ZKXK1ZrH
X-Proofpoint-ORIG-GUID: 5f8NbdEyTEfN42AWZOzAU_I6ZKXK1ZrH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX8wBD0DV1Swpb
 r8r+kT8bAakzzNP7ipgYHqV8JlNr0DdR8fls+jvpU8wX80ZowolqK2p1JYHEUnTOKj+IJ8HcaB0
 0j81OwP3Ql0tlf1H9EyhPAocrIV4Q881MPsYGMTxUy12SL4qCDxpzGy7GWvncU+jTe4IkOawTQg
 gAJlVXr/XGfuGIrrXvsKZ0+SIkmI2pgi5rhgAQW0AJY4u/RXUDhlNxavB/47SwpEl8wazw2eT1t
 eVYCBN+9sw8WXXSF8nEmAC3mrIWPHYOOudVv6zjehF0SIybW2+cWn0ufn09bBiIzZJJoI5EAVRd
 oFX42g90vHVJvwjw34dzybpKwh366KcG8MGnRmuIYDG4Q1e7MOMw25F1TmHuhtGS/z+bOGsiKLy
 oZyQOAO1Ti3di20/qBUUEE4wAItKuV6mK28GsCMWGVB9960oYgTAOhABtMKjPZpAvAfN56PERTD
 eWAT2H0smaewTxRoAiw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

On Mon, Dec 07, 2026 at 02:14:08PM -0600, Ryosuke Iwahashi wrote:
> Hi Bobby,
> 
> > Would it be possible to add a test for this in vsock_test?
> 
> Yes. Since it needs ~2 GiB of memory, how about making it opt-in?
> If that sounds good, I'll add it.
> 
> > Possibly an SIOCINQ test too?
> 
> Yes. I can add that too using the same setup to check that SIOCINQ
> reports INT_MAX with the separate fix.
> 
> Thanks,
> Ryosuke

Maybe if the test can check that there is sufficient memory and skip if
not?

I'm afraid with opt-in, it won't ever get ran.

WDYT?

Best,
Bobby
