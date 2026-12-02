Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796253339;
	b=qkF+641pvmUTe7wkF0Nr9VYQksuPSPTt5kyXXsKkBUmA5+kcBOFQ8z8zE5smznBaQGf+
	 xvoWS78+A//rWPBRohiqI+ecFuuRHPNvb3IHU+uZFwRRIhsHI0iua80NLQbDsmV0iwRnw
	 bE1zs3fdq8Fy3p9ZUIXt+bfeuJHQ4DsXHOgYGZ+aBSh7hMSZBG5S5BlZFdlHYHb8Sfy3D
	 8NEIbVIQBKyHS8YEzdooe7Y49VsVbY3eiUbWcrYNmB2yyVISGDGnEueQyiXZtCURrLk44
	 k7emGEzOYGPYlKaNKqMF+6SjDpFsBOFBYgM/G5opcGq76TI4SgDCgTcrjCYUO8eTHAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796253339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=QQNYI+iadF2fb0u0RdmHeum4DI9VF2V0AjRcaRsSnhU=;
	b=EwFLSiYCM2A+Fh6DQrViWnNmUlPxCTp1g//LV9nXr5tc2YzRIP2NCiMpZ+qRddl8fOoh
	 mDX6r3pXogoSd42NdJ9i410D0LoxOr6a66DhRWZ5zdhHPgEjlYPZuSbPjagmZCxbbf74i
	 9eAqVz7Y/pZey+YEgT7ReMoKeE4vsCOIv2hCqfPsVS+5bttgH46ve2kdPJnWQOOr3xMje
	 OmYNCYROvTdwLL21M68/ClajK65nIee1Hkp4sIxkT90Rg9CsytrZvnXh4jrXNcsITgQO7
	 0ifxK/r8ZqQF8wW6g8JdJZkXm6UOinAMUagdLKYNA7RvZIkeidEbwSnrOCxc6DO6R0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="jFjce8/3";
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B72E606A322
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 23:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B72E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=jFjce8/3
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LFQcS045497;
	Wed, 2 Dec 2026 15:15:32 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=QQNYI+iadF2
	fb0u0RdmHeum4DI9VF2V0AjRcaRsSnhU=; b=jFjce8/35apJUggcJEVzNhzyUh/
	5csFuqwm9mOx2L6uZoqZkuRmO2DK2eInykJMo0/sNQayIYTqua9hz84kIvvezGJ1
	ryhzxMbMJIZ/ywyyiKpzHESzd/eAdt/6xjMGwQXCl6gtfMhyesqycNsk3lZj0F6z
	P0U+LyTD07r2N2m3PhJEu17bL1nMFTmxZFqYPvDUnaFw0T/GNvAzC5e90fHkJ0US
	89QWnUNxxuMMJia3C/uT6DIYL8yzuc8d+I1C1lAPoINtW1yi7KRwav0YYlfchQ3y
	FIhqKP57o/z0GbIvVVV1Ivh3V9YTLOEw/vczNfJx0nh7Ec2yVmqO5Wo6vAQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja2qwb12q-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Wed, 02 Dec 2026 15:15:32 -0800 (PST)
Received: from localhost (2620:10d:c0a8:1b::8e35) by mail.thefacebook.com
 (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Wed, 2 Dec
 2026 23:15:31 +0000
Date: Wed, 2 Dec 2026 15:15:29 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: Andrew Stellman <bugs@stellman-greene.com>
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
        Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>,
        <virtualization@lists.linux.dev>, <kvm@vger.kernel.org>,
        <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net] vsock/virtio: wait for EOM before reporting
 SEQPACKET readable
Message-ID: <axCmkcXoW3BfkfKa@devvm29614.prn0.facebook.com>
References: <20261202181307.73934-1-bugs@stellman-greene.com>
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
In-Reply-To: <20261202181307.73934-1-bugs@stellman-greene.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA5MiBTYWx0ZWRfXxM45X8INHrUo
 YIOVq8GAtQi7bxh2OWcWn2iCOijYuZSRgLi0OPsNvcFySZ9gPYLGXJhY3vSmVMUU4NEOQqcH90z
 PT9+T2Ei/9wxZTy7h3IfE5ipDlQLaDA1M0TtBX4CY7HDKNb/6tHakXmkTQil1VUg5hXwIkA0XAg
 xP4SO5bJpwuk7JVbp4hTRxqSVHOooaLpIUns84evMbNUOitszC8F05Hj1f2cntIxdQhYlz1vOGo
 eIhBg6QZPYENo7Ak4rWA8saBRf+awrmAsmIU3IY+jcGImD3iqZ/+Tc2wiIgHLXrxG31xhIJv1+v
 6Kx5uIpOgyhnJlqS3cJQd2Ox8ZLp247JRIv4gHjjoSv/E9JjiYVdpSJ4izc1skl8V/rkJgedinT
 2j96QldSUZ1AorhlKTRf/Lp6IGUwgHAJwOq7OES0OA9n5NpXuXxRddqD7nzSy/aNEVu+L9wSYI+
 N3vFcySd2Sg3m8XQ7AQ==
X-Proofpoint-ORIG-GUID: IHOgz57vixSRNKS2do4b1ri2xtS1MoPj
X-Authority-Analysis: v=2.4 cv=dK8zC+Zb c=1 sm=1 tr=0 ts=6b10a694 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22 a=NEAV23lmAAAA:8
 a=9FA5dTSvAAAA:8 a=MpY7FBy0DexmbPu5EYgA:9 a=CjuIK1q_8ugA:10
 a=SJrKH111sO7Rm7Y-nST0:22
X-Proofpoint-GUID: IHOgz57vixSRNKS2do4b1ri2xtS1MoPj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA5MiBTYWx0ZWRfXz+JNrBdmJrsb
 bcM1364nv4NeR1nKaoEB3nv2I+KKScqZR/3fyC2K3J/mqVHQGWSXf5zYF6c5PFLeJ9JO7HlbTN3
 g4Rj29Gw7mGD9trwlQUuSjZQp+moZfg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01

On Wed, Dec 02, 2026 at 01:13:07PM -0500, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> virtio_transport_notify_poll_in() compares queued bytes with the
> receive low-water mark for every socket type, but SEQPACKET recv() only
> returns a message once its EOM packet has arrived. When only the first
> packet of a message larger than 64 KiB is queued, poll() and epoll
> report the socket readable and a nonblocking recv() returns EAGAIN.
> 
> Use the completed-message count for SEQPACKET, as recv() does. An
> incomplete message is no longer reported readable, and SO_RCVLOWAT no
> longer affects SEQPACKET poll.
> 
> Fixes: 9ac841f5e9f2 ("virtio/vsock: rest of SOCK_SEQPACKET support")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> Tested on mainline 693c2e04e3f1 (7.4.0-rc5) in arm64 QEMU with KASAN
> over vsock loopback, with a test-only three-second delay after the
> first packet: before the fix poll() and epoll reported the socket
> readable while recv() returned EAGAIN, and with the fix they didn't.
> 
> Found with Quality Playbook
> (https://github.com/andrewstellman/quality-playbook) running Claude
> Opus 5; the fix was drafted with OpenAI GPT-6 (Codex).
> 
> A reproducer is available on request.
> 
>  net/vmw_vsock/virtio_transport_common.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> index 1e762a480df4..d659986bb48b 100644
> --- a/net/vmw_vsock/virtio_transport_common.c
> +++ b/net/vmw_vsock/virtio_transport_common.c
> @@ -1107,7 +1107,11 @@ virtio_transport_notify_poll_in(struct vsock_sock *vsk,
>  				size_t target,
>  				bool *data_ready_now)
>  {
> -	*data_ready_now = vsock_stream_has_data(vsk) >= target;
> +	/* A SEQPACKET message is readable only after its EOM packet arrives. */

I'd probably drop this comment.

> +	if (sk_vsock(vsk)->sk_type == SOCK_SEQPACKET)
> +		*data_ready_now = virtio_transport_seqpacket_has_data(vsk) != 0;
> +	else
> +		*data_ready_now = vsock_stream_has_data(vsk) >= target;

This looks good, but I also noticed that vsock_data_ready() is still
using `vsock_stream_has_data() >= sk->sk_rcvlowat`, so won't seqpacket
readers still get woken up on incomplete messages (e.g., in
virtio_transport_recv_connected())?

Maybe we should change vsock_data_ready() too to generally fix seqpacket
rcvlowat?

Best,
Bobby
