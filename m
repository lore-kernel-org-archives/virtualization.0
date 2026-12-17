Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499504;
	b=rplA6E/R6ud/jhAOKXK3nmJ1HlM7wxVcedsxIaU//7+qhNmRZC9DgT+cFmlhNjAtoRNx
	 0q03+1BI4hfxZuvyBrEO0NcZ8h0sMM8IyP6R/hsx6AhZ2OUbhzlpoLNMDm51QQRG7p0YR
	 GfxdVAxrQOhYuCU9ZZgxAm1t4qaCkeP6Uo0Kw9JVWGJBvpgU8bSHMWwnbwdPtXdGeEg2j
	 yaVsrp/Rmuc4OfWDpJ2vV8G0zFRMogBN4o6bu6nCwoyGmnOiZIkajLfAxpqGYor8LbYjH
	 h2PRexr+HRM4Rkouw5LhAmcGfvpn6f0v0kcXl8aUCvBvrLrF/wxBi1GYSTjnJ4K477w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499504;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=A6f0pDbB7V5IpY+PMo1yizA6oHDk/5J6I3VinZK3/xM=;
	b=zRaTq0iz8ZWCLx9khP39XuZTJt71+WHreRDbKDZzqChxvR2/QojfbLGCgxRBZgscH8Gr
	 g5quxCd1g1ZmkZ1UCwhxZ7ztcilus/w9tNs/qIWPEd1jKpxbNSoZnX95Q9Fwgo0NfQyVG
	 byQGJGt3h7RF29ulkjD386pP0T+BILuOzWMIPHxMnlO2baaY0bKJSwCMgVQFoLPf5JLR8
	 aVkFjQL5o6Xn8fBePHpcHoBnXfRQmJVtNBya/JjZzr1XqpyOnCywmEPUmcLZk5ST4QBMN
	 kXUVeSe0xOKB1xQ7Bo5xPEVyRhZcm6OvMuHNwzw0yK1rK7zvaouKIwYYLd9w/2WLTWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V9VF7beF;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F0A9606A331
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 09:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F0A9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V9VF7beF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797499503;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=A6f0pDbB7V5IpY+PMo1yizA6oHDk/5J6I3VinZK3/xM=;
	b=V9VF7beFQL7L9BpoQEG7HEa/5G25ihz46hnaQ4Myzfgqb8FM1sDIoRdxdjXb63FCofGocx
	PJqPbL7q1jjF430DKANO/2vMPOy+A5lsvln32sksrt8UQ+/BclsCfMPOR7H2uPX/Sn6riP
	ASFl5SLu754i4pw2m8cpmIKt2QIhN1o=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-9-m91_xuV9O36E2Cb21Y6VAA-1; Thu, 17 Dec 2026 09:25:01 +0000
X-MC-Unique: m91_xuV9O36E2Cb21Y6VAA-1
X-Mimecast-MFC-AGG-ID: m91_xuV9O36E2Cb21Y6VAA_1797499500
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bca7de6f4dso5348085e9.3
        for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 01:25:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499500; x=1798104300;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A6f0pDbB7V5IpY+PMo1yizA6oHDk/5J6I3VinZK3/xM=;
        b=fXurHGdevVY5ZxAM3zzzOFeaXJJvBf4iQaIBIm9G/fAdnylvgb1D2y9QZUE9hj0xy6
         vVkb/nw8aZo1TrRJCPxNeDZsEp3zErxb4hC2URBaLC6sa9hTxetiGlf2PRubakvyMGLX
         jTrdGdAnQFVUN7ZMjK3JKREwzDkkf89eyhgawZHV1d5w/L3MHyznTqHQO4F76UiUYfqv
         i5GKrqux+jrigvPMOYOvq5hwqL/Y/31tYWa1SvBpeF50rD3Tqr2lz88AnL8Xnrb28c0l
         HqAsHbyPR384x2zA5LOkjD7nnNklSNazDF4NY/YffwAAExvBIom/r4k6lM/hhLly88qF
         z4TQ==
X-Forwarded-Encrypted: i=1; AL+hErEGA2Iu9qeTkHyIpo4Wv+QEn9BDsD2hetKDqnx09JEh8sZiJ+d+Fsys6Okikwn3UXkAyRn/J9Pwhle0x7eDgA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGewOl9NiA7iw5AwLw791zGpJC9DhHeCMAoyfOfZdRY6iPySn9z
	nesDJIYo8krYXQkwMKsE0fKep1LcdEphE1IZlYjmDn0J8Dec+1dW6UJzzGt6hdRosolgJgi6dXM
	UboR3Ysrv/dBIw7vAiUDssZop+x+U1zo6vxpNBYqu9OBfjC8rA8N3li7/bUCXoFxkvGli
X-Gm-Gg: AZFdTZdsXUddGPDZ6mSm20HQrhjstC/PWczV28AKXexwocLGHes0j7+YKF/wa3sxuBX
	bcJd2704pXrPKqbZHcO9YSajfhoSfxmmQQfyUfuRyjRGCp41EIGbG6mDUjBwPLhLVqudwafdLc/
	N9GWR6yEr6SsaOtVLDBOGwoLTNQZH3T+dVNldoHjpFGK+cfvLFkOqs6qlQi+Kgr2NWTcdrJxGk5
	eqokTafCA1Lz0U5ynHe4pqrarrPrwhvL6KmLijDzV/jz2Z2wVAUhuXrBs+Gr5YpHve/OJjw80Gt
	icwMdijq3FX5yjYiHk8CoeaQFQk1MZsomkWZORtkzkglrPPyWhFlpbKOoCgiZc6WmMka3KfHkFF
	Js/+YXPPT6kXbdPlQV8EZ6DSseGsNaX/FNmTwkqbs8v6eSjxviP6O
X-Received: by 2002:a05:600c:5247:b0:4bd:8377:c230 with SMTP id 5b1f17b1804b1-4bd9df451c4mr21313825e9.4.1797499499582;
        Thu, 17 Dec 2026 01:24:59 -0800 (PST)
X-Received: by 2002:a05:600c:5247:b0:4bd:8377:c230 with SMTP id 5b1f17b1804b1-4bd9df451c4mr21313285e9.4.1797499499028;
        Thu, 17 Dec 2026 01:24:59 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348a0basm87028295e9.2.2026.12.17.01.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:24:57 -0800 (PST)
Date: Thu, 17 Dec 2026 04:24:54 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Zhao Gongyi <zhaogongyi@bytedance.com>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] vhost_net: make the XDP batch path drop bad TX
 packets like sendmsg()
Message-ID: <20261217040410-mutt-send-email-mst@kernel.org>
References: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: UH_fEX1T35ors4zgJJ5EE9vidHigHTbI9IcH6aPPaCQ_1797499500
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 08, 2026 at 11:58:38PM -0800, Haishuang Yan wrote:
> With unlimited sndbuf, handle_tx_copy() batches packets as XDP buffers.
> A packet that vhost_net_build_xdp() rejects with -EINVAL or -EFAULT,
> e.g. one with a bad virtio-net header, is then retried forever and the
> TX queue stalls, while on the sendmsg() path tun rejects the same packet
> and vhost drops it.
> 
> Drop it in the batch path too. -ENOMEM still falls back to the single
> packet path.
> 
> Found by code review. Tested with a bad packet followed by a good one on
> /dev/vhost-net: the queue stalled before, both packets complete after.
> 
> Fixes: 0a0be13b8fe2 ("vhost_net: batch submitting XDP buffers to underlayer sockets")


More like dc9c9e72ff3b?

> Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
> v2:
> - Drop patch 1, the oversized frame is now rejected in tun [1].
> - Reword (Michael, Jiaming), add the missing \n (Jiaming), remove the
>   vhost_tx_batch() call before the drop (Sashiko).
> 
> v1: https://lore.kernel.org/netdev/20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com/
> [1] https://lore.kernel.org/netdev/20261208064041.21819-2-zhaogongyi@bytedance.com/
> 
> The issue was found with the help of an AI coding assistant.
> 
>  drivers/vhost/net.c | 9 ++++-----
>  1 file changed, 4 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index 4b325e771645..438a0ef11a75 100644
> --- a/drivers/vhost/net.c
> +++ b/drivers/vhost/net.c
> @@ -824,11 +824,10 @@ static void handle_tx_copy(struct vhost_net *net, struct socket *sock)
>  			err = vhost_net_build_xdp(nvq, &msg.msg_iter);
>  			if (!err) {
>  				goto done;
> -			} else if (unlikely(err != -ENOSPC)) {
> -				vhost_tx_batch(net, nvq, sock, &msg);
> -				vhost_discard_vq_desc(vq, 1, ndesc);
> -				vhost_net_enable_vq(net, vq);
> -				break;
> +			} else if (unlikely(err != -ENOSPC && err != -ENOMEM)) {
> +				/* Bad packet: drop it, as sendmsg() would. */
> +				pr_debug("Fail to build XDP buff: err %d\n", err);
> +				goto done;
>  			}
>  
>  			if (nvq->batched_xdp) {

The only issue is that we have an existing buglet:
sendmsg failures are retried but they increment the
dropped counter in tun.

With this, it will happen more on -ENOMEM.


How to fix that? Probably a sendmsg flag saying "do not increment
on ENOMEM"?




> base-commit: d7125270506fc835861b11c289d2202fea9fc777
> -- 
> 2.43.0
> 
> 
> 
