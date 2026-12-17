Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503530;
	b=PISAezHL1hvE7rEwbnutiQgTwxMe1kMxyoJYZ//3dSqOinEfi9QiptHksaiV1uhYr3dx
	 i81I5CZYPov/ozf/3Smbp59hGFB62KiGGrTtuo9j25047Ef5rZPSGYr3urIadlY7fp7mQ
	 9N29CmRfR/aBLj746y6WRWEH92AG0nhYvenlUtP/1VGPfg5Q/yneCDr5xZZgg7jxCAIme
	 UIajy5Hq7kqII4C8G5svwJN/E1lyiOz5MILtkV0GOpT3SewznjiSSVwOp3IsCHOVy5Iii
	 Tzk+E54iMMDSRblhtbOTot7lVYE85ACQavkieZrxCUygKj+vTLBwfjNxNfQGyfUTt6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GQOMN9EVvhoR4yxTSpzU/hJV7EqMgnWF1Q56wNE6fyM=;
	b=ES2qytgeOkvtoS2r+Jr4Lh+V2xCh1i46Az6IrpNhDxl/sQsrPi9+vMtAKd8Iet+TGJes
	 +t8fe4/Kf2zMELmyRtBqBd932F1WvBb2862/Dp3cFraSrVs7kKw/M3Zwc9/uLtcqXR0Z/
	 9Z6sEp5kwx1NWlpjzq3i9oV1zK8ZoxGppcUkilq3AAHG5YALVMtx9S2YvRnEJG7rDOVmJ
	 bTu/PMvXw0WGW3Okd8PuTtbtEIklupHSHJGwVmk513xknY9P0WahAnSMre/JBsFLQWmbh
	 eavtXR9yAeHEqpwqi7ecmY+tfdfaCasTS0/h1eQCCO+qMbdcWXfXp9O56YOpwqm/vXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MISj3wFt;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEAC4606A32E
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 10:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEAC4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MISj3wFt
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso4476685e9.1
        for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 02:32:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503528; x=1798108328; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GQOMN9EVvhoR4yxTSpzU/hJV7EqMgnWF1Q56wNE6fyM=;
        b=MISj3wFtJmr2kyQ7+hOGgJyjsm/7grWf81sdxoxB8L16F4OHzBX/PeEj/T7adZ+bgY
         oF5l/Gh0QwjkrD3e2xTOWZxPVt9Bt1QL4skESmyXMBtpDowfHUfJ0o7pWuCIdvpZHSzO
         UINVrBsr4Wa6lXbVcyg2CAoMnfOnzR689VRBSd1akc5QktWm9P6D5WDlZBgN81Q4IFIc
         6T13BEescD7+TLNX6ovHkPa7+zSprn6nOaZQ6W5pFxXp0ZAWbvaOsiB3v/dUpM402T8m
         Uela9Z1D7/Onk+4KnHLX+d8nZv9ISAm2oIElJbqvnuDVUnQY7X/aum6tDMEX4XDZX0/A
         6d6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503528; x=1798108328;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GQOMN9EVvhoR4yxTSpzU/hJV7EqMgnWF1Q56wNE6fyM=;
        b=Jy9tbbQ3iGYcLLvzqfnlTjLq9LnrS8lzUuQ1LHOPG2uYrEmL7eif5VH71+GRNyUL5l
         rOVuHzTD7+1KxomV1ktkTtxZxh/Wj2es1cfFHHkib4AILoP7AVDeLS01hUWeRjTc+y2R
         xrsOPd8Xbaw3qgFebHp2EZ2JFQc/jxE1FgD4KKb1gY5pMZQa6z4J4QzemWwOkQi8Y4Bq
         DWsRiBZ+bhtPiDvpz6c3pDS8gBMffASa6apNL6him6I2mZ/1l2ZSxWfuKmLJcU1HeBdo
         QCeipcr2Ys+x5/vdpxA9U+WiGXIx3Nqzcp00Ef8bPLdwWegaCRkfyWAFQ/zrdD7XKMah
         U75Q==
X-Forwarded-Encrypted: i=1; AL+hErHrYoQn//NsJDs0ikgO2Whz3gX73rVOmvuwtDQJ0Agq4siXgPJ6OM99fkJbb8WyhrL16EbDKKtgReX7FC0Cfw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG/Fj5GUrBHuG99T31ggOFcwpwW6ZrUHaLCyhepcJQUjIY2sEJ0
	Mfs16ngvFDTuASHxoM6VmgniYnkOzb762kl7fTme90q7Tz9x9z/O0CvD
X-Gm-Gg: AZFdTZfJBECUtUFAxjVtCuA9VnuLfxtWc9k/6FQw385mIyCsfmyHOFWt+iSgAiipPY3
	xYI1xzWN5qKofAYq2E7ZpL9dNhN0ZVHwwyB1bEgM/+xhdh+sUwwa0NwUXyx1SbMBIdrdEdajDtM
	YJhtF7iFzZ+ETegqGHhcOhEekjep9G8DdvnDV1LA73FlZLnZCzK7gQ9JXB7x3YGIQdIDP5da1Xj
	hELOfDMXgzpQDmO1eFMgzFyg/K07au8AY/0V7n0dk5dNflEKzO31+q6oYnHI6iV/dFpQ6QLdA7g
	wxV37ZxCUKXFRwgC4xGxdAzxJDpIBnN44vX8l5RbD5yMkOLLy6/fFgsaVCVsDQz8/rCo4304qNR
	eHQBt7WdPTC8R6MdljX8Gu5i3tAAtFIganPxtJeMRbWgiTmWQo4w1bQsook/UOtx6AkNsVa9ztD
	ZWned1ggFnlItTBwvteZT+ShtsI96KF407SOs0rQDzbIM7AGUt1D3bnvu6Nm7O2KGmuqPc0UTZl
	O4HmFai8rX5nOgWzu3vMKD0TV+jU/TdXnQD6IDWLs5HnRz+giolga4pbIJAW3fu1Odgkfst4X0F
	3IHlbNoi3w+qfW4gT5s0qLKvdbLF8sLHpIWDTd77Tqz0Bk+ePT3L0J/0q6Lz5jWZek5BWZTCt1c
	chPzbRdapVjFkSZo1tFkHmlP0ifbaETIh
X-Received: by 2002:a05:600c:698d:b0:4bd:812a:56e with SMTP id 5b1f17b1804b1-4bd9e069888mr22206545e9.4.1797503527930;
        Thu, 17 Dec 2026 02:32:07 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7ec72sm255897575e9.2.2026.12.17.02.32.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:32:07 -0800 (PST)
Date: Thu, 17 Dec 2026 10:32:06 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang
 <jasowangio@gmail.com>, Eugenio =?UTF-8?B?UMOpcmV6?= <eperezma@redhat.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Jiaming Fan
 <fan.jiaming@hotmail.com>, Willem de Bruijn <willemb@google.com>, Yunjian
 Wang <wangyunjian@huawei.com>, Zhao Gongyi <zhaogongyi@bytedance.com>,
 kvm@vger.kernel.org, virtualization@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] vhost_net: make the XDP batch path drop bad TX
 packets like sendmsg()
Message-ID: <20261217103206.556b7e76@pumpkin>
In-Reply-To: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
References: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue,  8 Dec 2026 23:58:38 -0800
Haishuang Yan <yanhaishuang@cmss.chinamobile.com> wrote:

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

There is no point using unlikely() there.
Not only is it already an error path but the compiler can't actually generate
a 'fall through' path for the 'likely' case.
A 'likely' on the !err check higher up would make sense.

David

> +				/* Bad packet: drop it, as sendmsg() would. */
> +				pr_debug("Fail to build XDP buff: err %d\n", err);
> +				goto done;
>  			}
>  
>  			if (nvq->batched_xdp) {
> 
> base-commit: d7125270506fc835861b11c289d2202fea9fc777

