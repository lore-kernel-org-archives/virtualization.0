Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173611;
	b=N5hxsAlbTPPKvZBWQ+641YAZNIFakagTBve/KM2I67LJ6LBx4hSXAM+ixiMzyc9tnOpa
	 GKjh86fPhNgw6LZsBjiP+/SF6g/6+utxkOciq9BAkhj85zlnXQEWAO7h1PxuMsAt81p3Y
	 FzNnQP4B4KE2CzimvJswnN8E4nAMSVQnMn7UjFYLPBIGyt8GUWNVfPizXZ8sfmZVT51wV
	 eZTe3XuoVBBlWKx8lV4X2CPP7aqEN1JBsqGfN1v1jrqzVlwvfOv2BVerdkyr/nS1QpDGi
	 KxhH+x5sHvmRXPh1Po7vcLCTlL+SvNRIfwx4KmN3IxsVuHrgruE/xngH8mfXeOu7f9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173611;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=WZfXv2irzq9+Mq5HOaW1rT4ngutdsbt1kVBf23IoC7M=;
	b=kuQu8ugYIta4tuEZq0ObhNSmlUKwzhVO6qWsR4deMNb76gH0H1++9ZPeTN+zbX8BTUXl
	 UO0HhVfAnYTlu/6VH5eWnQb1tChVTk1hOxhmn/Kwujs78nPt/xc8pyfWFxkM8CEK2CPGo
	 Bh8eZtR020F2MOYWnouNNNNtab/N+lZk5dA3U9jqtFkOMdrL6SUGCCUrwNxVLv2gT57SQ
	 O4H9PLJZTAdgwCcsmDqNYCrhQ+1Fgyf/uaDx3f04bqibhpz/aKUnSEHLG0J/DTT/DIRIL
	 LkvDobZn6OQA2mljBqpizVQ/cxHL6jx3yVgheA82bs2DOe5W+up48sswGlKLNZmQdaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ST2bT7vT;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29527606A31A
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 01:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29527606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ST2bT7vT
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NUohf1212071;
	Tue, 1 Dec 2026 17:06:45 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=WZfXv2irzq9
	+Mq5HOaW1rT4ngutdsbt1kVBf23IoC7M=; b=ST2bT7vTi8HPo2NldFeNOnXVJeT
	i4WGylPQpARVIbVaKFV/zuKRgF/EfkXbWBtXZ6Iaw6KJ7U3xV0ICwm5A5lbAcfKe
	PXMPuiurS7gNlayrhSmlD+gd90qhmjTkKzC7ZW0SeNj5WBgC3m2pEnoykJVxye8e
	7Qsz7PISw7fVrw2B+2HtpcRQaLFAiKG/c7A4dtXwD+oy+Wp/ex3zdhQZ+iKXNBFA
	vihVPI5ac+LYJpBaG76UkxGBVx1MN1HFVc5Q/XmW55tUDAftjoiQRaJNpU/7Bniu
	IqjeBZfKpio6AtqIa/p6csQc5k3ID5V7GoSGGrpRBRiVYjkbVvyGqx2iUvw==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja65218g0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Tue, 01 Dec 2026 17:06:45 -0800 (PST)
Received: from localhost (2620:10d:c085:108::4) by mail.thefacebook.com
 (2620:10d:c08b:78::c78f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Wed, 2 Dec
 2026 01:06:45 +0000
Date: Tue, 1 Dec 2026 17:06:44 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: Stefan Hajnoczi <stefanha@redhat.com>
CC: Stefano Garzarella <sgarzare@redhat.com>,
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
Message-ID: <aw9vJDyn3DMSgxsI@devvm29614.prn0.facebook.com>
References: <20261130-maintainers-v1-1-5ad9e83d2d34@meta.com>
 <20261201125152.GA1044438@shajnocz.csb>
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
In-Reply-To: <20261201125152.GA1044438@shajnocz.csb>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAwNCBTYWx0ZWRfX9XQhTToyMUPO
 7mFVBKXXQjatL74SFBrtsgQ2hfcv4sJJ2h9yy6FXCtbizG7fsF0kMyPrKNmfwfOd03ckFDJkP6/
 CXTtdjk0ipsXHkBFgAaJbvMTxlbN7Hv4J07OBm5OywBU3/YXqnRrzJuTuFnzIE65i4ThjygX1bg
 7mqAHLe1he1graMg5Rfhdj79R8F3ODioCmRaXUNkkgaQ/OgX/A8x/id/lEPPdV6lSN5RV3J0JKd
 ky0dPzFPBEToofja2a+VOxWFP6nzThz9Y8uZ4BAzV9lJ28yyT72WVzXGKb9SdpfCl/KZyTB5hg3
 dKrfbP9Slo/HlXmBv4fNCkfM60wwwcDzKorDGUwU4LLmeEJUqI0uG9ZqDqbiktMOvp/g2/ELE3X
 2l3VChBGgww2oJZZjrtza2PP/q1g/Ig/AhwKph9I9V1FEs112eEL6p4qmsooTw2wlPYUTlWXqad
 CkMpnNSnyP7YY2fJZkw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAwNCBTYWx0ZWRfXx3hMJosUNBhd
 MR7gphA3ohCH1E26uhnDQnh3atNOarJ0Chq/w0P92Lwt0SVF8uY48ZBNiW8goLrdslLOebCfIiF
 /W6SI5eLfZi6tyVROVTxUfnfAklp/us=
X-Proofpoint-GUID: Ktj4chw_ICUDwyuvG9b2Eer5RInqksaa
X-Proofpoint-ORIG-GUID: Ktj4chw_ICUDwyuvG9b2Eer5RInqksaa
X-Authority-Analysis: v=2.4 cv=AbMkjHXG c=1 sm=1 tr=0 ts=6b0f6f25 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=4h92JMTCafKA-fb_NiOh:22 a=VabnemYjAAAA:8
 a=20KFwNOVAAAA:8 a=5Ndp_Ln2KL7q-Srd6ZgA:9 a=CjuIK1q_8ugA:10
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01

On Tue, Dec 01, 2026 at 07:51:52AM -0500, Stefan Hajnoczi wrote:
> On Mon, Nov 30, 2026 at 05:22:30PM -0800, Bobby Eshleman wrote:
> > Add myself as a co-maintainer of VM SOCKETS (AF_VSOCK) and VIRTIO AND
> > VHOST VSOCK DRIVER to further help with patch review and ongoing
> > maintenance.
> > 
> > For context, discussed offlist with Stefano and Stefan beforehand.
> > 
> > Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
> > ---
> >  MAINTAINERS | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> Thanks for stepping up!
> 
> Reviewed-by: Stefan Hajnoczi <stefanha@redhat.com>
> 

Thanks, happy to help!

-Bobby
