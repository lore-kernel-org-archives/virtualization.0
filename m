Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926811;
	b=dpVzKZppTNyr1X0301GPO+OpN7g70RpZeEXZkarUbvE4o2Usr3Dp8f5NQZzXl8u7iZdd
	 QWf201cC38sI3/WF75gxlv7NsEANepUOHve90mabQ4Hf53B2hIPbBiR430AayaFVSZ39d
	 9NOOLlGULMBuklpexyHc4uoPLos2CfDU8fGhdrFoalPIn8AL/baukP24I+0eK3MYai98U
	 GzaEyVe/E5ruH1lzo0lWV/QXkoZ1VP874P1XdjF6YFlnPsHLwghn5MEyrUK9ib5T1WicV
	 Mf/Ti3S5jpSNJD56uzFwbgnYxtaDwRTR+sJiCiz9w2LmS1IvTa/YJf/5DYKzK5QWoLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926811;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=OMO5XHPe5HfDnWCJqf0hq+jSQvEWrF+5tFkV6h8629g=;
	b=wBrkVTELK8CmpdH8tXKA7LAMmgelM2zbklLtTp7EBCqOvTTE22RZA0BmhG/IENifBkyd
	 G7RK8LIIKp1ZOEsivBgT4f2eQ9TawnSHMcGSeDtXwdkDc60DlsU+GxQSE0is893SHKiUK
	 B1q8YHZyO6kcwmTOOqO5mjbS/P7tTCW/cx+f9uZtL3TOGhwKs9e56mQBhE7LewWnj5GA2
	 i1tVhjd8Lk+/nRLsjcF7ALB862A68GJaiL2KJ2+K2w6ol/2zbGmdsQnoYuPZt9yWdBgsd
	 ld1cDonTQaGN5XXm2oCq0Zo3HL0hFupwm71tBcgMnDagiySjyOjMkkcn0ZHFERJiEeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=job04Zea;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 023F6606A331
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 18:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 023F6606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=job04Zea
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAHnnJn1639333;
	Thu, 10 Dec 2026 10:19:51 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=OMO5XHPe5Hf
	DnWCJqf0hq+jSQvEWrF+5tFkV6h8629g=; b=job04Zea5vllSVk5XjwxNGzwecs
	s1WA6CmvKFOejQ1JLUjEvqMwbYkHHppAJ23QkRzAZoIHjGB5af5b8c1zteUxiTUI
	Pvfy/+8v65xmIJ3oAF7WoaiS6zjgKkLGWjZ91ZRVM2a/v7xKC7z3EXwwxhTcrWXT
	hy7rwwhnzP08DysNDy7ZQkYXMFieEar9dq8FJF0jdW36cdnIBXCpeVdQLeGiJoEV
	oCV1a2oycQjc13lTlLm/OVdsTi8NnbF6SsRd8pYEDDsC4Y32i41d39ANe47bNMVM
	r853l3B3/snTiUjiT4amP2T7XY15xYqNHv3aBu22jpAxGTd2E7ZOZ4258dQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfxk1smwu-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Thu, 10 Dec 2026 10:19:51 -0800 (PST)
Received: from localhost (2620:10d:c085:108::4) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Thu, 10 Dec
 2026 18:19:50 +0000
Date: Thu, 10 Dec 2026 10:19:50 -0800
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
Subject: Re: [PATCH net-next v8 4/7] vsock: add a netlink command to assign
 the g2h device to a netns
Message-ID: <axrtRr/Z92Kq3XNO@devvm29614.prn0.facebook.com>
References: <20261130-vsock-guest-ns-v8-0-5fff852d325b@meta.com>
 <20261130-vsock-guest-ns-v8-4-5fff852d325b@meta.com>
 <c43c3882-00da-4f21-b80a-306abed6ca5f@rbox.co>
 <aw82s6uxP1KqEKnf@devvm29614.prn0.facebook.com>
 <dfab1b84-d45f-462f-9dd2-1b7636709019@rbox.co>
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
In-Reply-To: <dfab1b84-d45f-462f-9dd2-1b7636709019@rbox.co>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MiBTYWx0ZWRfX5FxDX//aYcSM
 SFt4nAiw+Z2FD+fdfE6VggS3Z5JwDPx0zWrDVPJtAFU1dqC/me23BDtMZbSloKKb7JWGrZ9oO1Y
 cImVEC8OHHZjCE5V2KFSeh6JvuzVbQI=
X-Proofpoint-ORIG-GUID: 6yTXp28M07sqdWo6J2sJE2v_yXZBl-TR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MiBTYWx0ZWRfXzAYMDU3OSh16
 XjWGzCi8+uIvPWjVnYjpF+3q6wdMTV9IJQUt89jE3K8yLRnqspeJL+P3Uww8YSMNXy4fJa/lZ3L
 XuXeqYxYddAGYC8QHykECLoNeAg+wAyDv3SYbcjwczZXCTnTnLmykzjp3VAYQDK0hsPnggxuSMm
 suZQaEYVIj7eCNKYT8s8agiLNaRMls+imWummyaQIxp6lpAClr9qQ4U454HUwN9EB9GdQlAO3CW
 oqihrcowS6vFmEBGCOqSCD2THRmEh+5Qz2L6Pyc2uAwjyAx0OImO02VnsPurf5QIPzaIx+BvDdS
 kR6/5o30LIhcmV/fa1Ls8n2r77aVm2wBrW9MhY4JQ1jSE5rDu1/YvfT3uJQBOrX/q57+qRF3Z0I
 6ji01C+PKCeWaxz154UPYtZMyl4t5XTDH9i4L0qgdI6f2x/7oQZ9QVEzHD+V3EIuXzXqwAiDIUr
 OK6J0oHPoABqhD9i+gg==
X-Proofpoint-GUID: 6yTXp28M07sqdWo6J2sJE2v_yXZBl-TR
X-Authority-Analysis: v=2.4 cv=DvrDa2/+ c=1 sm=1 tr=0 ts=6b1aed47 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22 a=hs_87ohvKiGXc1efYU0A:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

On Wed, Dec 02, 2026 at 08:26:01PM +0100, Michal Luczaj wrote:
> On 12/1/26 22:05, Bobby Eshleman wrote:
> > On Tue, Dec 01, 2026 at 05:19:31PM +0100, Michal Luczaj wrote:
> >> Are you sure a lockless (sk_lock-wise) reset is the right approach? I was
> >> hoping we could "reuse" vsock_g2h_reset_unreachable() from v7 to finally
> >> fix all those lockless transport resets. With this version, instead, we're
> >> introducing more lockless socket state writes.
> >>
> >> thanks,
> >> Michal
> > 
> > I definitely agree with that goal. But since the lockless resets are a
> > broader vsock issue (virtio_vsock_reset_sock(),
> > vhost_vsock_reset_orphans(), vmci_transport_handle_detach()), I'd like
> > to treat them as pre-existing for this series and fix socket state
> > handling across vsock in follow-up patches.
> > 
> > Long term I agree with using lock_sock(), but in this series AFAICT it
> > mostly just prevents an inconsistent state that doesn't affect the user
> > much (mid-sweep RX RST resulting in TCP_CLOSING instead of TCP_CLOSE, w/
> > ECONNRESET). I'm just not sure I see a big enough win to justify the
> > extra complexity of iterator functions, the extra mutex, etc...
> > (additional ~75 lines of code) for this series in particular.
> 
> Ah, ok. I get your point. Let me know if you'll be following up on this
> locklessness or I should give it a try. I just hope my questions were not
> taken as an attempt to put more work on you.
> 
> Thanks,
> Michal

Hey Michal,

Sorry for the late reply. If you are interested in taking it up, then
definitely feel free to do so! If not, I do have a queue of issues
locally that I plan on addressing eventually and this is one of them.
I'd bet you'll be faster than me though in getting to it. 

WRT to putting more work on me, no not at all. Those are real concerns
and worth bringing up. Similarly, I hope my responses are not too much
of kicking the can down the road.

Best,
Bobby
