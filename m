Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376816;
	b=AkPWZmnSO/nc3htQwbpDZ0RWPaBU8/0qbJcCZydC4+2RQ2HY08kzfXgHcMCVIfSCbVtt
	 h8uBNZ0+05Ez3xCVD6jQPWKrSSmwFsurq5cdDq+xzo3a5c7w9TRQYfSdrPrE7BtZtpgQn
	 AH5Xx1JtEt6x1HDKFissLwsLnoqBiqqhiF+MVKs0lmrCfN60ZjWJM3a2h9lqTHXsyOo78
	 QunfghFZdplM2GO0Fa11UZwGURRKahZYwM5Lhg5h8wP7+rSJ11cHC84O2wYQj0n+ye2tQ
	 O2MhWPS5E5nizJlMAHTFMtRzNN+5lJfU9zfXICkhFMAnXSryuwVK9/md8+BYUoLAuRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376816;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=GfPKEdzAVTSZ2pQ2PDVBdCuElRk6a4U4F8l5jiDYtd4=;
	b=LaMGZ5rpKYsZO9CgkrHtcAMJ94Yj32jZXEoOkrZ743dj5ZZfjnZcadnWzqSA3jsKq6TX
	 Pzm/BSZbMsaFtcTD3cnBFxGpSGNmrR9y7N2FZJ5AEvbYaDjXwZcBUp58QJ2bgwFUsVPF8
	 4gbxBxT9jyAKsXOxyplRDosmXiLPqIUC72gZGjt90fWcuBrmJecWboOyF4F4cdMkNXqJX
	 lRj2SIOF+/PKh7rLjQXAjt7UHW/vBegfgbPlPjLC0vFgRXdSCvkP/n09JXxTxOOMyHY9C
	 2ZyASBx+wDQLVMAyEOPDiDJwz3lE92gLhRAiDd4W3/lFza/Es0Vi1emPCuEbGaaw/Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=NyZho+Gk;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F43606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 23:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F43606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=NyZho+Gk
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BFLFwKJ1553849;
	Tue, 15 Dec 2026 15:20:10 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=GfPKEdzAVTS
	Z2pQ2PDVBdCuElRk6a4U4F8l5jiDYtd4=; b=NyZho+GkREYsXaSOgvrjAzEUD2m
	0h86cWcVFaTAZXFRXeGBJP0DDEY5kaPEaJeEdEJ4ppiEqlKSa9j97/RO+WflC67g
	W08OMZVsBHnud7Ohj8zdmr13gYQMNjiuw4hXgcz+YGNlJ1eJCb9luVjaqNvZ3/bP
	JLQZ6pp5YkPCDe9676kCdMUuRB+Ki/to80h8OGAcg6AF3xZEt3Lrrbv456uJWC4m
	+WGiAH3ZI0fvmlrWF59Q9s/rXuj5oZkxct4u2ZSft/TAe5vqHZFlyX4D9mGnj0b1
	bIFPMT7vnMa3pn4nVVUePWWGPJDFrBC5ncmG0UIGdF16BMWOGL1U6BHDn7A==
Received: from mail.thefacebook.com ([163.114.134.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jk44t5980-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Tue, 15 Dec 2026 15:20:10 -0800 (PST)
Received: from localhost (2620:10d:c085:208::f) by mail.thefacebook.com
 (2620:10d:c08b:78::c78f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Tue, 15 Dec
 2026 23:20:09 +0000
Date: Tue, 15 Dec 2026 15:20:08 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: Michal Luczaj <mhal@rbox.co>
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
	<mst@redhat.com>, Shuah Khan <shuah@kernel.org>,
        <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>,
        <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH net 1/4] vsock: allow SEQPACKET for local-mode same-ns
 loopback
Message-ID: <ayHLKFgvK9Ibhh8v@devvm29614.prn0.facebook.com>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
 <20261215-vsock-ns-loopback-seqpack-v1-1-c9a98e4aeb34@rbox.co>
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
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-1-c9a98e4aeb34@rbox.co>
X-Proofpoint-GUID: Qt4YE6kvUCEVo7_zpH2HKC3n-jOCVlnF
X-Authority-Analysis: v=2.4 cv=F/TC5ahN c=1 sm=1 tr=0 ts=6b21cb2a cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22 a=VabnemYjAAAA:8
 a=Eecg3RVMHG1F_sEf8XsA:9 a=CjuIK1q_8ugA:10 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MiBTYWx0ZWRfX+jId0FpSAbLP
 0nx1QA15xylnT0uEwzyOj7ByXU+35Wg1RYch5zwhEb5GiuP0xQfHPjtX2bD8Jg38OdHnM0MdgFC
 oYOwlTF6QWHadLvrxwoFCM0xT7VIlvfvCfDIW92rEULo3Ycsvrdqxe1nYP+OAdUXjaaUdxn37ye
 17OcdoXyv6NuHfarYXBfQxMvXyX6L4+iUKUCgDSlVt3ffXl5uorvDLsfNUPGQBxiOncTbpFMvJY
 Usb4pCfC1knK7zq+dMDlNfZGokKfLtO4nTEWVvtJmhDFZjlEfJcsmkLP0/1t4qECnl9oPsjyB3v
 xvuZT0CJtoeSudmj9M6gWER1G4hQFx1TAQa1q9welYQj96ERe0CqscTSHy6VK/k5IaVULLUA/q4
 RRr58yAIt2+3FnS/DeNRSIKCnPw555iYuuZOUDFH3rKurTek+jMC4IvWGFc8WRN8jx0pjLLm5sg
 9wJjYiyqqaBDPR07J4Q==
X-Proofpoint-ORIG-GUID: Qt4YE6kvUCEVo7_zpH2HKC3n-jOCVlnF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MiBTYWx0ZWRfX2Qo8Bt/VUOTw
 B74T648zczXqnIkS5qWcin6f89iUSiNKQZASR7lvD2JQIGhC79vD2AXixMlIe+LWs0ccbQVqxd3
 GvSFQR2zY+xfGSkXsNYRok531m4howA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01

On Tue, Dec 15, 2026 at 04:58:48PM +0100, Michal Luczaj wrote:
> Since virtio transports ns support was added, SEQPACKET socks (unlike
> STREAM ones) have only been allowed in global mode; local-mode same-ns case
> was broken. Flip the enable switch for SEQPACKET. The actual ns-to-ns
> validity is checked in vsock_net_check_mode().
> 
> Fixes: a69686327e42 ("vsock: add netns support to virtio transports")
> Suggested-by: Bobby Eshleman <bobbyeshleman@meta.com>
> Signed-off-by: Michal Luczaj <mhal@rbox.co>
> ---
>  net/vmw_vsock/vsock_loopback.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/net/vmw_vsock/vsock_loopback.c b/net/vmw_vsock/vsock_loopback.c
> index 8068d1b6e851..f66dcfd6a313 100644
> --- a/net/vmw_vsock/vsock_loopback.c
> +++ b/net/vmw_vsock/vsock_loopback.c
> @@ -117,7 +117,7 @@ static struct virtio_transport loopback_transport = {
>  static bool
>  vsock_loopback_seqpacket_allow(struct vsock_sock *vsk, u32 remote_cid)
>  {
> -	return vsock_net_mode_global(vsk);
> +	return true;
>  }
>  
>  static void vsock_loopback_work(struct work_struct *work)
> 
> -- 
> 2.56.1
> 

Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
