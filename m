Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452929;
	b=xdOfYcjlNIyWStx7NfQIgHLDvI5JCPORAFhLUf0c5OEmPZhmul/P3D/aKsBlJbZrBLc9
	 Ut/F393uxKHvqowjfnjQD5qNRVDfmPMDgwkYWoFvIq6nfNi7asueB0pBrmbJ8CiC/zWZ0
	 JUjyiH6nN7/JvJKvqptckNFNxOi9vyAJjPJXqSLajo7eV3D14MbGhMfSRuRpBGsy2fxKB
	 JzMnfxqmOccWBnGVQJ2/BWxdvZtxRbTCBdJUxwvsEiBLpDHTgrVR/e+dU0t0gOQ17ZuRD
	 APXQam7+zWziMgIk6fqS2HWs3onQRpcAyw6SM3ACkSD0kUtvVyb4hcC9QtF7XCxrA7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452929;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=Lq1/6x2V/5g8c1XGq9QumZPqTuDqqyfODy/utTVUR8w=;
	b=oKSYibl7EYKtjBZd+cB3F15YQz70rLsjWDyZnqTT3GjriSJB9xJj8PDC3l8fyKx0MvMq
	 N2TD5IOGO/7wk7anZdhobC12GQFdr8uUz19DQbm34b9o7m0TYPjWd8lIwGT0XCL2RmFNW
	 dBDRO9F3O8bM+hp2K5/duWNrrtrJhwVm+9kf9g8PTTlWcNym1XeEFq0G6+zCEUxo/rPS3
	 IuYf6J6HGsGRD+Rbqnm+qWuHe0B5MlZalHigjs8qwy2hJ0xNdfGvK6mRYEDtPr/PpUyiP
	 XdbWzQ0M53RThEbPcyaRHpJDZg1WsYk7fc9Zek9usFE1N4kNtquOK5iGvGA/x0/DjAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AM2GitTX;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E10E606A682
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 10:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E10E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AM2GitTX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798452927;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Lq1/6x2V/5g8c1XGq9QumZPqTuDqqyfODy/utTVUR8w=;
	b=AM2GitTX4JT2Au6JlyDZKqtFXyNVlTkw3eF1h2+P7Rgt0MPZyW/5k2AFIZ2HxdPy4bGxzA
	jyNOLblVqb7ZYy1kOXkn0+Qtkz8L02+scXCr+XohI8T8+ergAC37yS5H0+6LP5wSBdV/+4
	OGVv4jfYndIK9rOonN7ubylZo66l2d0=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-194-D547yAjuMyW0zl71lundcw-1; Mon, 28 Dec 2026 10:15:25 +0000
X-MC-Unique: D547yAjuMyW0zl71lundcw-1
X-Mimecast-MFC-AGG-ID: D547yAjuMyW0zl71lundcw_1798452924
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bd82aa052aso42024905e9.3
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 02:15:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798452924; x=1799057724;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lq1/6x2V/5g8c1XGq9QumZPqTuDqqyfODy/utTVUR8w=;
        b=sW5HpNgRLK5iPDeulheKMQGFHQeGLJMAX9Xb5mk4iysteQKy2Np3T/5qhIBcHeYJPd
         3eApMh4sX20XB8VfxQ2e7qZ/TPNZ8VmZuhkfH/LY5noyBN4/jEJgv/lHFg7uMnM+b53+
         jMx8Boxo6nI68Jj4KauS2tB9qT1YE/45oJuWkN1KSWTDE5/y1oSCkvp5MynbDSlu4cMy
         zucXTGdCI2r1quWF9bz6uZPjrUym0MRqM6BWvmBXg5zU68VEiU+lneQxEs7r7EwFuigG
         fsXYXjI0oCFSK57Kr7ZA78IS3Kar0QV4XaXo62SwvzloD88XgGMuZuGtEs3a4ooV1KlA
         WJLQ==
X-Forwarded-Encrypted: i=1; AL+hErEpxC1DKTdJ1xoWHP/YVcWUBIqMLTTgvjOyokCl6fSqeG8iZvPh2bFL+vbl5v66doldnMXBCGsbQ2/bOy7RFQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF+n+J+IvOzpgASZ0tA+4BiFZv4vSdntFV28QVaIAChAll0V7MH
	9wfl5xf30/I5EdTyo7IXwoR9I0AHHV4Vl29eYD1+EXzUajezcxlyG9jBErU/XS1ly55+4hAlobv
	5K8s3dspE/7r00MREmSRlC81TF8Mkse6J5HmYxBcgXI8N/XQii58nngBc4YdNTrqH/KrV
X-Gm-Gg: AZFdTZeVlYTZLzZvNQzRAi1SEhBKaKaMVVkRITdQyAt90fzEX6XDmrx+4hm0EsHudCN
	DtkVk+/rY4uKGi8lJDYFtvS9AXwkvJqw1GqJwdjiWHyyYT6W+KSdtQTSvSCa6HQIElWLlcUuSOG
	Pr1YNGBRHq1CBoIiU6zDfkvJ7ve27Z4eohzw/y6l/TrU6qux0d1cjPu5IRMo4HYHY8NbS74g1d5
	N2CrBHndvuwWsvCnYBhXdjYxpOX79rmBgfUdag5OFCb5DGPF63d6M6L8MjHLvbYGISnbcvf9s03
	Hmr4ETLIJ6lGKoBtcqyePGvPga1ewjl4IrHUtA3eb32Yh3yW6kbonlCQypSoD238a+Q4HyZtT6p
	wd3Q0DHDes4APBPtaKVuhQziCROB93NwyQ+XyV6Cl1/xiikRhNF3qew==
X-Received: by 2002:a05:600d:82c5:b0:4bd:d328:8371 with SMTP id 5b1f17b1804b1-4bdd328864fmr272586245e9.9.1798452924217;
        Mon, 28 Dec 2026 02:15:24 -0800 (PST)
X-Received: by 2002:a05:600d:82c5:b0:4bd:d328:8371 with SMTP id 5b1f17b1804b1-4bdd328864fmr272585775e9.9.1798452923555;
        Mon, 28 Dec 2026 02:15:23 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm747141455e9.13.2026.12.28.02.15.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:15:22 -0800 (PST)
Date: Mon, 28 Dec 2026 05:15:19 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Guikun Yang <yangguikun19@qq.com>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] vhost/net: initialize the whole negotiated RX vnet header
Message-ID: <20261228051338-mutt-send-email-mst@kernel.org>
References: <tencent_803981983647D9F9444561A4227F138C600A@qq.com>
 <20261023080824-mutt-send-email-mst@kernel.org>
 <20261024101101.71420-vhost-yangguikun19@qq.com>
 <20261024150815.36216-vhost-yangguikun19@qq.com>
 <tencent_4528029FEDA8E7D49AEFE291032742538F07@qq.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <tencent_4528029FEDA8E7D49AEFE291032742538F07@qq.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: FYqyyvgWvxJXVm94w_3A2QnydDxOaAc8Y0eSsnFJuOE_1798452924
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Oct 24, 2026 at 03:33:19PM +0800, Guikun Yang wrote:
> First, a correction to my previous message: the AF_PACKET injection in
> that run never actually worked.  I took the "ifindex" from the ifreq
> returned by TUNSETIFF, but TUNSETIFF fills in ifr_flags there (the
> values 4098/20482 I printed were BROADCAST|MULTICAST|VNET_HDR flag
> bits), so every sendto failed with ENODEV and no packet was ever
> injected.  The all-0xAA buffer in that run only shows that no packet
> was processed at all, and the "payload starts at offset 24" claim was
> wrong.  Sorry for the noise.
> 
> I fixed the injection (SIOCGIFINDEX by name) and re-ran both
> configurations on 7.3.0-rc7 with a 64-byte broadcast frame injected on
> the tap.  With IFF_VNET_HDR enabled (plus TUNSETVNETHDRSZ(24)) the
> result is worse than stale bytes: the packet is consumed from the tun
> queue and then silently discarded, so the guest sees nothing at all:
> 
>   tunnel mode (no IFF_VNET_HDR), sendto 64 bytes ok:
> 	hdr: 00 00 00 00 00 00 00 00 00 00 01 00
> 	     aa aa aa aa aa aa aa aa aa aa aa aa   <- stale 12..23
> 	     ff ff ff ff ff ff 02 02 ...           <- our frame at 24
> 
>   tunnel-vnet-hdr mode (IFF_VNET_HDR | TUNSETVNETHDRSZ(24)),
>   same 64-byte sendto ok:
> 	hdr: aa aa aa aa ... (all 32 bytes untouched)
> 
> The guest buffer is never touched in the second run.  The packet was
> read out of the tun queue and then dropped.
> 
> The reason is a peek/read size disagreement:
> 
>   - peek_head_len() returns head->len, i.e. the raw skb->len.  The tun
>     vnet header is not in the skb; tun_put_user() adds vnet_hdr_sz
>     bytes at read time.
>   - With VHOST_NET_F_VIRTIO_NET_HDR negotiated, sock_hlen = 0, so
>     handle_rx() computes sock_len = peek = skb->len (64) and calls
>     recvmsg(sock, &msg, 64, ...) with a msg_iter sized for
>     vhost_len = 64 + vhost_hlen(24) = 88.
>   - tun_do_read() delivers skb->len + vnet_hdr_sz = 64 + 24 = 88 bytes
>     and returns 88.
>   - handle_rx() then sees err (88) != sock_len (64) and takes the
>     "Discarded rx packet" path: vhost_discard_vq_desc() rolls back the
>     descriptor, but the skb has already been dequeued from the tun
>     receive queue.  The frame is gone.
> 
> So for a tun backend, the three combinations are:
> 
>   VHOST_NET_F_VIRTIO_NET_HDR | IFF_VNET_HDR | result
>   ---------------------------+--------------+--------------------------
>   off                        | on           | ok (classic: tun header
>                              |              | passed through)
>   on                         | off          | header written by vhost,
>                              |              | bytes 12..23 stale (the
>                              |              | patch under discussion)
>   on                         | on           | every packet consumed and
>                              |              | dropped, guest RX blackout
> 
> VHOST_NET_F_VIRTIO_NET_HDR means "vhost supplies the header, the socket
> data has none", so it is only consistent with a backend whose
> vnet_hdr_sz is 0.  When the backend has vnet_hdr_sz > 0 the peek and
> the read disagree and handle_rx() eats every frame.
> 
> Given that, I don't think disabling "vhost + !IFF_VNET_HDR" is the
> right fix: that is exactly the combination VHOST_NET_F_VIRTIO_NET_HDR
> is for, and it works apart from the 12 stale bytes my patch addresses.
> The combination that is plainly broken is "vhost supplies the header"
> together with a backend that supplies one (IFF_VNET_HDR set), which
> today results in a silent total RX blackout.
> 
> So I'd suggest one of:
> 
>   1. Reject VHOST_NET_F_VIRTIO_NET_HDR (or refuse the backend attach)
>      when the backend's vnet_hdr_sz is nonzero, so both broken
>      combinations become impossible; keep my patch for the stale bytes
>      in the remaining valid combination.  The backend header size could
>      be queried at attach time the same way TUNSETIFF-derived sockets
>      are handled today.

Seems preferable since 2 will make us support more weird configs
we never supported, and once we start we can't stop, right?

>   2. Keep all combinations and fix both symptoms: my patch for the
>      stale bytes, plus making the peek path account for the backend
>      header so peek and read agree.
> 
> Happy to test whichever you prefer.
> 
> Best,
> Guikun Yang
