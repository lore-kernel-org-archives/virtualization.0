Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797132582;
	b=YFHuGCJtY2ip2UQ09GXAlIOqvV7iHgLhR6TeQA42tOTaSCsuZszNb5nlMIv8pNSV9XkV
	 nTcAvMsKA8xlvQ5xfdFbnnTQErsxYw556leP7F6tgshTSMuiWV0RVxO9FDTaMztcztpsG
	 pAY9kGkXfDxqJ/0dcW/DOUnUSsh/98rHhSwu+FQm5lvDI8/Jnc9JEwK3FRvcD2WmoXdAe
	 OtUok/4TS+6IskmhZeA5Gy8xTrD2aNfEYb33lNn9SBtNEHeVhgEKzKSFQzuD67WkGdW1d
	 SolnBTEL0LqZIdI05i6jDqvjFZzlo6ywRxZKh04rXCj8gnN1R1O97oZPBTM1y5d5/1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797132582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sOBxrhjHtm4zcuyorrbf11ohNpuFOHc48zK4F+pVT/g=;
	b=PgQpl3nj+BAPWC1soSTMQilNpDlwxFbXlp//bFfIxhSerUiVfLuGCWkaKXSSWQPrE/Dl
	 n40NSwgI/7aSItpsxOqJtITkxcCjOin8sOKt8Wv41yFrOO+MW/tZLPOlw9Be5SQCyCXcT
	 nhfZXVmgkid9r7cTmRQx/WgIy465y1yW7EDSpqvSNj++6tiN3pJElntW1M3oXMnrcvutd
	 H0nKpKuEGWT1cqtPBDWYW75ufr7Cty+AeQ2FpH3wStr5npUHawXZDftA2cuINGjzGO1hb
	 fNt7pbJqpIev0Si5ihNE9wTdq3SJxBR/EPInA9ldfaqFXJxrV03dn2Bdf84W7Vq5G7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mxRZSF/6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EECF5606A329
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 03:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EECF5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxRZSF/6
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso2101999d50.2
        for <virtualization@lists.linux.dev>; Sat, 12 Dec 2026 19:29:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797132580; cv=none;
        d=google.com; s=arc-20260327;
        b=KFl2pXBnyoW8N+RTKkNlg61ZhBRLYkq7BlPyfmioUYyp3Y6IDXIpZkq+KRcIoXYAqY
         pEzoqFs+I9ph4YRvCCsc2MHx84pe3aWnASqynvu96TZstuKmuq9FAUZD2VQewrUc1taI
         nrM/eAEQuwCBBYdzVBHekbFBw7IdDezHFMKN6Kwo7UQjZaugKx7QuE7nUX6N3jCCPuoQ
         ZbEkPUz3EU/4GXL2EmKUTUd79fnLxoAD2RYTYgv7kHDs77jLRYkjfP2d0jh7hIw1QGF2
         RR7XCQZk9bj5koami350jdxYK4XX+nl6gH5sO8dn8Z/by/Lu6u90CAT06L/2SdTDBluR
         KUjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sOBxrhjHtm4zcuyorrbf11ohNpuFOHc48zK4F+pVT/g=;
        fh=tqBp7ME1x5I5aSHXR1YMio6Hy9HZWABnELB5x75SmZs=;
        b=WwJXOZMqJLToD5SjIJAyAmUoCoH5/mbUMnT+inoQHPFoFBt3MjRLLCtcj2yfIlR3g4
         KyyEC/fobMygOWloEP3+po6Y99MmZltKjWbl5w1tp23W5W2Nl+HWbzp2gih8wU0QeAjS
         mSVaIptoyGxVIy6+7LDgmxJVFl2/ULGAZQee7CpldZIQO6NQCZeNCpsB+E9p57aKs3S6
         FVwemSKyVL9OlDDgeiY1eQxpFhyBTJ+CtujW8GwdDv7J/qx+ul9UONCnP9mDGODsb+Cd
         jVs2d1EsWkK4BmUYdTxRNruHrfcSc3rMmC8iAGSdjIB7MjYn897MdJCBpF39q2AosbwQ
         b+0A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797132580; x=1797737380; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sOBxrhjHtm4zcuyorrbf11ohNpuFOHc48zK4F+pVT/g=;
        b=mxRZSF/6Y0zbTSeqS83skNT2g7oSKObDmI8Vy4xVjGQFN5yRTOY3/llyq9Pw+qTtth
         vHDK0x+xRWVEgi/21WyJP2XgKr5EaHwYdmPwvgk8RnNQW/wf1Twq1ED8AJBA2+17vr0b
         plKeUWaLZtzbJXBiTUddiR87/LnIWDPj7cht94VXx86gLDrhfO9dmjU8V2zcNOmiW+/v
         vIkF+fjGhd/PjQYLbIj6hjhreHJ4lKWGp2zKXqjGcKz5tj0RQOwHKTOhieMppDuaUSS2
         /E4QG75kw12oL/TznJVKYdqgnHcpdF3JK9TqRm8yKS3Tv4DGyBz9VXXlZ8b2ZW86LV+q
         sWWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797132580; x=1797737380;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sOBxrhjHtm4zcuyorrbf11ohNpuFOHc48zK4F+pVT/g=;
        b=NACZDphD4GrCH9Wf+j12usLz8PZhNGU+b9KXEgpOguWRm/zenJWPaxCN3mqSdSJFVc
         AhVbnADOGg8Jj4W+LpQ1eT67l6B4jAiypaspSpNRlOnDCW+0BwDHAw02R4/5fYlr1JH8
         plECeDfIM8aPgD/ULMv4OTep/fKtMIbiNl+QX70Iur7ncAtSTcemFoup8m5VLVd7Sc0o
         J7AbqtK1dGv6OXgRNUN+/Uq6NpKeCCdC3BJ7Legf2Skr95hCP6bMsAxenbqqHWm4x7GK
         FYRL4Hra4/AW3btJoZ7tgLxHfHK74Sz6nd1DqVk9Bg26rBrZXviaVbKBx85xH4XNFTIV
         z+4A==
X-Forwarded-Encrypted: i=1; AL+hErGbt71fp8tcD+7q3eNYOMMUxN2v0JOF0k96sNc/mMDhhHrsoyjKTJPTbpjwcoI7wim+iHhd5sO2dqp55zkPsw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEcSVGlZsOc/fi4yLufgVGkrNHLdRlgm0VDqRbwgskK0zj5wTBW
	2ahIkYlhLqScuTIeEX748K2rWT8B5/wzXqbZGFjbiydYr+j4xfX7c8hjg6k63m3CMkMXY6SIFuG
	P3E97hVigiFg9P7+r+nVXOYPwaUEW0Hk=
X-Gm-Gg: AZFdTZd6BHYPrjqUmOV/NQWBFYtKU1CbBhQLOszPtFnu6LR2T6oXBqE9bNbrpC2FRWl
	gLEmoDUPHuhVE/a0e/XOov2lbwLOL2h2MkiQfe7wnrvoFgyCY889D7i7TNfL9YDmA/vbedYaGBf
	vfeHvESphhsjrIq6YIYIRTlwVR1UNJN5Kx57xjXkN7ngLs7YVJC7y679mtMe9etVlJwCXvnDoag
	/Ejyuz3Gz/HcAV2/MYGFv2ajnaoAJIxFjzYLonb5H7KfhYp+iliet4psivWy5MEsIoBhGm2I3yr
	EH45ippONglsH5j7cA9yrg4iz+yiW/fldLndhOOrDgGzTvV8yLy7dQXflxwhJxnIT84SsL9YEzZ
	WDy5qQzEpakCqYV2/MmJi8WWqIB3H4h7NOYQ0EDWgZwCwvNIm+zvTwX88efOM49RlHeM7/3ie3I
	SF8/oQR2ASOF+Nh4pN4AwnnydSUswyMYvaRtPoLtJo2yy9A1aVkzx/zadh3cFZH8rTSSqLI//0x
	pxlVAFj
X-Received: by 2002:a05:690e:140e:b0:67e:58f:5736 with SMTP id
 956f58d0204a3-68067df6275mr625603d50.77.1797132579752; Sat, 12 Dec 2026
 19:29:39 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261213-vsock-l2-v2-0-90822a0ee463@gmail.com>
In-Reply-To: <20261213-vsock-l2-v2-0-90822a0ee463@gmail.com>
From: JonathanBT <thamrinjonathan@gmail.com>
Date: Sun, 13 Dec 2026 10:29:27 +0700
X-Gm-Features: Aa3M54rMkTl15PF6tMVxN9VgASQOvot11SkvY0cBPi9xocdhoSnoJCQtMl2U6es
Message-ID: <CANdk078P_30OFkrU37_E5Jy7YO-JGzN-RMofR168cWU5smv=fg@mail.gmail.com>
Subject: Re: [PATCH net v2 0/2] vsock: account queued skbs to a memory cgroup
To: thamrinjonathan@gmail.com
Cc: Stefan Hajnoczi <stefanha@redhat.com>, Stefano Garzarella <sgarzare@redhat.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev, 
	kvm@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Self-NAK for 2/2: a guest can send OP_RW packets with len 0, which
still get queued on the host socket, so charging only skbs with
payload leaves them uncharged. v3 will charge by op (all OP_RW,
control packets not charged) for both patches. I'll send it after
the 24h window.

On Sun, 13 Dec 2026 at 10:06, Jonathan Bastari Thamrin via B4 Relay
<devnull+thamrinjonathan.gmail.com@kernel.org> wrote:
>
> vsock skbs built by the virtio transports and by vhost are allocated
> with GFP_KERNEL, so data queued on a socket whose reader isn't reading
> is not accounted to any memory cgroup. A socket's buffer can be raised
> to 4 GiB - 1 without privilege, so a task can hold far more memory than
> its memory.max allows.
>
> Patch 1 accounts skbs built by virtio_transport_alloc_skb() to the
> sending task's memcg. Patch 2, following Bobby's review of v1, does the
> same for the skbs vhost_vsock_alloc_skb() builds for guest to host
> traffic, which charges them to the vhost device owner, normally the
> VMM. Both only charge skbs that carry payload, so control packets
> (credit update, shutdown, reset, response) never fail because a memcg
> is full. Charging the receiving socket's memcg instead would need
> sk_memcg support in vsock, so I left that as future work.
>
> This was found with the help of Claude Code while reviewing the vsock
> buffer size and credit handling, and confirmed with a reproducer on
> v6.12.121 (KASAN build). The code is unchanged in current net.
>
> Testing on net (7da4f133091d), KASAN build (v1 of patch 1 was also
> tested on v6.12.121):
> - patch 1: the loopback reproducer is stopped by the memcg OOM killer
>   at memory.max, and memory.current follows the queued data
> - patch 2: a test program that drives /dev/vhost-vsock as the guest
>   shows the same before the patch and is stopped by the memcg OOM
>   killer at memory.max after it
> - tools/testing/vsock/vsock_test over loopback on net with both
>   patches: 44/44 (test 33 only prints a G2H transport notice), no
>   KASAN or WARN
> - checkpatch.pl --strict is clean
>
> The reproducers are available. I'm sending them to the vsock
> maintainers privately.
>
> Not covered: rx buffers the virtio guest driver posts from its refill
> worker, where there is no task to charge. Also not covered:
> virtio_transport_collapse_rx_queue() copies queued data into new skbs
> allocated with GFP_KERNEL. The uncharged part is bounded by what stays
> charged in the queue, so it is an undercount rather than a way around
> the limit. I left it for a follow-up.
>
> An alternative fix would be to cap SO_VM_SOCKETS_BUFFER_SIZE and
> SO_VM_SOCKETS_BUFFER_MAX_SIZE for callers without CAP_NET_ADMIN. That
> could break users who raise vsock buffers for throughput, so I went
> with accounting, but I can switch if you prefer the cap.
>
> Signed-off-by: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
> ---
> Changes in v2:
> - Add patch 2, accounting vhost guest to host skbs (Bobby)
> - Only charge skbs that carry payload, so control packets can't fail
>   at the memcg limit (Sashiko)
> - Link to v1: https://lore.kernel.org/r/20261211-vsock-l2-v1-1-762f8b0382=
16@gmail.com
>
> ---
> Jonathan Bastari Thamrin (2):
>       vsock/virtio: account TX skbs to the sender=E2=80=99s memcg
>       vhost/vsock: account guest TX skbs to the device owner's memcg
>
>  drivers/vhost/vsock.c                   | 7 +++++--
>  net/vmw_vsock/virtio_transport_common.c | 6 +++++-
>  2 files changed, 10 insertions(+), 3 deletions(-)
> ---
> base-commit: 7da4f133091d83bfe59d83ba2f82a313e3713bfd
> change-id: 20261211-vsock-l2-c062f141cc3e
>
> Best regards,
> --
> Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
>
>
