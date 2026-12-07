Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671011;
	b=yUnwO1ZvRyboXFfxwGf7UYWVAzH0muJlOhBzU+/m4ngBA+JZLVy0Xhdd5CP4oci0WR0P
	 zlIPf3SmbSy0XA3ILnmdZRJ2l1dJjOSnW2Oj2JAF/5PHliSm9UYNhVXDaPtsXWxiIF1Ql
	 5ySSkojCioMuXsLq+z8LcjubaPBx7ce5q2LzLD6PltNDKhneYyynMzO4fFoj59xd/3qT7
	 weQO+rpZQY2z9MxhykMbeBIZNMDvX1qAAbSgBK43PBcAEuDWtZx5nUqGPrSqBu0R71/Ps
	 ZT9X41ClDRf7qirlKSjb29VrSzja7qygizPKIIdzXf3a1fXsxPQaNErG0rb+PP76FVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671011;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version;
	bh=GORp6FiGFtFyTaho4SmCNVR3qMSSVDprEYulKGb2a7I=;
	b=l71fCGA6bKuwl9V6eVnL3JrwZ6CIhQbMv/NVsnJYs+PfiM+RSvts51qvFcXSuniXoH34
	 7LU/o2QQ7PqglPn/5VtYUgnD/V2TioY+OcHCcMTUFEGvTKx0fkzPaRXZ+IgrYZtlcZTkV
	 QXYU9CvAfcc1R0VNGg0l81HuaZ9IXxJUsEvugxC9b6YW4VhmxeH9tvkd86vf8YW2S3HPe
	 BBmNjzLkUqQ9ByohwFbd1/jRSKlOUzbJ9gJXVWdyuZKAip01tY8GB/n7X+XL7d94J0wJ/
	 4zQZ0PyDEJiYAAg2ZNrzBFXjptcT+aLKZh/5xTGhob7BVj7pZSFWCxVFNfDgs5wSi7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=dIY+lP4U;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33CF5606A31D
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 19:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33CF5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=dIY+lP4U
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B7GTtBa1933700;
	Mon, 7 Dec 2026 11:16:08 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=GORp6FiGFtF
	yTaho4SmCNVR3qMSSVDprEYulKGb2a7I=; b=dIY+lP4UuuVVSthnLXAAF2hg514
	dJfF/2KH7uCHlPOb/lIGDiPw8hEQ7dXqa1VnLt1WT72BQcVV4PgZYn7zMtye8ZjQ
	StS4VhtQE8kYSWHuSAWqW6OtjHJdvF7w3diqiDDKxTlwGPLs3GjN1q568NhBPnUt
	vM2vs/11CxFKCTtriAvG/RO49FS3kRXHdkcCsLNMWWgTiPv9msIKnEVwfHk/fv/+
	ypUJHIMTY8D9YH+phh37tarBnD1yQbrXZcZg1Az5jZhmbf+fe/hU+LXn97vM6tKq
	fUoEWeFgedncbKXW0Upugiu8i0QLgud5ToLxClFZ48ESZQNWZwlcaWdJtmg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jcf5dbywk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 07 Dec 2026 11:16:07 -0800 (PST)
Received: from localhost (2620:10d:c0a8:1b::8e35) by mail.thefacebook.com
 (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Mon, 7 Dec
 2026 19:16:07 +0000
Date: Mon, 7 Dec 2026 11:16:06 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
CC: <netdev-bot+sinfo@kernel.org>, <sgarzare@redhat.com>,
        <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
        <pabeni@redhat.com>, <willemb@google.com>, <horms@kernel.org>,
        <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>,
        <arseny.krasnov@kaspersky.com>
Subject: Re: [PATCH net] vsock: avoid narrowing the receive queue length to
 int
Message-ID: <axcF9lQeP3CMkhe6@devvm29614.prn0.facebook.com>
References: <CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com>
 <179640224249.3305.2809250812772533091@kernel.org>
 <CAN2NGG5MQMDDwCmQRxLEwOCpjKHRPv6rhhnWFo+v0+4u9kJcjg@mail.gmail.com>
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
In-Reply-To: <CAN2NGG5MQMDDwCmQRxLEwOCpjKHRPv6rhhnWFo+v0+4u9kJcjg@mail.gmail.com>
X-Authority-Analysis: v=2.4 cv=RotQvymK c=1 sm=1 tr=0 ts=6b1705f8 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22 a=wotx2eH62JlsNQ5pKuYA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NiBTYWx0ZWRfX996x0s1S4z1d
 vAqUKjQ0iDAY4IKs7jba0qSLPTBcW7vj3i/MAhPh7ZVBaXUN52d2AVoDNph0pz+ERC7vGSAHfit
 CDNYBkG6h0DuKLXpsMtNHmmgyLBpomxZgH0mmK22A4B7gUvpY3EghZcp8ud8cvfaxvCoqX9N3zQ
 HiQ/1FRZkPAGbjJC3URZ4RvavGyEwrEcfOikCJhbOELFgg/6Qo4QooFtD9e257ouVP2xE0gEPEZ
 hElWl+Kf8ZydJQ0OUdsud+8+/HgwmO9evovTetsuopfAz+2MLDigWOfiCYC5KfbKABlaM/ERn+l
 hJgmmfFzSRGawPeXW4aVKoN0qfQeGxYXTLocwQ/xmFoIdp9ZAm6ejk4QuVCckUcbU4JU6SQ8SZj
 nmUic4B/SoTDNBIHUuY1MTp5CEWOBpHX3rHyvBEcLO32SB/7QXP2PaJFe7SpwMS0ebrwbEobkFC
 ZIpgarvU48qpAfeqydQ==
X-Proofpoint-ORIG-GUID: qwbS74ILdTZOlLFv6SMOqilD0nCL0JUB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NiBTYWx0ZWRfX/asAIfe4g9xi
 XXA1HE9UuGaOkcGxjnaX5+tKQTqZSHqI4GAb922Aja21p060Z5JoicG7EsTUaqjEApyIVTBIGf7
 XHaoOfLeQBkpHBv0auTSseMSaiPhNjo=
X-Proofpoint-GUID: qwbS74ILdTZOlLFv6SMOqilD0nCL0JUB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01

On Sat, Dec 05, 2026 at 01:39:16AM +0900, Ryosuke Iwahashi wrote:
> I found this during an LLM-assisted review of the VSOCK code for
> kernelCTF. With 2,147,549,184 bytes queued, a one-byte MSG_PEEK
> returned -2147418112 on the unpatched hardened-v1-7.2-rc5 build and 1
> with the patch applied.
> 

Would it be possible to add a test for this in vsock_test?
Possibly an SIOCINQ test too?

[...]

Best,
Bobby
