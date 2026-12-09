Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838497;
	b=aws4bTL36h4g8lF2RhJ4GnJwAuYZLFX8mdTZYzTUEL7wqPxUZaodMkBHWCUa6uuyF8ts
	 JBoC5BACVD70z2e5hma2EQjHW4iCq68S/h3UAa96idqJ/F9/xt5zFxzPPJ4mSG/j4ffTE
	 BZm51YdLiL1v8RWX4ileWYDQnFku7ot4decyU/vpuz3p5VoeyYyeGAtLCqkC4wE54b4T6
	 v1Y/D2UXgpn8aDSno9j2BAZKGF8gBxYNc+2mpsZifcj7WEL9aL0zzktaF7f5P2uf8hzjW
	 gmoCuGsQoCS2CYNCncekdOPkiFqlKykM4KKq/u98h2I5wod5xMfgKAkfiXPsfLDTOdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838497;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=+ccjw2b+XDvzWPKUfykQlnc5R6/rpNJCBpA55YypkYo=;
	b=kWY/by0UWh/00dRvhE/elm4ebWD9kEo5mzEihYabmM9Ow/wzE0e6WjnxPMiqCg1MHTST
	 Q4LMyVULwE4opVv5c0Qi94ISZ73N9xwF61FeyDO9YNrNqjoz4rC92l74DreiUFHpbkXF5
	 zbW8Uyr1FdU6CfOtDJMDguWvb4izL3TUhfi4MEkJ4FPkQxJb8LRhMVZIR9GNsMMgVDjRm
	 nwmxjvAP8uCrUtgNQfaax2kO95FrP5iAhYgyVyRjzxT1R6FyG+Cg6/KaOr33FO/461pRK
	 VqQIoO4t7h+pzrqa/7eEYqwIw9Ns9dRNfUCS6/6yWe78oLtFN82Ae3NVrp9r2e6hsAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Yr6QcRyx;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24BB606A325
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 17:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A24BB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Yr6QcRyx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796838495;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+ccjw2b+XDvzWPKUfykQlnc5R6/rpNJCBpA55YypkYo=;
	b=Yr6QcRyxonEqQFGIt7AA32EMoJ1EJucG/iuKXlMNBVhzo1H7aOfoclxfbO02sT42eikupw
	uZLM30FTKGHEo6wqSwdneuDFcFwVGjShsezSpiALMDro1YicHtuLfXqgE0FKjbxFGK7UUn
	IFp/+ok9zO0mGELlg1iAlZQccNtdqe8=
X-MC-Rep: binary re single
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-594-Zgg9Kvo8NrieWkO6WXmLNw-1; Wed, 9 Dec 2026 17:48:14 +0000
X-MC-Unique: Zgg9Kvo8NrieWkO6WXmLNw-1
X-Mimecast-MFC-AGG-ID: Zgg9Kvo8NrieWkO6WXmLNw_1796838493
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so8023055e9.0
        for <virtualization@lists.linux.dev>; Wed, 09 Dec 2026 09:48:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838493; x=1797443293;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ccjw2b+XDvzWPKUfykQlnc5R6/rpNJCBpA55YypkYo=;
        b=bmHtcKWXhXwcPJfb3AnQs9EVzcjn05+TMPnVXYmpyTPoW00xweSZnOoxG3Ns93raiH
         3PXN2D5MDlwCZjcrPpxPypI/YCMmDHb7y4yjynCP3rks3cn6XAwt7vzqHIPPyRDRqcM/
         4ZCpTALpHg8btsQPbCdRAycKtxZ9yuZ2ZuSVvOLV8JLjKCTtd641RDBgZng95MfBP7m8
         w0b5iXEv9ScJSkbrTInYgAItNiEiLfePdUYD3lHJgRyisV3wFImhE5worQ7fZ684pyH7
         29aG57dOupEyGMKbeac7n8Uk2vj+rM7Z/HVVB/RsNpRLEBCZfXp/1JJvgdD9UTLEsPcK
         1yHQ==
X-Forwarded-Encrypted: i=1; AL+hErHhg2Tdye6z3n1QtZfC9oSbIC6LHLvCMIH3ziJVCB36/oJi4pqJgy0kV96Fy5OBSZOK/cmMvZmJQXKwGg8ILA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9pHHaR6pkyLRgKFONJy18NVnxgG+wVLuAaM3ib0SCntJJPagB2
	/uF1UIwCem86ZH6DYJbwLJIYIKUkOAHOq5IHIgp6SKYJRPIeLsl9WTgihPQY2xN0UJ0dAcEaEmQ
	I7PGKvC+SESfjCF4EVkgpmu2S4Y1yqgHgodYH2FJBF1ohMreiX8iEM0eQZFj6fTXi5e8g
X-Gm-Gg: AZFdTZfzpRtbNOEBF35L3LJSEEzPte5Qs6h3yshzmRxmEAg4rlCtkmgyNTI2Erfl6QQ
	ra8eqzRHZwgVKikTbrDLjr7etFn458vLcmd5NXLxj/ShlxFrC8gs4p+jyc75P1QNcTH/sq87w/j
	Ni6jdN77X/7AYkfOhucG2Wm8nnNUb6Vjb8BQwuapMxy0SwmxpB47Lys0rqSX7klw9vUUhdX8lZV
	Zh79JTloxUlXz1qHiJvxXCDM+ukyhg9dd9CrXYXoMsGUpwpoK6663xnC6C+UchiGQYBfDqqr64Y
	Is3yi5MhUP1jg/nC70Lrhs49H4SjYLyzpyRIaKndoeQtFO9NyC7n6cvYgk50lbndbL6aGDY8V3D
	YcUi9HxAqXzQxkuh3QkcCzBSMTpTMu/AFuvpRmAaI
X-Received: by 2002:a05:600c:8b10:b0:4bc:5e8:80ea with SMTP id 5b1f17b1804b1-4bc0ed192bemr67784495e9.18.1796838492672;
        Wed, 09 Dec 2026 09:48:12 -0800 (PST)
X-Received: by 2002:a05:600c:8b10:b0:4bc:5e8:80ea with SMTP id 5b1f17b1804b1-4bc0ed192bemr67784015e9.18.1796838492106;
        Wed, 09 Dec 2026 09:48:12 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671642sm7201072f8f.26.2026.12.09.09.48.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:48:11 -0800 (PST)
Date: Wed, 9 Dec 2026 12:48:07 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Showta Ishizaki <zakinko@snowrabbit.org>
Cc: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>, netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chris Arges <carges@cloudflare.com>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	=?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>, virtualization@lists.linux.dev,
	linux-um@lists.infradead.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH RFC net v13 00/10] more virtio-net csum hardening
Message-ID: <20261209124715-mutt-send-email-mst@kernel.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: nwQicWNsm5AY6xTofYtMRE8ABCABVXWqvOgPq1qis9o_1796838493
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 09, 2026 at 07:12:35PM +0900, Showta Ishizaki wrote:
> Michael's series again, now v13. Patches 1-4 and 7 are his; the others
> are mine. The changes come from Sashiko's review of v12, and from one
> mistake of mine in v12.
> 
> Changes since v12:
> - Patch 1: vector_legacy_rx() no longer frees the skb a second time.
> - Patch 4: the length check compares skb->len rather than pulling two
>   bytes past the checksum field. The transport header is unset when
>   validation fails. has_eth also needs hard_header_len >= ETH_HLEN, and
>   a device without header_ops is validated only when the network header
>   is at offset 0, so bond or team over an IFF_TUN device and SOCK_RAW on
>   ppp or teql get their checksum completed as before. tun counts
>   rx_csum_sw per CPU.
> - Patch 5 is new. A team device takes the type of its first port while
>   it is up; it now waits for senders before the port is enabled, and
>   af_packet holds the RCU read lock from validation until the frame is
>   queued.
> - Patch 6: when the inner checksum has to be completed, the helper says
>   so and skb->encapsulation is cleared. The outer headers are walked
>   once. A packet with two Routing headers that both have segments left
>   is dropped (RFC 8200, 4.1).
> - Patch 7: the sysctl is read-only in a network namespace owned by
>   another user namespace. With v12, root in a user namespace could open
>   it for writing and pass the fd to root in the initial namespace.
>   Whether validation is off is checked once, at the entry points.
> - Patch 8: NSH is skipped only for the checksum check, no longer for the
>   tunnel GSO checks.
> - Patch 9 is new and is a proposal for the first issue Michael listed as
>   open: on the IANA ports of VXLAN and GENEVE, inner_nh_offset is
>   checked against the tunnel header in the packet. Other ports are left
>   as they are.
> - Patch 10 is new and fixes my mistake. A guest with HW_CSUM but no
>   tunnel offload sends IPIP, GRE, VXLAN or GENEVE packets with
>   csum_start at the inner transport header. v12 took these for a
>   mismatch and completed every such checksum at ingress. For packets
>   that are not GSO, one level of encapsulation is now followed.
> 
> Patches 9 and 10 are separate so that either can be dropped. Without
> patch 10, overlay traffic from such guests costs a software checksum per
> packet on the host.
> 
> The second open issue, completing the checksum at input under nf/BPF
> programs that rely on CHECKSUM_PARTIAL, is still open, hence the RFC.


So we can alleviate this a bit by detecting that someone is
looking at the packet and only doing all of these tricks then?

> I ran the checks from v9 to v12 and the new ones on the base, on v12 and
> on v13, in an arm64 VM. The only differences are the ones listed above.
> For the team change, I changed the type of a team 100 times while
> sending frames through it, and saw no failures and no warnings. Each
> patch builds with W=1 and no new warnings; the um vector driver I built
> but did not run.
> 
> Michael S. Tsirkin (5):
>   net: account for ingress-resolved virtio net hdr state
>   um: vector: trim skbs before verifying the header
>   virtio_net: parse tunnel csum_start little-endian
>   net: resolve uncommon partial checksums at ingress
>   net: add a sysctl to opt out of virtio net hdr checksum validation
> 
> Showta Ishizaki (5):
>   team: wait for senders when the device type changes
>   net: virtio: compute the outer checksum of non-GSO tunnel packets
>   virtio_net: validate checksum metadata behind NSH headers
>   virtio_net: check inner_nh_offset against VXLAN and GENEVE headers
>   virtio_net: accept the inner checksum of plain encapsulated packets
> 
>  Documentation/admin-guide/sysctl/net.rst |  19 +
>  arch/um/drivers/vector_kern.c            |   7 +-
>  arch/um/drivers/vector_transports.c      |   4 +-
>  drivers/net/tap.c                        |   4 +-
>  drivers/net/team/team_core.c             |  18 +-
>  drivers/net/tun.c                        |  57 ++-
>  drivers/net/tun_vnet.h                   |   4 +-
>  drivers/net/virtio_net.c                 |   2 +-
>  include/linux/virtio_net.h               | 615 ++++++++++++++++++++++-
>  include/net/netns/core.h                 |   1 +
>  net/core/dev.c                           |   7 +
>  net/core/net_namespace.c                 |   1 +
>  net/core/sysctl_net_core.c               |  60 +++
>  net/packet/af_packet.c                   |  80 ++-
>  14 files changed, 838 insertions(+), 41 deletions(-)
> 
> 
> base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
> -- 
> 2.54.0 (Apple Git-157)
