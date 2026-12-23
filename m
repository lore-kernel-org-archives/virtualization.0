Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064646;
	b=LUxKEfFTofmsILz1kRCfNUJa1bW6/9jaqYzOiRQaTUY2eERvAxI3rkc6O2jefvI5xVyM
	 /fFCZ80eFtX3EJPsQPXOCJIf08pBy6VUHV428eNPV0D5PJWtTBb0/USUuyJo248rb/7xz
	 BqkFgkHYoUSCwaMr2S4kwq2+QJUiEvQpdXzp8hLckqq672ZdTpGawOZfqMqbJzvv+Tlra
	 SM3McMINPdUuxNiJWg1Tj0ahjKoZCYGVxd+kyREJurHkMvmElW3ORL9LYyQ7MmOlAC6qx
	 esj5nFOpqeLi86EP+SsD92pFiXPAq/oaCt8k6KaCtEyASzLxFfnevQVdEDoS+4zqyXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064646;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=RCOIsKF8uM/4P2M+KftLqJfBECPTxjTLBFt+NCdajds=;
	b=LAuTh0JN0JSN0l7rhvORZMYV2niU0YCXM+AoWHCmmQtT/LwDEfSKqNqb7RjFUhEglqhN
	 qr8owd/JXwv2wrlV3w3Zizb7nKfkM59Uwue/Psgi2SKEJH6mCMTQgVnvkR+T3sIBZcf91
	 H6XTigyFpp1tHUUFZP92aTX9oVfH+iYOPS599hHOZC6iyIGslUjYC/fnNiuFUEDCPj8qn
	 EUIyvqxXPjfIRmPOyamiy7h+hxxlXdl0nrP0TroAL0pMO9p8MS0nEkRJlGHufTYszfGzx
	 FlK0HBsgm57pUXGXJ+xbvIXaKrlGFnByT52Mwli8vgddq+p/9X9A0ssZ2W2BM/xODXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="GP/F/LCK";
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B52F606A31A
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 22:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B52F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=GP/F/LCK
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJOC712010719;
	Wed, 23 Dec 2026 14:23:37 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=RCOIsKF8uM/
	4P2M+KftLqJfBECPTxjTLBFt+NCdajds=; b=GP/F/LCKksSPWuQFCAzpfUGxOI8
	vladJgcozq+4PCfmjuAKRGWE5av2UxnpBSFi3D5Kd6LQ0A5HyYhjikjdYCCx7F9r
	otnrT0OORN+Ywdb1ZPmDKt2sm8Z9Y1kJ6NoxDf/HeWMx5gcX0IpS7n7566q4TNTN
	dp15WwB74hJVOCMUxSzt9xySv3cYR4rcORh4jcNNfgHTDPlxFtsL1KiGcBX7EWAT
	Sza0+LDWmmiDM4Sv2AIb96kAmBkp7V8yJBTGLilwLPqHeOreR6Y5TsU+3PkuBT4w
	BBuWVhVCO2RDg4juVcpW5NSAUyE86wKFo99BelF7jmraSkQtkB9lEJ8WMBQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jqr3e22gp-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Wed, 23 Dec 2026 14:23:36 -0800 (PST)
Received: from localhost (2620:10d:c08b:7f::487c) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Wed, 23 Dec
 2026 22:23:35 +0000
Date: Wed, 23 Dec 2026 14:23:35 -0800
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
Subject: Re: [PATCH net-next v9 5/7] vsock/virtio: support guest device
 network namespace
Message-ID: <ayxJ50FHne8kPTCI@devvm29614.prn0.facebook.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
 <20261214-vsock-guest-ns-v9-5-6b4dce2b822a@meta.com>
 <8876b2ff-29c8-4d92-aa84-50b3cbed3b3e@rbox.co>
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
In-Reply-To: <8876b2ff-29c8-4d92-aa84-50b3cbed3b3e@rbox.co>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA4NyBTYWx0ZWRfXx3TeWGBoS5oR
 Nq9tCLOI2xEbrLYCvCb3LzFISsThC7loaGY7cnowcNb1fqyFdQxvlXHSnxNwKN9ZqO/kMhtoIJL
 xe3wHmyfYrsFN2Nnw61Cw/mDhzdNd20=
X-Proofpoint-ORIG-GUID: he-G-3xszpfpwIKBHOXNROQaNMHDZD4Y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA4NyBTYWx0ZWRfX7tgP+oYZRkvu
 h0o/ENmakYdkXn36IOQYq+EsbgfSi/4+fp6CKswPat24cPG1WbmeU9G8nJaGlaILPEAQRWfHWq1
 wS9kEfAnJXTlVk7txANGGZcPtz/sa8cEpw1H1AGkY/tJlBg5L/c8Xfrbl1lrGMq4VdIa+pWVjUZ
 sC0B9U1EYEIAxTM+3BuaXaaWsmvopgYmG3MDgm3HV/v35AQmU7wOnn4dB5TNiG2fJv07pAFvWQh
 v75uC3Tj86Uf5PZyqxKkTDEhr+5rvZiNLXSoV+LEadJqYR26WZSjsf91THJ0sEyrFhtjSibZazG
 +32bBuVUGBSUdjPP3DYes/cyZ83ozEP+Cs88ayNdWhWSGr30hpSDu2EMdqQ10POPdEEiFf/IHpQ
 fGRd/E/yA3Gw/M0OrsL2gOrtQdU/WkJ/LSsvAW2nYs346m/9DrVnWSUnDXvSVwejEt/FeVUxVpJ
 m6D+oX5iR/joP4pGmoQ==
X-Proofpoint-GUID: he-G-3xszpfpwIKBHOXNROQaNMHDZD4Y
X-Authority-Analysis: v=2.4 cv=CL6/zhrD c=1 sm=1 tr=0 ts=6b2c49e8 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22 a=nE8eMjEBk_veTH5TOAUA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01

On Mon, 21 Dec 2026 01:19:41 +0100, Michal Luczaj wrote:
> On 12/15/26 04:20, Bobby Eshleman wrote:
>
> > @@ -1736,8 +1752,6 @@ virtio_transport_recv_listen(struct sock *sk, struct sk_buff *skb,
> >  
> >  	lock_sock_nested(child, SINGLE_DEPTH_NESTING);
> >  
> > -	child->sk_state = TCP_ESTABLISHED;
> > -
> >  	vchild = vsock_sk(child);
> >  	vsock_addr_init(&vchild->local_addr, le64_to_cpu(hdr->dst_cid),
> >  			le32_to_cpu(hdr->dst_port));
> > @@ -1758,7 +1772,14 @@ virtio_transport_recv_listen(struct sock *sk, struct sk_buff *skb,
> >  	if (virtio_transport_space_update(child, skb))
> >  		child->sk_write_space(child);
> >  
> > -	vsock_insert_connected(vchild);
> > +	if (!vsock_maybe_set_connected(vchild)) {
> > +		release_sock(child);
> > +		/* Only reached for g2h, whose send_pkt() ignores the netns. */
> > +		virtio_transport_reset_no_sock(t, skb, sock_net(sk));
> > +		sock_put(child);
> > +		return -ENETUNREACH;
> > +	}
> > +
>
> This pretty much duplicates the error handling of 'if (ret ||
> vchild->transport != &t->transport)' above (outside of this diff). Maybe
> it's worth merging those somehow?

Done in v10, both now go through one early exit path.

Best,
Bobby
