Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173821;
	b=RoqrRJCEtTczSe9AGt2984VFgmLFzNYm+QTHQpaSrtnjRuFOjUBpvt1nZQHVVMFY649+
	 lOpltvnjaulnKu4laOaNF174PiRbijhkLMTLZHQXXSJoSmokHuA6i/sWKCoqPbY0sSVdG
	 Jfgvj4fe86nu2GacY1NEkZt8P+klJCODBwn4ZRM1AOh0BXRAhMW+LAQ2AuOAzCXn6s/eE
	 3flrl91OCQtLhu+l8c4t1SnC2hBnitYZIEFw/KUVZib/DXsBX7zOQ6iEzZ6Sdy3vlTmTI
	 zRMT627Cz90MOi1jsSG0wTGEGT4fp0Yjhf0TdqHFGX7rviIRjJtcIS+Y2sZDb/JnBDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173821;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=mnxDRrPR2I+TfMWkenery5DpaEdce92S1f5ZNwpoMt0=;
	b=4m7ejDx2Z2bPZjROAQpKYPlxD5B7Um/aCeR4QT/1DTMkYR+Pml3+MAlrx34BNVPH2tZG
	 sLpXME30iWtsMO8/1X2o04F8QR7P63G5BpVGFubYUj2Kwf3/jCYbcCeLf4I9HYc2zX3aA
	 8jUXQEuUvg0UHPJX3rWPyEc5u1/Mnj6fkeQgEwuOCMcfAEAVzjxOzrsgYFAnTw9gn5zdv
	 Xs26FqFNxoT47cWYOATyRO0MkfaGpRaBztm742zngwgzyVvgqInxcLOemeQY9p0UNTvkW
	 WA94vuff1U4oIWEFQ/YujHPpfqJ+nVLp62y7T0wNb32ewChVEWzA4jWEdlG84MK3/GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=eGU5YI2A;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8563A606A31A
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 01:10:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8563A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=eGU5YI2A
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NUptG1212110;
	Tue, 1 Dec 2026 17:10:16 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=mnxDRrPR2I+
	TfMWkenery5DpaEdce92S1f5ZNwpoMt0=; b=eGU5YI2A7JC7ogsGk8SocFAelM+
	Q8Nx+z8JDXT0mwFUoMIUQVPhfPIIFQDJWOdJDhU6frzeXQ5pFdvd6bPqO48sintS
	irD1Pq2chjXYwZnZfHwonY64xs3/Z6rCimGR24b4byxugBksW1PfZQYfuJmUjgUB
	40i1wxUkD2aqc81rbQUkURHSSszRaCK6DNiL6Eey8J2hhgHDkHbEuLD6zA6Es4LA
	MnP1wXqvyd95nhAvutQVw5YjiQHEu8tIh1/PG71fDqXFPIlt2Wjpjlx1vA58U9TC
	bckWOiqDNVWE6fgVI0Qcl3E/L6OOM6FVctAMG5EOk66coxa0wRYCSX4Y0qg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja652196g-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Tue, 01 Dec 2026 17:10:16 -0800 (PST)
Received: from localhost (2620:10d:c0a8:1b::2d) by mail.thefacebook.com
 (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Wed, 2 Dec
 2026 01:10:14 +0000
Date: Tue, 1 Dec 2026 17:10:13 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: Stefano Garzarella <sgarzare@redhat.com>
CC: Stefan Hajnoczi <stefanha@redhat.com>,
        "Michael S. Tsirkin"
	<mst@redhat.com>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>,
        Eric Dumazet <edumazet@kernel.org>,
        "David S. Miller"
	<davem@davemloft.net>,
        Willem de Bruijn <willemb@google.com>,
        Simon Horman
	<horms@kernel.org>, <virtualization@lists.linux.dev>,
        <netdev@vger.kernel.org>, <kvm@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next] MAINTAINERS: add Bobby Eshleman as vsock
 co-maintainer
Message-ID: <aw9v9S44y1XYbZkn@devvm29614.prn0.facebook.com>
References: <20261130-maintainers-v1-1-5ad9e83d2d34@meta.com>
 <aw6C274rBngi0Xy_@sgarzare-redhat>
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
In-Reply-To: <aw6C274rBngi0Xy_@sgarzare-redhat>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAwNCBTYWx0ZWRfX3CI7BFNcA27V
 kCXc3NJwNfWVdAwwdN20hOZn943StGvMqQ+uMcTSg4otalInJaLjXnbV+Mv9q/7F3Ez91U7zeCE
 zr6PMA9QdZGPTZWeud+w1E/B6gLwQkp1zLx0fA3Dn78DXRxhFJEuTjbEsM8YHdHZy/w6y0pPqPP
 a0BsYENIZeXuVQCznyEIu2DiITR8ybf4sDW0oZvurUIblMsJtNqqPdaCHvOkT5e4/PKpEqOgFBo
 D5pwA4aSFw0nKTzvcZEw0Pv25ivLM1tModTrPDzXan9SnoetZfVz3V+XRImyUUa+E7mfSgIf3za
 TpM/7l4LnQOX4SFV22w8ZI+/+i6zmAgtUvnsgy15mtCure69sZKcuixhFIqslwk2YFBgGfEG/R2
 9vDqU6HlA7h8HcaJ7CquKjDbPImYsHDkfdIMlFI2hz99B3lJK1tdweGYwwgiF/W8U7sVyfp5OfQ
 S+U6BoboqjaVWeqTtiA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAwNCBTYWx0ZWRfX7iPPykFtvm1h
 +RBuGWcxmZZn306/lOcYN9NY5lhbOsKmaP2KuukRCWlkYhTEiutT1pcA0gy02praMyUdRJutN1n
 l8jd/T2Go7bPih1gVHeIvXrGeLj7IQo=
X-Proofpoint-GUID: Glzui9EsoyZGvTkAwcGyVCPv-FYKwMLH
X-Proofpoint-ORIG-GUID: Glzui9EsoyZGvTkAwcGyVCPv-FYKwMLH
X-Authority-Analysis: v=2.4 cv=AbMkjHXG c=1 sm=1 tr=0 ts=6b0f6ff8 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=4h92JMTCafKA-fb_NiOh:22 a=20KFwNOVAAAA:8
 a=CyjLwVhlp2sC09ldzysA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01

On Tue, Dec 01, 2026 at 09:19:25AM +0100, Stefano Garzarella wrote:
> On Mon, Nov 30, 2026 at 05:22:30PM -0800, Bobby Eshleman wrote:
> > Add myself as a co-maintainer of VM SOCKETS (AF_VSOCK) and VIRTIO AND
> > VHOST VSOCK DRIVER to further help with patch review and ongoing
> > maintenance.
> > 
> > For context, discussed offlist with Stefano and Stefan beforehand.
> 
> Yeah. I'm happy I convinced you, I'm sure we'll do great :-)
> 
> Thanks!
> 
> Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

Hey I was just honored by even the suggestion. Anyway, I'm looking
forward to working together more!

Best,
Bobby
