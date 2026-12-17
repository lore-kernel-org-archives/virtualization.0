Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468276;
	b=Es5hNACv4n2ZdyNEvigaeRgGc2j2PgyHv2XO8d+3Cw/jYpBoqbuBt0H2n3WsUDgfZHfX
	 PTweKsY25l3tlCE1Ia0+AX/bo3KVvrTfklmDva0p+xEbAR+A+zy4oXaMAvO2jaT5XqK4l
	 Z2QGyb9uSoI8XLaexaTQKXfy0ECMyaIW4Aic3nsQSvpts5GynbTvtiR/H58BuH5C8Hmiw
	 PE8HII8SN/7/z1YcsXnXXHIzE+/+2JoEhsQgVY0iW0hxYku0DYtwg8iXlJt1EtL/fnmSV
	 GsgzbfFn+uV0VGc3NbuQnf3pbYpOVeTCx/z9KkMKvdOw04YkNeDJ7FK4BxYZVFkObQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=0/uzDuUHu0dKPW8wHijNt2r8uuhdcHm2xZG+qO6TyB8=;
	b=Fpu7Ck8NfklzEJjYXk4oySBNRm3CS2xUYFF0c30hXecjtlGpiFvSoAIfSnJFpGqTnBp8
	 2uXh7lmYbbocqO6xu3FJRGa49AfZp3+FX3JwYvRzzHIfmz0Q1vPFFhT1bupzDV6UgIVaW
	 6zC9bQos4S1dOLJiTJ54FA5BKOGgJ508qOy8vNMzjb4ikgBYEpAha+5oabpbUZ99mNuzG
	 3YsSGKqXNtrwrQuGFKzYXeDj8dRqMBjzxkvaGAYQfIJ9uugh5Ff+0dyAtRhLpss9mOUJT
	 oSZ/GpRAx4Fekfut3qpSX1JBvWtCAZQFid7/EJIS7SZ4ut4bdFPrUel2CfX9u/XPLYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I5swj49j;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2DF606A322
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 00:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F2DF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I5swj49j
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94c92342b0dso37292685a.2
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 16:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797468274; x=1798073074; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0/uzDuUHu0dKPW8wHijNt2r8uuhdcHm2xZG+qO6TyB8=;
        b=I5swj49jmt+ffZrHkSyNCscFN3JIpEBUf4cXb4KxvHtz8ByrjUIpLc1+7l9WUF4Lmb
         VLTx/jULVl4SVjlKUA87oQ1VMa4SCU0hC2wTSTufmTOI71fCARyDB3Bc/sq1/YJV82KP
         j3muMDhV5x0w9HTDu9QVbhglYC1nODIvVnuDqz0ZlAa2RZ/z8/dkYRNcTnPXvvpietLe
         iGYU7sbCexNUo4tbY1uyIDvs1YvvBxNG2cVewqWvhIW6hyMSM1Zq8WViPys8iPdTJ8iG
         weh3VxRe+bHqvMn7T0LxGu6NI9TlP46YFYn47kjA89Ag9WP5tXyPXJx8gCCR195pT27r
         utfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797468274; x=1798073074;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/uzDuUHu0dKPW8wHijNt2r8uuhdcHm2xZG+qO6TyB8=;
        b=GvCzj2pshDyYo8ATUVIQWTebVP52x2F5JF2Cj5bWV66OPfVEG3OCyDTjH/0fP7YUk8
         k1/NZByNLs7T6vtyo4woAb+gPlvpdlLsaNp6jy3eFvSZglu47itH9S/wsg+4Ffa3vFpI
         V0tt4oFF+xr+9m59pG3U3BHbJY1uuLhymzYJBHdrk/k50PNF1iFfZaYtmdgI00zg6M38
         qU6m+MUMKw6ggKWfN9QJAgQDoDcVMysia6rDMbN9PWXspGTirXzwPX6cbROaWukk+u/o
         RKoTbraK7qZcjDqHb0FRv3BtGEQRh54cW2dNS8Xzfg3kOHdfTqXuSR1oOVdbF96pY6eR
         yKtg==
X-Forwarded-Encrypted: i=1; AL+hErEv3CZapi0jhTKHnolVVFPwsYyJeyBeZaCLRzHujS7vhKASksMIWRhNOR53oHfMa0d2JQeAloZcfASw6jrzVw==@lists.linux.dev
X-Gm-Message-State: AB4q+uF+PRE2k+SmgXrd11BQ0JAbzv/LdFeWJ/FKsi1WSuRUEBdgzfbV
	kZlTC8UtcptWUGbtodZ+NDYdlM+dtLyDGpB/MTxiB86Gy0ArdQrZc+MKgaNHa+Uv/JQbBsF0vJN
	lwFFG7xi4Aw==
X-Received: from qkak3-n1.prod.google.com ([2002:a05:620a:a0c3:10b0:94b:8f6:1555])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:5394:10b0:94a:ea8e:5379
 with SMTP id af79cd13be357-94f12f888f0mr8009385a.81.1797468274115; Wed, 16
 Dec 2026 16:44:34 -0800 (PST)
Date: Wed, 16 Dec 2026 19:44:33 -0500
In-Reply-To: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
Message-ID: <willemb.1b75332dc151b@google.com>
Subject: Re: [PATCH net v2] vhost_net: make the XDP batch path drop bad TX
 packets like sendmsg()
From: Willem de Bruijn <willemb@google.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>, 
	"=?UTF-8?B?RXVnZW5pbyBQw6lyZXo=?=" <eperezma@redhat.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Jiaming Fan <fan.jiaming@hotmail.com>, 
	Willem de Bruijn <willemb@google.com>, Yunjian Wang <wangyunjian@huawei.com>, 
	Zhao Gongyi <zhaogongyi@bytedance.com>, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Haishuang Yan wrote:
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

Michael (mst): opinion on v2?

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
> 
> base-commit: d7125270506fc835861b11c289d2202fea9fc777
> -- 
> 2.43.0
> 
> 
> 


