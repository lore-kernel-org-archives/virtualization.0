Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034670;
	b=lflad3FSOH0xyT9iIucq0fe9XvxKfK1sKpXuSW0xFUBMyIoNocniziu0fXxDNN1WYdZy
	 feLnbDkk9CWkBZVlLFkdn0rAGBavpbgXOLEkcriZ8/1YYQJ9LHsEbcAKpxvSZYEZVRpqx
	 3ImGuuQk8kMhdeyyqAeDGzeBFe5bD1/9mTf8l5sCNArIFuCT74HzpEv51EQ5zBV1PEUV3
	 JnZQlKAO+0FWXjHSFNXRfbVb5J7YUgD8fqZDMTigTXWusSuZSa3kiZ9EACa3APpaDGdaK
	 En6M01wGz91dbhIScgVZ4Ppux837P4e2SyzymjTwYSHvAt9aZjR1R64m4Pa2k/O7BTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034670;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=xAKNFSq+wBGJ4oDKsfHk5xEeUN2iJWF5I579q4dCYEw=;
	b=1UiyaiWF67tJpPtQXO2gSFAMAdeccTlShyYZjU9+2PxFHA7gjILeGAM2QgnkFCSl0q/k
	 kMcCkbNoC01/Qxjkty033n/WMZyGf6+oWKxyXDO+C2ly/l6Q32V3eeZLjXlZDYwLBxVrU
	 1Fk465BnFd69B9XGwV/wOrk+aWFfM3D9iPD7TVjIz+++W6NArVgx5KjmabGyvMzhRDVhF
	 sDDF+4oBGsHpTJokMRRy8kpQ2gfwW4JUefe24SenQSn9j+XKkogXqRlO9JlmTKwu1j4VZ
	 Zr8c63WBoHtrcvoxbnVvQxAv/xReiIpVuRmuJ3HUrxqP6GHEnvQiRjnRe27eObOlUfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=BhbE1c26;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74722606A31A
	for <virtualization@lists.linux.dev>; Sat, 12 Dec 2026 00:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74722606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=BhbE1c26
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC03slM004590;
	Fri, 11 Dec 2026 16:17:31 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=xAKNFSq+wBG
	J4oDKsfHk5xEeUN2iJWF5I579q4dCYEw=; b=BhbE1c26Up32Ox5fyPP4PrZMcMr
	1UloH+MP849JQTnb7uHSOV9E/O0Rj+12zMcgq62Xp/b8Nq6YxoE8t/CP2ij5uuM+
	5RLu7chIUkeeGlrPPnRBCEIZc+QG40XcVVJanQgei0bFyOkFRGxBMk+URSQ4JPrN
	edUYxFMtzYeRy4XWoDw5OY/V9Ow+eGAxOyZlG2Hor9ulg7j+tuUS7ZbseCIGvI12
	v8M3fTVyuC5ZtMpezcjHUqCdyekjZUGx5yu23F0IcKRB3GJiLSv69e3v7t0n44KF
	5ur4cBea5r1ML0CZBhd1n6ZVIPLrzzWoY4T1B+gkKgDVwJ75T3GlN09OlyQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfytbjmv9-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Fri, 11 Dec 2026 16:17:30 -0800 (PST)
Received: from localhost (2620:10d:c0a8:1b::2d) by mail.thefacebook.com
 (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Sat, 12 Dec
 2026 00:17:30 +0000
Date: Fri, 11 Dec 2026 16:17:28 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <sgarzare@redhat.com>, <davem@davemloft.net>, <kuba@kernel.org>,
        <pabeni@redhat.com>, <horms@kernel.org>, <corbet@lwn.net>,
        <skhan@linuxfoundation.org>, <stefanha@redhat.com>, <mst@redhat.com>,
        <jasowangio@gmail.com>, <xuanzhuo@linux.alibaba.com>,
        <eperezma@redhat.com>, <shuah@kernel.org>, <rdunlap@infradead.org>,
        <donald.hunter@gmail.com>, <edumazet@kernel.org>,
        <georgezhang@vmware.com>, <acking@vmware.com>, <dtor@vmware.com>,
        <willemb@google.com>, <virtualization@lists.linux.dev>,
        <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <linux-doc@vger.kernel.org>, <kvm@vger.kernel.org>,
        <linux-kselftest@vger.kernel.org>, <sargun@sargun.me>,
        <jlinbox@meta.com>
Subject: Re: [PATCH net-next v8 5/7] vsock/virtio: support guest device
 network namespace
Message-ID: <axySmOKxNlcgpXeD@devvm29614.prn0.facebook.com>
References: <20261130-vsock-guest-ns-v8-5-5fff852d325b@meta.com>
 <179623843543.3146.15809986398511576502@kernel.org>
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
In-Reply-To: <179623843543.3146.15809986398511576502@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA5NSBTYWx0ZWRfX3WqjStOrdNAM
 Rr82jJMiPn9mbPs3yYfbvGGl3SuoJ4z6dI1XfC61itgeR/Q8Th2YcRUCT7tZpTs27vutIN5dYb6
 kaaN77kB/mAsOKODuuIkmO5Yre/ezyYo3FE64wm0XRIPvjCmcx5TpPKdkMGWZr3l238s6l3A/Ji
 fRtc7kp78rmH7t49Q2PxHASATuoghkEJOHGWvk2IvgHiI9ggnYspfqjFJ0ssvLvXcUowFUFVJnn
 f8gBOU3gio4rHP9MZJseWBZn9I//eMQM+4J59QPylDm7xVL711xtDfd5jeCUWtoRrdH0wH1W3yQ
 T+vuZC3Jo7nnvEqjRZMcV7MwydvY3P9eCOAMVEjxsJfmZDdY+2S6LuKvvfCdIYKB9nC1ud2Bab7
 PVIPRRMSrbX/m1mcGygQxsqJsiVXQ3n5TV2Uox3phdwrIgnRRg82OZNH6Q0xzMYZeJfvEeQl/5b
 7jKI7V9N+CYi7HSjlEg==
X-Proofpoint-GUID: waPygWcLnodsPAT2ZRjRKmh3kHDjeK_3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA5NSBTYWx0ZWRfX5SINTlpjEPCC
 mkygYyZIgSGRbHzdY28nsHyuJS7jwP0WxbYCdF1EyBofWRXyUGW+5U0Ei/BM5H/j/8AFG13ZeZf
 WHqTleisJwR4p+dWaC2bgQKCPJHlf/A=
X-Proofpoint-ORIG-GUID: waPygWcLnodsPAT2ZRjRKmh3kHDjeK_3
X-Authority-Analysis: v=2.4 cv=O4esLx9W c=1 sm=1 tr=0 ts=6b1c929a cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=jCddH8ec0KUNCymVuxII:22 a=VwQbUJbxAAAA:8
 a=SENv1gbSpHLHGuO4b7cA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-11_01,2025-10-01_01

On Wed, Dec 02, 2026 at 07:07:15PM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> Can the assign sweep land after this insert but before the thread in
> vsock_connect() wakes up?
> [ ... ]
> virtio_vsock_reset_sock() already writes TCP_CLOSE the same way, but
> only when the device itself resets. Here a netlink command on a live
> device can hit exactly the handshake window that
> vsock_maybe_set_connected() was added to close.

This window isn't new. virtio_vsock_reset_sock() does the same on device
removal and transport reset (TCP_CLOSE and ECONNRESET without lock_sock(),
vsk left in the connected table), so a connect() woken after it ends up in
the same state today. The bug is in how those reset paths interact with
connect(), not in the assign, so I'd rather fix them together in their own
patch.

> [Severity: Medium]
> Can this tap packets into a namespace other than the one whose socket
> produced them?
> [ ... ]

The tap sticks with the device, so if already queued pkts land on the
device after it moves into another namespace, I think that is a
tolerable delay in enforcing the new namespace boundary.

> [Severity: Medium]
> With this set, VSOCK_CMD_DEV_NETNS_SET can move a live device.
> vsock_g2h_reset_unreachable_sk() then marks connected guest sockets
> TCP_CLOSE with ECONNRESET. Is the host ever told that those connections
> are gone?
> [ ... ]
> Should the sweep send an OP_RST to the device for each socket it resets?

No. The peer will find out on its next send, just like in the case of
device or transport removal.

> [Severity: Medium]
> Documentation/admin-guide/sysctl/net.rst says:
>
>   "A connection still being set up when the device moves is refused with
>   a reset once the peer answers it."
>
> Does that hold in the common case?
> [ ... ]
> Should the sweep also reset SYN_SENT sockets in unreachable namespaces?
> Otherwise, should the documentation describe the timeout behaviour?

Yeah the doc is wrong here. I'll change it to say connect() fails with
ETIMEDOUT.

In case I forgot in the other thread...

pw-bot: cr

Best,
Bobby
