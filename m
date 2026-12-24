Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798153775;
	b=Zbk+uCxFQ/v4uGSt3KhZa8JAIVSRvKxafX9FDqATbXur4giQ4GLR8A2snLnV07K4p3ff
	 KXxwXopwkeoOD5dgWU2e+3WAlCTbKELSgqbA1XRqt/cGgh7f4zbY4uAn7ioyeTho158jH
	 MpjRcHa3WzvmTa9b6mDFI3axYHNfhEE7EYzhySOJqs0RwUdCJ7FhHbHWLcZBUTJZilral
	 e2wDOUFETor+GUl9oW5UAdJUvdb1xeOVtBatR6DbBR7yIf7SzUAiB+VQ5yWJ2MsRX4090
	 JOoxMbHF4uK7qjB8b+qU6ZGqblEmEsA9JRXedHF81WBXwxbnmG0Pd/ZMIIvG2m0xS0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798153775;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=dwJJFPVm7BpkXhLwIqCaXZywNZMG4DY3K99JTyjNFYg=;
	b=Iw5Gow7WkvnAMxYElrtRPxlh90PJakJRoCfBlUf1JL6lQr4SEnjR6IeZ6aKc5gROt0O9
	 EkAVIxRUB0/KU6hF7lnuk9ImzW6/eVwKOJotMk+xkM1H355N9sV4dbM8TtDSv6QDwr+JC
	 LE+IbThj/ZdLbA8Cs7Ii43z4PZVvC+QbSo5mKhZOK/v09SdFI8WxN+D4t1a93tBZVQ5oj
	 luGurxpmqxliFQzOFkPJa1+ROvihogKRyUpeaBxpJ+SerbsyZHyQKZfZCfmC0S1EwDD8S
	 0ZwnzmXU1KdKm037MLcMbqftXH8yCYHFZXSBACEJp5bj5OyFCzm6ysg6dml4a8T5vXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fm2mUXc5;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E5B606A322
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 23:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31E5B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fm2mUXc5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798153774;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dwJJFPVm7BpkXhLwIqCaXZywNZMG4DY3K99JTyjNFYg=;
	b=fm2mUXc5KU4TVuh+INGcly1Fov7jFCUwiGyBofE9phIzdCy5nnM3HkG5MXgJGaFtTWSkgv
	/H/gP/+ckYkPwv91kuOTdcW64j4LP36vlPYd7Y9QUWJkRXaHZ401FPpki4tlJZdR9Ci26z
	4P7dARMJAd5kr7EMoBtNj5XnA2seLCE=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-658-37WNUeeePJG4fMF-MG-nhw-1; Thu, 24 Dec 2026 23:09:31 +0000
X-MC-Unique: 37WNUeeePJG4fMF-MG-nhw-1
X-Mimecast-MFC-AGG-ID: 37WNUeeePJG4fMF-MG-nhw_1798153770
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4eff229ccb0so2318733f8f.1
        for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 15:09:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798153770; x=1798758570;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dwJJFPVm7BpkXhLwIqCaXZywNZMG4DY3K99JTyjNFYg=;
        b=drbMyDqV9idNX0bsPyxu3HoErLs6yJFjJtMQb3qotWxuhfhCuqQz2v5PgltNkb8NCJ
         R9T/PocNvmkt0Llq3PMZYd+RvvxRo6I/2S8AlQHQPTrdda3w2+DlQSMGh3bDBeZOjJAZ
         VJ8uGdm+TI6PMOPZsLXyfwYIPVH/LYjU0wo46pIGdeJq0uKzbw06RKI9mhYw/nQAalyC
         lDy7yFzghCeZ3PNR9NRcEcCw20cFjpOPUzgxluh2Hq+A9Pp6LI4dRUW3+XPHS9SvuSjl
         hgxympTa2ERf0CGn0fGUsofwHoWoFl9fhttdmA930pOfjEvqOwJp0GiRvshPGXw+xXn6
         8O3g==
X-Forwarded-Encrypted: i=1; AL+hErH8OGutNpwcW1Dh52mDc7qswdTzGm9Jta+WI5Xzpuucmnu8SStq13V/cqcw/WWrnVS1FGi5+hgcnJFERbb7ow==@lists.linux.dev
X-Gm-Message-State: AB4q+uGCvzpQYJ/G5AY33e7EZnGtfCsa8ZhwkF7U7bR5tTtJGrGNtoxi
	TkLsQ1+b9iJKX454bfJ/ME5DP6clubak4fFMfYLDZoaIiVp6U1zW2n0ZF/akkwe7PcQ+NzxWnMg
	5Yg6XioEzuHkKRw8iCldvvC6KhmwlL85nfAWq7s6f7gsXMms7zA+yRpyhhcB16ywJj2S+
X-Gm-Gg: AZFdTZd9aZJzvhL02JVy7/O7zgqscisroEes2Qd/5Ij9fHOEtcjWYKs7vomG8rgTLRo
	FxSUBexT63qGH73COK1LFR04AMqZpdVxRiBfl9DcMv/aNO4+N7B+2aVqT8ozIuqnATO/hqsubQB
	bMVbs+yUhCFy2Xl1GHnoc6tNPwJA9ta3SkbqT+XVt9DyYa93rUcOA9tqHjybPaNmq+ioLTkrD8P
	r1KMwiTEXoyZFtPb35QpXDbYsPmZjdeS745Kv+YsTFd1P0P2CIli22Y3UTiY+p6d45yZ1Z7Om9x
	T/xdTkVbt1EnnaX1Kb4pK0GBkUezCqa/2ft1nPZ/N14B8PhmS/MIUEjZ3ZMv21BurB3ubrAxoG/
	3cItdmsgDJs+3eTESMsOVt/ATzeqzWAJMME7PjVcJ0hVeiMJgFfssVA==
X-Received: by 2002:a05:6000:220e:b0:4ef:f933:e492 with SMTP id ffacd0b85a97d-4f00e1d5c7cmr18365775f8f.48.1798153770396;
        Thu, 24 Dec 2026 15:09:30 -0800 (PST)
X-Received: by 2002:a05:6000:220e:b0:4ef:f933:e492 with SMTP id ffacd0b85a97d-4f00e1d5c7cmr18365742f8f.48.1798153769954;
        Thu, 24 Dec 2026 15:09:29 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm14229574f8f.43.2026.12.24.15.09.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:09:28 -0800 (PST)
Date: Thu, 24 Dec 2026 18:09:23 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Eric Dumazet <edumazet@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Liang Chen <liangchen.linux@gmail.com>,
	Heng Qi <hengqi@linux.alibaba.com>, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org, kvm@vger.kernel.org, kernel@pengutronix.de
Subject: Re: [PATCH net-next v5 2/9] virtio-net: zero the whole tx header
Message-ID: <20261224180632-mutt-send-email-mst@kernel.org>
References: <20261112-v6-7-topic-virtio-net-ptp-v5-0-7ab67b572f4f@pengutronix.de>
 <20261112-v6-7-topic-virtio-net-ptp-v5-2-7ab67b572f4f@pengutronix.de>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261112-v6-7-topic-virtio-net-ptp-v5-2-7ab67b572f4f@pengutronix.de>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: swAPnopg85an9GlnqciMILzdp2eT6ahwg4kSevHHhZ0_1798153770
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Nov 12, 2026 at 12:19:34PM +0100, Steffen Trumtrar wrote:
> xmit_skb() builds the virtio-net header either in skb->cb or in the
> headroom in front of the packet. virtio_net_hdr_tnl_from_skb() only
> clears struct virtio_net_hdr (10 bytes) and, for tunnel GSO, the hash
> fields; num_buffers is cleared only with mergeable rx buffers. With a
> larger negotiated header the remaining bytes go to the device as they
> were in skb->cb or the headroom:
> 
>   - num_buffers with VIRTIO_F_VERSION_1 but without
>     VIRTIO_NET_F_MRG_RXBUF (header size 12),
>   - hash_value, hash_report and padding with
>     VIRTIO_NET_F_HASH_REPORT (header size 20),
>   - additionally outer_th_offset and inner_nh_offset for packets
>     without tunnel GSO if a UDP tunnel GSO feature was negotiated
>     (header size 24).
> 
> Clear the whole header before filling it in. This also covers
> num_buffers, so drop the separate assignment.
> 
> The helpers still clear struct virtio_net_hdr and, for tunnel GSO, the
> hash fields themselves; that is now redundant here, but they are
> shared with tun, tap, af_packet and the UML vector driver and stay as
> they are.
> 
> Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>


so why are other users of virtio_net_hdr_tnl_from_skb not affected?

> ---
>  drivers/net/virtio_net.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index dd2c41ef6fbe7..4c740b403ad1e 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -3326,14 +3326,16 @@ static int xmit_skb(struct send_queue *sq, struct sk_buff *skb, bool orphan)
>  	else
>  		hdr = &skb_vnet_common_hdr(skb)->tnl_hdr;
>  
> +	/* Fields the helper below does not fill in must not carry stale
> +	 * skb->cb or headroom bytes to the device.
> +	 */
> +	memset(hdr, 0, hdr_len);
> +
>  	if (virtio_net_hdr_tnl_from_skb(skb, hdr, vi->tx_tnl,
>  					virtio_is_little_endian(vi->vdev), 0,
>  					false, feature_hdrlen))
>  		return -EPROTO;
>  
> -	if (vi->mergeable_rx_bufs)
> -		hdr->hash_hdr.hdr.num_buffers = 0;
> -
>  	sg_init_table(sq->sg, skb_shinfo(skb)->nr_frags + (can_push ? 1 : 2));
>  	if (can_push) {
>  		__skb_push(skb, hdr_len);
> 
> -- 
> 2.56.0
