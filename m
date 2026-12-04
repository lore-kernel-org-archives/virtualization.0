Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400792;
	b=4JOFsLvCD2lc21P0efq//H6k/62dfeLFzeWADoMz1xE4ksK/j8HdYb/307CEz/tJkMob
	 rrl3hJEY81kwGJjhvVthJB/n1Y10RwTdVwp5gIpcx+3vWaEUu1Gtg1nnunmZsbDqXA+xL
	 +1XNrEHb7zsBpZcDIz+uJ8g/bx0plbwwwYJ3QI2J4mUwhyFOhiuBFvvQ5S+0mKGLcl3Xp
	 fA4Tk6rPbXv78xbTNjPTtBXgiLAjjyBx6EjOUwcQxoa2LcbrFKBXBqJoMH+u7uzbUBHVD
	 WvjqCB8UGA4ProDEphL/WRozhKhwFgExFFjEjOkritJP/+0rzMysypAsDSyIshH5QhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400792;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=f6f3ZJFYnJ8aIlWztNLOY1DhgPLYPJ5GCQo0SbAAdcg=;
	b=0iBfGq8GfW2/j1EPL0dmKopL48dkNL9PsKE8MMxIaI8oLQD95kxlNvRYXTjEhgFtkxjK
	 cyeQR5kUz+R4pBnr0sPp6fLmttS1tQmCUYgrTIhNuF/dM/0KripkSCBFAbt05wO1LQ5MM
	 Mw/oMj1YM9UG12M5x79xRRQCrtXmfyCq4t2VtBT88GpBgb9zZggC3EhnqjJ1V172DHIdB
	 RM3yyN4pDMyw9YYmvAUbI8SFi0gZmgfBDxxeNQ0cKdrCX/K/GhSBRGg4byds6obXhqUXI
	 SydyzbDp+YYbsgozobYV2CZK5unkOhpf/a49EJNqaIdV16wcMCNqYEF00EmOuLpYBLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Xuviceu3;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD66606A322
	for <virtualization@lists.linux.dev>; Fri,  4 Dec 2026 16:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECD66606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Xuviceu3
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4FVdqH3647087;
	Fri, 4 Dec 2026 08:13:01 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=f6f3ZJFYnJ8
	aIlWztNLOY1DhgPLYPJ5GCQo0SbAAdcg=; b=Xuviceu3S8ncPSQL2IlxI+LL9f1
	oJ+J+1IgNm8zSjnDNiceuErP59pCBj8dEexoW4lNICvCJINItQUXwOLcQZlKfWS4
	3nTLizYHKra6fQKZ0q8sgtr2fxASZcgMT7C70kyMvk7x6ebR9IBfojBKdUAmcFRx
	gYdWyyACkNXvVWI8bhJkTft89EOMdEeFdLQr0zkQpTFHr/87PcK3FpSwWuQCPEFN
	DjSHhVwaXOLANypB7P5rx618j7TSvBCbNhqxVuGdcXqODE8pvOPH5zm6ah2EYVGs
	Wh3OPpVh7xQKM2Hjz+33DilYWWnDzaUVYbeFgqN8TBwWv5lbyD3I9pmXO7w==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jbq7kbdf5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Fri, 04 Dec 2026 08:13:01 -0800 (PST)
Received: from localhost (2620:10d:c0a8:1b::8e35) by mail.thefacebook.com
 (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Fri, 4 Dec
 2026 16:12:59 +0000
Date: Fri, 4 Dec 2026 08:12:59 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: Andrew Stellman <bugs@stellman-greene.com>
CC: Stefano Garzarella <sgarzare@redhat.com>,
        Stefan Hajnoczi
	<stefanha@redhat.com>,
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
        <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net v2] vsock: wait for EOM before reporting SEQPACKET
 readable
Message-ID: <axLmi9eWHBtpHqYx@devvm29614.prn0.facebook.com>
References: <20261203184926.10262-1-bugs@stellman-greene.com>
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
In-Reply-To: <20261203184926.10262-1-bugs@stellman-greene.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2NCBTYWx0ZWRfXxOG1xNeDh1eP
 LKnHC2Y4wKZH1oh50PK/SlomG28txDlqRZTV1R5iwoAz7ikdDvgyqAGf1S/Pm/5QdYuelOPGDMr
 FxPJS+0V8j4stX/EbAxKXdtPcQnkp+cu9vyOq6C2q7PtGxS6SCIwQSmu6KQm0OM/sAYJZ0hI2lq
 ZgypIQYVWwoq9mGO4lZsBUuDLPcZbgUHUdlvIu3DXqdhjIW0mW0jfNcarwO7KxrO2smpdpHcXUu
 +aMl00U8See6xgJmPknta1pyffc2+2Bz7tME2pSskq1wE0+JQvQjR5LiEsRxJGoN086k70OxUyV
 MQDK6CwrD7FFIyqmIk6veyAVODu1G5Oab7DyQ2dQ4u1ryJxNHg2cxxJhU3eWlMf6Q9S37EHP44l
 sKkmc3oGfBA2LF50jAmzOD1/NUNumzqZIUi6m00uLLko1YtKYLtNjsglvWBpnxF92f554hJTYMm
 erUe8YPPujUUwn5sm1g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2NCBTYWx0ZWRfXzrbzH1ssTTuC
 sQTEd8r3asynbFcCy+0u7EQH8qL90TdYiGEOZIg2SVtsLUSKmMPaTYbOVG4zIRelyjM4TX0ngz2
 D6Ls2JSVPlkX1yNFSfJdJkrnXYw6Uaw=
X-Proofpoint-ORIG-GUID: I07lFZNoR47wSh05dbCYKB8pLSfVE1Z6
X-Proofpoint-GUID: I07lFZNoR47wSh05dbCYKB8pLSfVE1Z6
X-Authority-Analysis: v=2.4 cv=WbGZ+EhX c=1 sm=1 tr=0 ts=6b12e68d cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=_1IyUuN4QrATX339ibzo:22 a=VwQbUJbxAAAA:8
 a=9FA5dTSvAAAA:8 a=NEAV23lmAAAA:8 a=YigiNSlBuZtaj2V3Du4A:9 a=CjuIK1q_8ugA:10
 a=SJrKH111sO7Rm7Y-nST0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01

On Thu, Dec 03, 2026 at 01:49:26PM -0500, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> For SOCK_SEQPACKET, virtio_transport_notify_poll_in() and
> vsock_data_ready() check the number of queued bytes, so poll reports
> the socket readable and blocked poll and epoll waiters are woken before
> the packet carrying EOM has arrived, while a nonblocking recv still
> fails with -EAGAIN. Check for a complete message instead in both
> places. SO_RCVLOWAT then no longer affects SEQPACKET poll results or
> data-ready wakeups.
> 
> Fixes: 9ac841f5e9f2 ("virtio/vsock: rest of SOCK_SEQPACKET support")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> v2: Also skip the data-ready wakeup for an incomplete SEQPACKET
> message, as Bobby Eshleman suggested, and drop the comment from v1.
> v1: https://lore.kernel.org/all/20261202181307.73934-1-bugs@stellman-greene.com/
> 
> Tested on net 90ae4042bd9f (7.4.0-rc4) in an arm64 QEMU guest with KASAN
> and vsock loopback: with a test-only three-second gap before EOM, poll
> and epoll reported readable while recv failed with EAGAIN in 12/12
> samples on plain net and 0/12 with the patch; with SO_RCVLOWAT=4096,
> a blocked poll or epoll woke for a complete 26-byte message with the
> patch and stayed blocked until the test's timeout on plain net; and
> vsock_test ran IDs 0-43 on both local peers, with both exiting 0.
> 
> Found with Quality Playbook
> (https://github.com/andrewstellman/quality-playbook) running Claude
> Opus 5; the fix was drafted with OpenAI GPT-6 (Codex).
> 
> A reproducer is available on request.
> 
>  net/vmw_vsock/af_vsock.c                | 3 ++-
>  net/vmw_vsock/virtio_transport_common.c | 5 ++++-
>  2 files changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
> index 1d7d53542724..d403d3226ef8 100644
> --- a/net/vmw_vsock/af_vsock.c
> +++ b/net/vmw_vsock/af_vsock.c
> @@ -1117,9 +1117,10 @@ EXPORT_SYMBOL_GPL(vsock_stream_has_space);
>  
>  void vsock_data_ready(struct sock *sk)
>  {
> +	int target = sk->sk_type == SOCK_SEQPACKET ? 1 : sk->sk_rcvlowat;
>  	struct vsock_sock *vsk = vsock_sk(sk);

I don't love this ternary in the var assignment. Any chance we can do
something like this? (untested):

	struct vsock_sock *vsk = vsock_sk(sk);
	int target = 1;

	if (sk->sk_type == SOCK_STREAM)
		target = sk->sk_rcvlowat;

>  
> -	if (vsock_stream_has_data(vsk) >= sk->sk_rcvlowat ||
> +	if (vsock_connectible_has_data(vsk) >= target ||
>  	    sock_flag(sk, SOCK_DONE))
>  		sk->sk_data_ready(sk);
>  }
> diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> index 1e762a480df4..7baab79d5808 100644
> --- a/net/vmw_vsock/virtio_transport_common.c
> +++ b/net/vmw_vsock/virtio_transport_common.c
> @@ -1107,7 +1107,10 @@ virtio_transport_notify_poll_in(struct vsock_sock *vsk,
>  				size_t target,
>  				bool *data_ready_now)
>  {
> -	*data_ready_now = vsock_stream_has_data(vsk) >= target;
> +	if (sk_vsock(vsk)->sk_type == SOCK_SEQPACKET)
> +		*data_ready_now = virtio_transport_seqpacket_has_data(vsk) != 0;
> +	else
> +		*data_ready_now = vsock_stream_has_data(vsk) >= target;
>  
>  	return 0;
>  }

The rest LGTM.

Best,
Bobby
