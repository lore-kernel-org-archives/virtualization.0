Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033903;
	b=1tXBAgXzMLWJLQPTwEukNAHP3Frh1JO+0Q7KApsNLZCzhV5/1iW6n3qbOKor5JhMXk7B
	 VTqwMoHcgMSsEcsfGRLfDPRzpSeLWRlph0EYB2zVLRBdebrQqUyJnCjMesQQqk6yv5aiN
	 sewAJOL2KkBgy9L4il9v2oJuYykUUvPg8CN3vNiE50m5MlBeBBN3eIsr2/1rOEwhfA4Bt
	 aJxOLgERxAeXNpmwC7b0WEFeMSlxuLPS6gq8YSm0s1Fofx/u+VMDNwl/Ozl7WhgUiS+6j
	 +xA0Nnli4vdTdXqAzkdAYeGVltWQF4EOh6kd7Sx8admvhxaJVUXK/HvjONhLrzwgGHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033903;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=gl1zGRNXt6H6wGwCTAs89m2lAU/YmEqXiEITVFClWBA=;
	b=P8h/xKes004RUIoduR+0WS+BykEkx6z9FJh3IdC05Ey1Z89UYBWsqojH1efkW5UhQ3Q+
	 qgsSmQPSJ4T/f3THyYPHyPHmSrg0xlvZ/1a1qo24j6KddA5BZWOcVOtCWDKePvSqkdniL
	 Hg1Nz58qT9C5cvy1M5ok2Udgh3m+8pPoBJNOvU7s6BCLXEYyV+sTULEoa4WLuWijxuswD
	 +YOxgcmrHj0kPGnfT9SAU2b5Fa/06Laocyu1WXxNHKpVtHFEZgCuYENV+hrB+JGwuQQIs
	 +Lb297YQaS0BY3ELySZ/CNYdpVP7Ji7I+nRP7rTXdksOoG9ZYPw6IKdjeINyQJ+ee9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=eqFdzZp2;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D758606A31A
	for <virtualization@lists.linux.dev>; Sat, 12 Dec 2026 00:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D758606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=eqFdzZp2
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BC04HBY3005194;
	Fri, 11 Dec 2026 16:04:53 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=gl1zGRNXt6H
	6wGwCTAs89m2lAU/YmEqXiEITVFClWBA=; b=eqFdzZp2Mj9KPMl0oW9vyNwEqlx
	9h6O+C0shSrz4cVR+nADcYOi5vxfu+a/hpvm5GhJ/OqWHEkcQIC6YtqtftqMTR5r
	DnCaDwjrVAZBXaQ5hJsrI//JNNCyjRIeSh4MVHF86I2uSR4flhZ/M5SDrIzuYwbJ
	a4ePM0qBlEBNUWgrlVv6VxZ+8bkYS1RvV8eXnw+kaVwGAtArrmrODvvJ5qZgHirK
	AWbSrbv5lYhlS9JCjiEmkL6NpEX8C4g4dkhAOBRok74yYHoW6wpoE3QesndLtskG
	oYkA7ycEmyApebqFE6jSRJpLNXBzPPCFKXNW+a/M07POJZnAvfOfL2fsLNQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jgn9v2j7f-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Fri, 11 Dec 2026 16:04:53 -0800 (PST)
Received: from localhost (2620:10d:c085:208::f) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Sat, 12 Dec
 2026 00:04:51 +0000
Date: Fri, 11 Dec 2026 16:04:46 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: <thamrinjonathan@gmail.com>
CC: Stefan Hajnoczi <stefanha@redhat.com>,
        Stefano Garzarella
	<sgarzare@redhat.com>,
        "Michael S. Tsirkin" <mst@redhat.com>,
        Jason Wang
	<jasowangio@gmail.com>,
        Eugenio =?iso-8859-1?Q?P=E9rez?=
	<eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        "David S.
 Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Willem de Bruijn
	<willemb@google.com>,
        Simon Horman <horms@kernel.org>, <virtualization@lists.linux.dev>,
        <kvm@vger.kernel.org>, <netdev@vger.kernel.org>,
        <stable@vger.kernel.org>
Subject: Re: [PATCH net] vsock/virtio: =?utf-8?Q?ac?=
 =?utf-8?Q?count_TX_skbs_to_the_sender=E2=80=99s?= memcg
Message-ID: <axyPnjL3LdXPtPBz@devvm29614.prn0.facebook.com>
References: <20261211-vsock-l2-v1-1-762f8b038216@gmail.com>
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
In-Reply-To: <20261211-vsock-l2-v1-1-762f8b038216@gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA5NSBTYWx0ZWRfXx4bE4Ei4Q6qF
 JpwWpamoALciQ5NL5jyGZsx4E0d73inX3Zdhol+0nEH0Q0AR0pL/7n6JatkH3VPxbrPr9MkBqpf
 yFT8PfpeVe6kLcz1OfqZRdTDn8bL1C8TVG105senvHVTKNXFRQMYglTmF3aGTeOfM24LZkwLRE8
 PcnN2WU/wqg1jmpPXNZGFStRoXIwIlmvurgMzdu1bBEgUcVWj36Zng01b7xTXeqduZjAKn8OE7i
 lTmizut9JgG7kCuWakoU4TAC0EsiBZmLTJmcB8C9aXiTXx3eQ0hV7YTN3JIXJlfS4iYpPlymgOA
 Q56vvhjxG0eZnPNVKYAKtbEwsarp6gxUAQalWblu2mvi9EMlPIsqyhys58OinrmmLiJhqc6oFU7
 aIUI3jyt5OmgKwRndEkM4Zm8jLbfr76vy1dKP1nbbBRzUyLS/6yaG1KrE0sRRPO79KUnVsUJaLc
 s2YA6bEVRtLXX6xKlaw==
X-Proofpoint-GUID: 25Mnw-HIz03019GxsA4b6TbZrKDDk-vL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA5NSBTYWx0ZWRfX3cE5B315r2+y
 9vzEaX6H4GPTepI1Rz+N2JxLqW3m2n6jw+lkIxRU2S5RmxFAMeBwpX0XEpK/MuGG5fynr/VbIuR
 5vVicEYbN2lqyiG5XN7hxnIyFdg8GGc=
X-Proofpoint-ORIG-GUID: 25Mnw-HIz03019GxsA4b6TbZrKDDk-vL
X-Authority-Analysis: v=2.4 cv=Ud7E26SN c=1 sm=1 tr=0 ts=6b1c8fa5 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=5KLPUuaC_9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8 a=fKzua9d0XSh6WW0Oo0EA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-11_01,2025-10-01_01

On Fri, Dec 11, 2026 at 04:58:24PM +0700, Jonathan Bastari Thamrin via B4 Relay wrote:
> From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
> 
> virtio_transport_alloc_skb() allocates every packet with GFP_KERNEL, so
> the memory is not accounted to any memory cgroup. A socket's receive
> buffer can be raised to VIRTIO_VSOCK_MAX_BUF_SIZE (4 GiB - 1) with
> SO_VM_SOCKETS_BUFFER_SIZE, which needs no privilege, and the sender can
> keep sending until the buffer is full. If the receiver never reads, the
> queued skbs stay in kernel memory which the sender's cgroup never sees,
> so an unprivileged task can hold far more memory than its memory.max
> allows.
> 
> Allocate using GFP_KERNEL_ACCOUNT instead, so the memory is accounted to
> the sending task's cgroup and limited by it, as AF_UNIX and pipe buffers
> already do. This fix doesn't add a cap so a task without a memcg limit
> could still queue up to the buffer size per direction.
> 
> This issue was found with the help of Claude Code and confirmed with a
> reproducer.
> 
> Fixes: 06a8fc78367d ("VSOCK: Introduce virtio_vsock_common.ko")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
> ---
> This was found with the help of Claude Code while reviewing the vsock
> buffer size and credit handling, and confirmed with a reproducer on
> v6.12.121 (KASAN build). The code is unchanged in current net.
> 
> Testing on net (7da4f133091d) and v6.12.121 with this patch:
> - the reproducer is now stopped by the memcg OOM killer at memory.max,
>   and memory.current follows the queued data
> - tools/testing/vsock/vsock_test over loopback: 44/44 on net (test 33
>   only prints a G2H transport notice) and 26/26 on v6.12.121, where all
>   26 also pass without the patch
> - checkpatch.pl --strict and a W=1 build are clean
> 
> A reproducer is available. I am sending it to the vsock maintainers
> privately.
> 
> Not covered: skbs allocated by the vhost worker for guest to host
> traffic, which take a different path.
> 
> An alternative fix would be to cap SO_VM_SOCKETS_BUFFER_SIZE and
> SO_VM_SOCKETS_BUFFER_MAX_SIZE for callers without CAP_NET_ADMIN. That
> could break users who raise vsock buffers for throughput, so I went
> with accounting, but I can switch if you prefer the cap.
> ---
>  net/vmw_vsock/virtio_transport_common.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> index 1e762a480df49..ab90046a038c7 100644
> --- a/net/vmw_vsock/virtio_transport_common.c
> +++ b/net/vmw_vsock/virtio_transport_common.c
> @@ -227,7 +227,7 @@ static struct sk_buff *virtio_transport_alloc_skb(struct virtio_vsock_pkt_info *
>  	if (!zcopy)
>  		skb_len += payload_len;
>  
> -	skb = virtio_vsock_alloc_skb(skb_len, GFP_KERNEL);
> +	skb = virtio_vsock_alloc_skb(skb_len, GFP_KERNEL_ACCOUNT);
>  	if (!skb)
>  		return NULL;
>  
> 
> ---
> base-commit: 7da4f133091d83bfe59d83ba2f82a313e3713bfd
> change-id: 20261211-vsock-l2-c062f141cc3e
> 
> Best regards,
> -- 
> Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>

Makes sense to me... but I wonder if it is totally complete.

If I understand correctly, this changes at least any skbs outgoing from
the socket to be charged to the socket user's memcg. It looks like
received skbs are not though (e.g., vhost_vsock_alloc_skb())?

If that opens a can of worms, maybe it can be future work. This patch
looks like a reasonable stop gap to the loopback issue.

Best,
Bobby
