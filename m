Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064539;
	b=iLRcfaJr5ISzrV4r4h6sl4loksYYUxX4590HVueDYkrzIrhOtEk+/CqS3ay7z6IAyVbQ
	 Tsw4YX5mNkhgXbSA4/xRQTIlIHDQqQkdZy+ZZPuJ/FsLLaKTxKAhdYesLjiZR/ve8ULkK
	 IcWBFVwGiyY16CGPzNhs/3oNu5TCu96UlWJRO902TaFS+LWYLYK8MMyn2IczlaEUIjb7p
	 fQ1qBvdgyuJAY7eagkJ1Qm3K/YYIEqQ23n4t/idj90rQj8rgiz39nvAXgMaxGU4k7s93K
	 9Kh3+Qe8AIaKMSA9b5vdYlBqxKMmTq/Qu9UYptX1rxuIT6GPK1vsTeAjbo+/zUlHWpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064539;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=Q2jQzlNNzz30NJlS9hbkHYnPPhHZdlQHU0M0LgvyVcU=;
	b=SWwk2cIPDl2Opli1FWWgyxv935cy0DCrgdsVETAtXRQfwIiGLfgwyocLeXtJs+YJ1NBL
	 r4GHDZ4zP+mlIc1Az6Km+fGNYpg7fAvcjV72zBKabxS7UJi2mCt+tlw0KXoRhojJhMQrl
	 0+w+vlTukUEUvQHoXWns1C9rifhHv768kGz5yMs7EXbI/bGBJYOmJdc8WXAdxDe7yYU92
	 PHk3AWCaH8uYG+BYmTk6BJ60KTvVZJcd8MSdC8brh67v27TkqDB0mhg9YERFp8zJ8MohP
	 TPZavil7rKPWupxDe4zINWiLKIbHMWEFq2uwgAia6+3xbYbwFBlGEaWI6tsvv+3tmzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Qg3mcnJh;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DA1606A31A
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 22:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DA1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Qg3mcnJh
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJNM9G1752539;
	Wed, 23 Dec 2026 14:19:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=Q2jQzlNNzz3
	0NJlS9hbkHYnPPhHZdlQHU0M0LgvyVcU=; b=Qg3mcnJhXXUGzR4uZ7hu7gG1aHR
	B7dX8JoAbvzgD12wBz0FAklmGC1v3O9Ek/9/CPmDVclEFo62y5usoohxTYT7Aiyq
	TOQYXHF2xB5IJtZ9UHiQMUmO9aIrUnrGmUBEK+HBfTmlnD2JAgldelJ6wP5Bnqaf
	kUQczRMEkLfPnt8T5n/5FE5yvC7Ln7HjKg4kCggKr4ogxb5XJDzw3mgomukUsh8h
	EeOsxb7rLrK25JcelzUNEsndh6lpZSRmpoFk2QdIu4HRH2UW1ITT7F1UFAro6KSB
	gHAtWQf4XEbivzrS9Amd9edtmEbZk+YGwP4tN/DYGeMvn3I5To57gs3hZTg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jr0sh6f3y-4
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Wed, 23 Dec 2026 14:19:59 -0800 (PST)
Received: from localhost (2620:10d:c08b:7f::3696) by mail.thefacebook.com
 (2620:10d:c08b:78::c78f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Wed, 23 Dec
 2026 22:19:47 +0000
Date: Wed, 23 Dec 2026 14:19:46 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: Michal Luczaj <mhal@rbox.co>
CC: Stefano Garzarella <sgarzare@redhat.com>,
        "David S. Miller"
	<davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>,
        Simon Horman <horms@kernel.org>, Jonathan Corbet
	<corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Stefan Hajnoczi
	<stefanha@redhat.com>,
        "Michael S. Tsirkin" <mst@redhat.com>,
        Jason Wang
	<jasowangio@gmail.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Eugenio
 =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
        Shuah Khan
	<shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
        Donald Hunter
	<donald.hunter@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>,
        George Zhang
	<georgezhang@vmware.com>, Andy King <acking@vmware.com>,
        Dmitry Torokhov
	<dtor@vmware.com>,
        Willem de Bruijn <willemb@google.com>,
        <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
        <kvm@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
        <sargun@sargun.me>, <jlinbox@meta.com>
Subject: Re: [PATCH net-next v9 4/7] vsock: add a netlink command to assign
 the g2h device to a netns
Message-ID: <ayxJAmcVYg3itwEs@devvm29614.prn0.facebook.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
 <20261214-vsock-guest-ns-v9-4-6b4dce2b822a@meta.com>
 <829bfd20-df4b-408f-a3bb-24f9a04ebc64@rbox.co>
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
In-Reply-To: <829bfd20-df4b-408f-a3bb-24f9a04ebc64@rbox.co>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA4NiBTYWx0ZWRfX+IQ8+COvFRES
 tAVlvr0598cs9VG2mhLyg8tUZiuj6OaDcOYpgMbAQWOinKk2J0o9VTpg1hg6AHHyrGA/EQZ+Kyj
 TU3oG+rLl9rwjpC3lKYI4drAnaF2sC/eMqM+uv9WK99UkEHVtjV/iUeBum898Ys9fnV0yJpZbUs
 4+H0HE26HlZsGWtOt3iPHmoqTIcAn8jlP82fitLOT6WoH8nQ31oDcb/mLERTUfdtZr8tvBCMo7K
 02HOzzAtIrzo0Tcp7VGr0j1KU+n0DUNHK+9yz6qLP99KIHqsMdlTv3tOnYKSBmukik6TSGuRsIu
 zZ/0zJPqzw/14jXQOqtxLzNhfaCDiMwpqQwk8ej69idvhUVqVpmHcqcNR5D8DyjlGuijtNzDzpo
 ZM3r0p4xoVqNsA9INMAgV2WemEabbSOkNbgXUlaog+UQyzyFma6CidYkCL3HnaoZ197/NKx+rSN
 V6tJDQVkChis1i3LOFQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA4NiBTYWx0ZWRfXzsV90VR5Vs5x
 XQ2ADNckUCtFtu2HZfWPhvW6e9OxfHipb4JogADSj3In5nGIvwfBham2CJokFfB4wBPtHyJDrT8
 R80XRvoZcjj+sefnGB2l7ZsM8HXFYms=
X-Authority-Analysis: v=2.4 cv=fcI4WEQF c=1 sm=1 tr=0 ts=6b2c490f cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=JnKecZnUtZousrUlYMGU:22 a=Wf_MI_uXo9WJ8zO1AckA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: zEgzCzxGw14IOJ2yttuJLBbhgQhsL1BK
X-Proofpoint-GUID: zEgzCzxGw14IOJ2yttuJLBbhgQhsL1BK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01

On Mon, 21 Dec 2026 01:19:37 +0100, Michal Luczaj wrote:
> On 12/15/26 04:20, Bobby Eshleman wrote:
>
> > +static int vsock_g2h_net_assign(struct net *net, struct sk_buff *msg,
> > +				struct genl_info *info)
> > +{
> > ...
> > +	ret = -ENODEV;
> > +	if (!transport_g2h) {
> > +		NL_SET_ERR_MSG(extack, "no guest-to-host transport is loaded");
> > +		goto unlock;
> > +	}
> > +
> > +	ret = -EOPNOTSUPP;
> > +	if (!vsock_net_assignable(transport_g2h)) {
> > +		NL_SET_ERR_MSG(extack,
> > +			       "the loaded guest-to-host transport does not support namespace assignment");
> > +		goto unlock;
> > +	}
> > +
> > +	if (transport_h2g && !transport_h2g->has_remote_cid) {
> > +		NL_SET_ERR_MSG(extack,
> > +			       "the loaded host-to-guest transport cannot check the device's CID");
> > +		goto unlock;
> > +	}
> > +
> > +	ret = -EADDRINUSE;
> > +	if (transport_h2g &&
> > +	    transport_h2g->has_remote_cid(net,
> > +					  transport_g2h->get_local_cid())) {
> > +		NL_SET_ERR_MSG(extack,
> > +			       "a guest in the target namespace already uses the device's CID");
> > +		goto unlock;
> > +	}
>
> I know this is stylistic, but I have to ask: is it worth pre-assigning ret
> to -ERR before the actual check like that?

Nah thats a good point. Assigning within the block is definitely more
standard. I'll change this in the next rev.

Best,
Bobby
