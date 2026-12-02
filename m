Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796175394;
	b=BNtPddBp+s1OYfJmBnCy6MkTM5vAokpEB05XQkDPrKM78RJC4mTLmjKCH8vt5UJWGATB
	 tAkxj0kJyM0tXgLimedMwISCvkDvtzJuf+VxfAZcWili9ZvUO9tk45/ufeVwtMXusvEvk
	 x1prcHpnHOhSSE2EFcSpsvnRZFLpXfUiWFI4UhNnwT4cIzT3bF/iHcLrS+olLwD5v0KI/
	 CAsDu/PNhj9/DWpexKzHG4Dn66l3MI9bICB0l7aW3DEo9uxJlDPypgHDonBBSSHkfKBjE
	 G4Ey4CquKgDDIeQ7Kvl1o4kS3KBVXnc3dduopnxsRNXw4HQ72eXJGKMVZFX8RpnERHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175394;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=LSlXtPPq6bp3lZC0DfwFSkZxRJAlJquEu0dwJ78AYPk=;
	b=Y+o80JMo2uG8qX06lcaYFYwlz1n1FwNjTXiAiLC+qRaayPh3SD3+e69UJrsU9GdjOw7e
	 ixyV0CgfVqPy557GkMzUZhywXzkQJaDOk9iGKxS1cSkJirYwJpaXpHWzv/2Mvdf4fB9Eg
	 l1DWJ+KGHBdbU8N/6SxygHW1NTi69ePa5kainQsVx1SMzOpg40MOt0LJglbmT5KBMRx53
	 SUne65imBapec+LIZucnzqaZx792DwH3q+9JXQ80F2FnaZstU2hfyu/MdbnULOtL+jWgN
	 myogSI5gjgVlACa7i8IPTmHZmSOfxvU5BM5lJ9XX45NfCM87sbWAc5QmgJc0rv1AKAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="Pc/mJKO4";
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CFD606A31A
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 01:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56CFD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Pc/mJKO4
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NV2PN389392;
	Tue, 1 Dec 2026 17:36:26 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=LSlXtPPq6bp
	3lZC0DfwFSkZxRJAlJquEu0dwJ78AYPk=; b=Pc/mJKO4VML7/VQnJA0nVfraj8l
	mvEAxwZgaxPerCKjbpGvV5p3JmpqvgACrk96mXekd20u29Wb5YTkKUbGGh/cne9z
	/OwvQR2rChnZI/HJaan66X+pKr6b2bBYphfj3jVwBooGGZJBsrjUQsR9+SxIbY19
	qzsMbg2qg4o40d50TrZcchk1pkcTz4nW4ko6ViJ+32d3vVjz7MkODr8R27a15BMi
	4Lhkqlj2hTnWlcjVf0yKFZFyR4RkEElZl8eL/SJ9tqjCEjJmq7RUUjdbxSNqWsyt
	owEJOpak/2q7vBR+dAq8Gb6mdBFzdwe6A9QDn6ZGkKjcUNr2/czy1zorFxA==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j9x5bwt1x-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Tue, 01 Dec 2026 17:36:26 -0800 (PST)
Received: from localhost (2620:10d:c085:108::4) by mail.thefacebook.com
 (2620:10d:c08b:78::c78f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Wed, 2 Dec
 2026 01:36:25 +0000
Date: Tue, 1 Dec 2026 17:36:24 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: <jrmmhm.kernel@eldare.de>
CC: Stefano Garzarella <sgarzare@redhat.com>,
        "David S. Miller"
	<davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Willem de Bruijn
	<willemb@google.com>,
        Simon Horman <horms@kernel.org>,
        "Michael S. Tsirkin"
	<mst@redhat.com>,
        Alexei Starovoitov <ast@kernel.org>, Michal Luczaj
	<mhal@rbox.co>,
        <linux-kernel@vger.kernel.org>, <virtualization@lists.linux.dev>,
        <netdev@vger.kernel.org>, <bpf@vger.kernel.org>,
        Sashiko <sashiko-bot@kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH net] vsock/bpf: do not count psock->ingress_skb as data
 to read
Message-ID: <aw92GP5n9ydBzM8x@devvm29614.prn0.facebook.com>
References: <20261201-kup7-ingress-skb-send-v1-1-54ae8d4bf0a7@eldare.de>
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
In-Reply-To: <20261201-kup7-ingress-skb-send-v1-1-54ae8d4bf0a7@eldare.de>
X-Proofpoint-GUID: BVz87zRfKgU_8EECDsViNBES0LmYRy_E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAwNiBTYWx0ZWRfX8WtE/MDAgSJf
 MOJQJ1ZtK4rmpXRqNAP85N2TS50svdyc8pSLo15/C2dJQjFcNQamS4YChvKkwjAESqBYd/8XjIV
 oGcttDHhi67YOlzEyFc0NKWDvueUsD8=
X-Proofpoint-ORIG-GUID: BVz87zRfKgU_8EECDsViNBES0LmYRy_E
X-Authority-Analysis: v=2.4 cv=U9sHnuru c=1 sm=1 tr=0 ts=6b0f761a cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=JnKecZnUtZousrUlYMGU:22 a=VwQbUJbxAAAA:8
 a=VabnemYjAAAA:8 a=8JYbACKAH1ird3OfTwoA:9 a=CjuIK1q_8ugA:10
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAwNiBTYWx0ZWRfX1e7QuzdcIs3/
 SsEAQ10CRFPEG4wwQ1Z/IOWV+WjnFIC6c5Bp4fg+ZKeMwXr+MQaItNEI+0uLa4N/WkEvyyIiUe4
 dft5jbnAmEuz5YPcPvaUmT26MgeUpIR657mXGnIO0WrDbW3fiZ56YDKtIvm9MHnZCEMnJFJxlFn
 bomsWJpPLPz2L95ex6VPAWCVRe4J+5Mm9L7Po4l/O1xRsHcWwUJMliYKSK0GdDGXfRuXrxAvm96
 xp9gKnSjU40azAxvJhDlhzSlK9+9JvSFy1bTfYVwH+wOBUP18/Pucn0IulRE7gKXCurnOABciwb
 43QnY0A4y0hT5QMcwQlXdpC/rsPtmDEoZKm8tZtjEr6kqiycd6CAsLhJha9RANQnDWNMxGwBuLU
 dUH6UC4iMi5cN7KjJjsLdoI5QEQPdtQ1wJwiW5/gjGSs9qaSwAqKfWWG1aM2U3uFymzrkpgAA+y
 3zSgFdeTNHs3d3T8g0w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01

On Tue, Dec 01, 2026 at 09:32:33AM +0100, Jerome Mohm via B4 Relay wrote:
> From: Jerome Mohm <jrmmhm.kernel@eldare.de>
> 
> A blocking recv() on a vsock socket in a sockmap can keep sleeping
> after its data has become readable, until its timeout or a signal.
> 
> vsock_sk_has_data() counts skbs in psock->ingress_skb, which recvmsg
> cannot read. With skbs only there, vsock_bpf_recvmsg() falls back to
> __vsock_recvmsg(), which waits for transport data and never looks at
> ingress_msg, where a verdict program puts the data. This happens when
> the socket is the target of an egress redirect and its peer does not
> read: the socket's own data queues behind the redirected skbs.
> 
> Do not count ingress_skb (tcp_bpf does not either), so the reader
> stays in vsock_msg_wait_data() until the backlog has moved the data to
> ingress_msg. Before the prerequisite named in the stable tag that wait
> held the socket lock, so this must not be backported without it.
> 
> One behaviour change, read in the code and not run: a stream read of
> at least the buffer size with MSG_WAITALL (or with SO_RCVLOWAT that
> high) got -ENOMEM at once while skbs sat only in ingress_skb. It now
> waits for data, as it already does when ingress_skb is empty.
> 
> Found by the netdev Sashiko review of an earlier patch to this file.
> A way to trigger it, an egress redirect to a socket whose peer does
> not read, was found with the help of Anthropic's Claude. Reproduced on
> an unmodified kernel in a VM over vsock loopback, with stream and
> seqpacket sockets: the reader got -EAGAIN when its SO_RCVTIMEO ran out
> with its data queued. With the fix it gets the data. The vsock
> vmtest.sh single-VM tests and the BPF sockmap_basic, sockmap_listen
> and sockmap_redir tests pass but do not reach this case. I did not run
> this case over the virtio transport and did not test a tree without
> that prerequisite.
> 
> Fixes: 634f1a7110b4 ("vsock: support sockmap")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/netdev/179123556339.434549.8635789838298158117@kernel.org/
> Cc: stable@vger.kernel.org # cfd56c8720f8: vsock/bpf: release sock lock while waiting for data in recvmsg
> Signed-off-by: Jerome Mohm <jrmmhm.kernel@eldare.de>
> ---
> The review named an ingress redirect as the way into ingress_skb. For
> vsock that returns SK_DROP since commit 9c5bd93edf7b ("bpf, sockmap:
> SK_DROP on attempted redirects of unsupported af_vsock"); hence the
> egress redirect above.
> 
> Also run: with skbs in ingress_skb the read still ends on timeout,
> signal, shutdown and socket error. The test programs are available
> on request.
> ---
>  net/vmw_vsock/vsock_bpf.c | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/net/vmw_vsock/vsock_bpf.c b/net/vmw_vsock/vsock_bpf.c
> index 41307759da99..c1bc4ed04680 100644
> --- a/net/vmw_vsock/vsock_bpf.c
> +++ b/net/vmw_vsock/vsock_bpf.c
> @@ -14,7 +14,6 @@
>  
>  #define vsock_sk_has_data(__sk, __psock)				\
>  		({	!skb_queue_empty(&(__sk)->sk_receive_queue) ||	\
> -			!skb_queue_empty(&(__psock)->ingress_skb) ||	\
>  			!list_empty(&(__psock)->ingress_msg);		\
>  		})
>  
> 
> ---
> base-commit: 656683f2e292a8ab28b1863a9a8aa0f9417b58a5
> change-id: 20261201-kup7-ingress-skb-send-2a76d115d76b
> 
> Best regards,
> --  
> Jerome Mohm <jrmmhm.kernel@eldare.de>

I remember modeling this after unix (and I think udp?) which seems to
still use ingress_skb too. I wonder if the issue exists there too?

Anyway, definitely not right for vsock. Thanks for the fix!

Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
