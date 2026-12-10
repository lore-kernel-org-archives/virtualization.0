Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927679;
	b=tHV2hBDYWmSwzusdeOu8EC7l4JYnWEkhwLKZX2Q0n12npLHPkXkaemB7Ln+Mf0fHtQKK
	 KcB/LERpwtygXbhMjiCAPzjuA6N7ilSFFmM8GZP5lJD5IXTekYxL5c6NQVlU0HyETKw+T
	 4C58a51XexGuN0LThoeFK6zD1UjD2RtqIdW//6Jg6+sNpGwbPasqcMmQL2p2tyMPEYRBS
	 f3HfU3LU6RREQ3HULaNDKgVFNyoluBAujHywS+/J8PRwes77O1ZcR8HHKBlG9bE2Lpsrh
	 JyZcFWXHhdpxpShMxZOX7dhH3PaCYFs5h7VZy9CnTuxg4rwLfawQQ9qNp5xuFcIR7bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927679;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=s1HnVeUrJsw2CQRDu83OQe2ixzPhytk+XhDeo/YPb5o=;
	b=gRFWWg5IT7MFw7PFkJ0fxMOUX/OzAojMl3venNk7pAr+cZcznc+XpL6TW62Ho6OZ3YAZ
	 J9LUfr/nByL3dvV8MeUKuX5WtHEfkUAXJ2LrBB3kl0VBvi1GKQILr1H45AEextjk47n1f
	 s1mn/rB6dRIXu/lD7WwMlHhixDQQfzU9cL9Yz+TdVupF+ef9CL04C3qRc+BADsIReLB0C
	 4VSsN7FoIFd4b+lqYuTXvBPZuBX8RywvwmPNodauHAXY36dfl4PRwUQZY0spsJ6qHGE8D
	 ztnCSOEi5FfyADUYc2/larB8AwajGFU8fK1LJ4PvhIprZf/0bVZrSyiRQDofrVbb8hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=kTDHMZd2;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E94606A31A
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 18:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60E94606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=kTDHMZd2
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAHo6O3312041;
	Thu, 10 Dec 2026 10:34:24 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=s1HnVeUrJsw
	2CQRDu83OQe2ixzPhytk+XhDeo/YPb5o=; b=kTDHMZd2BBcp8BdSaVpUT7MVK1b
	+mQkupu27Ez3IPmYhLKx1qYvvEDViSu/mp2RY0cZJXKLUwzYrUz48mA2wEpwmeKb
	vgdYKPi9/9WB/rEjx56QE87O6aPBOhqvq9mwArI/wshHWs6JR1s4eQIv8kLilSYv
	KbSqdn2/+/HNfMU9Zd0mq7RGuCM5FCNtmhArD1SWcCoXzJm2AUvNAYTs1tLgjX/R
	HR4BkdYcxGKekNOQGqj7Ba+Aue1HaRwBIjs6Ln862LExcW9bOYhde6AAliEFxN5Y
	OgKZvI/CizvBTOB2kP9P/Mq7yGKDJXgVn12HCduBW5Gnn5zK2TWNDbpoErw==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfsq53dmy-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Thu, 10 Dec 2026 10:34:24 -0800 (PST)
Received: from localhost (2620:10d:c085:108::4) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Thu, 10 Dec
 2026 18:34:23 +0000
Date: Thu, 10 Dec 2026 10:34:17 -0800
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
Subject: Re: [PATCH net-next v8 5/7] vsock/virtio: support guest device
 network namespace
Message-ID: <axrwqczsNnEiEUuK@devvm29614.prn0.facebook.com>
References: <20261130-vsock-guest-ns-v8-0-5fff852d325b@meta.com>
 <20261130-vsock-guest-ns-v8-5-5fff852d325b@meta.com>
 <170b397a-0ccb-43d0-9405-a496f873309d@rbox.co>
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
In-Reply-To: <170b397a-0ccb-43d0-9405-a496f873309d@rbox.co>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MyBTYWx0ZWRfX4/8qOO1iqZGX
 SK89SWBaNFXv4aJ0JQ7h4KnAyNxZTaZQw1CasHS1GjaWJNQyFYmdKzcZ8XiDVgodI0XNZqPwLhm
 wdAUpUplbdZkJ0EfYyW5Sl72vinYxMY=
X-Proofpoint-GUID: KpdvhlVFzDkHsI9th0afYGZLbZlSCXaO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MyBTYWx0ZWRfXw0PWwHPYgfnt
 3o+c7OI07RwGSI3sbgdNDX58Ip0uyxG9Y9VHlTrtFcC03mZPooJHdQhwC1ZaW1pNcNYYtNDBC53
 2aNK5UjVjykKhFqTQVvyqdaG6FbyVFl24/bLEeBSKxXG8CnBF3KfyVszcuwB78JP5R5RqXpexEF
 JnjR30EycN1Fl2hwT33Fo5gP1fmZRU52bKrq2bSVjmpgynY6gI0C+xcaaQLYAbGTOdQfG5hH2Ea
 ar0bfTquZwFUazob4om5k2bBEBuz2hQ0qxDHVZi2QWLYD+seo3CO+fuQApWJxsc/Pb7Z7PcVnkv
 tS6eMc11Qq3kbBwP5rT/hs+uNBbxfyhYGIkeltNiXM4eblzxeo5ZJ/lbcfy5qfM9/VUGv72tuzh
 Wlial7FRvQuO3kJwP8/atb7dfx+oV7wwHd44gSudF9Hi/ICdG2u2ylOBc+lMGZICWGt72iWtpRl
 y4/myMpZsb6B3VChnLA==
X-Authority-Analysis: v=2.4 cv=SZdi5fRu c=1 sm=1 tr=0 ts=6b1af0b0 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=kkcUborcUVj0H7zxAXTl:22 a=uzMnLfzFRQa8NtwA5-oA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: KpdvhlVFzDkHsI9th0afYGZLbZlSCXaO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

On Fri, Dec 04, 2026 at 08:06:36PM +0100, Michal Luczaj wrote:
> On 12/1/26 02:06, Bobby Eshleman wrote:
> 
> >  bool virtio_transport_stream_allow(struct vsock_sock *vsk, u32 cid, u32 port)
> >  {
> > -	return vsock_net_mode_global(vsk);
> > +	return vsock_g2h_net_reachable(sock_net(sk_vsock(vsk)));
> >  }
> 
> > @@ -616,7 +619,7 @@ virtio_transport_seqpacket_allow(struct vsock_sock *vsk, u32 remote_cid)
> >  	struct virtio_vsock *vsock;
> >  	bool seqpacket_allow;
> >  
> > -	if (!vsock_net_mode_global(vsk))
> > +	if (!vsock_g2h_net_reachable(sock_net(sk_vsock(vsk))))
> >  		return false;
> 
> I was comparing this with other transports and noticed
> 
> static bool vsock_loopback_stream_allow(struct vsock_sock *vsk, u32 cid,
> 					u32 port)
> {
> 	return true;
> }
> 
> static bool
> vsock_loopback_seqpacket_allow(struct vsock_sock *vsk, u32 remote_cid)
> {
> 	return vsock_net_mode_global(vsk);
> }
> 
> If I'm not mistaken, local-mode same-ns loopback stream is allowed, but
> seqpacket is not. Just checking, was this the intention?
> 
> thanks,
> Michal

Hey Michal,

Totally thought I responded here but appears I did not, sorry for the
delay.

Yes this is not right... both should return true. This should be a fix
for the original host/loopback ns series... would you like to submit it
or would you prefer that I do?

Best,
Bobby
