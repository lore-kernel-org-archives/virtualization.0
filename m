Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612968;
	b=pDWCB0HL1AnbdDBKFXJyLjS/CElebcKOfA8ModatORm0yRA7M0Qy55aFl+g5/0hlz3/B
	 59vhzZpNwMD5EJYr6hC2dwm9lLz64sS28R6jeCli1LCwFl1e3kcePMdVDzW9lVygNGmbc
	 xo21kadNnXNYrS5O9Ycb/T+F6tRwUzwaFYoCDW9SJ7X8hVMA8W1RYJd41XOkar9uYzg7l
	 6wKX1bhGC1Wf9iRG3+gzxqP4g80GaBFGyed+gPZwdkLTJWDpeQ/BhpIkYyOWI5JD5v4mK
	 r6ks28bBq/vW30m2wovHGrILrlaKbunogwzHD+pDFgX9woUbWVVxpKysCM9I+Bx1D6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612968;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L81ncTtLwecEwln+wmODFA+xSLRnc1HbYOEiPldHBvI=;
	b=TFFvy5ocwVWPfjTWUZvGYpDzE+awcNwifW5QNgg5QQ1kdQmVOZGyn7ZgVqbcahIA3Ha7
	 Y4qcZBYw7AOutBY44K/x27JeUs9rZQxmSWeurw5SyQL5/ddO35/0WewddP73f7lcX48fn
	 6KhdEfOJ5mo2NeV/d3UbIKU4odAwqHvToWgfO5muEzPCDLm594qZcr8BI/OFITj8pK9Cq
	 ueFgElb8lV10FH9Y9cefZ8FQDjew5hRVLpQ5D4+7m3dBZss7h4uXP1FW13jcuSeHyI6RB
	 LkG2kT88Lsv+ea9yB9K23USQ/eAOBhProvh+CipDBqojKJxsiM/Mamrpn66jmfPgc3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiVApmjB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C34A0606A32D
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 16:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiVApmjB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76B0E1F000DB;
	Fri, 18 Dec 2026 16:56:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612968;
	bh=L81ncTtLwecEwln+wmODFA+xSLRnc1HbYOEiPldHBvI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fiVApmjBs/uQQ6I8EyRg0eLQ1JQdT3CGAff/UrWWlhyKmBbDHkPH/pR6cfA8yXneF
	 DG48ndc3yMXGuZBZC5d2E/BqEtjDUfgxMrOUsosTk02UvYjvYGLupcR0J/IJpUluXb
	 uy2FFNEXlKsX+CGnl2KDmkCFaXpEpbhIbXUmMXlWTCtafAYzy/pS986hsVFh8jkuyL
	 /2xGdGPycq1y7xOePcTVk0TFf0DZoUVIGIhMDHNdZo2v0Xcsc3Xkje248y9ZVesDVs
	 K/W4/vtmo9rRU9LudziO4ly/rrvMFbgoiW072bODD3QtVh5BjAeve/PBy+z1ZyPgq5
	 ixxQKNV6N5Qhw==
Message-ID: <sashiko-outbox-278222@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v14 09/15] net: virtio: compute the outer
 checksum of non-GSO tunnel packets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217165415.20980-10-zakinko@snowrabbit.org>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
 <20261217165415.20980-10-zakinko@snowrabbit.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 16:56:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] virtio_net: tunnel software checksumming runs before
  SKBFL_SHARED_FRAG is set
--

commit 753113b5030e3f866064424cd09bd0db8bced786
Author: Showta Ishizaki <zakinko@snowrabbit.org>

net: virtio: compute the outer checksum of non-GSO tunnel packets

This commit computes the outer UDP checksum in software for non-GSO
tunnel packets when VIRTIO_NET_HDR_F_UDP_TUNNEL_CSUM is set, using local
checksum offload while the inner checksum is partial or a full checksum
after completing the inner one.

> diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> index 5ffb7075e8ea8..c77aaec34d29d 100644
> --- a/include/linux/virtio_net.h
> +++ b/include/linux/virtio_net.h

[ ... ]

> @@ -575,9 +578,175 @@ virtio_net_tnl_offsets_ok(struct sk_buff *skb, bool=
 has_eth, bool outer_isv6,

[ ... ]

> +	if (skb->ip_summed =3D=3D CHECKSUM_PARTIAL &&
> +	    ((skb_checksum_start_offset(skb) - outer_th) & 1 ||
> +	     outer_th + len !=3D skb->len)) {
> +		err =3D skb_checksum_help(skb);
> +		if (err)
> +			return err;
> +		uh =3D (struct udphdr *)(skb->data + outer_th);
> +		ret =3D 1;
> +	}
> +
> +	uh->check =3D 0;
> +	if (skb->ip_summed =3D=3D CHECKSUM_PARTIAL) {
> +		csum =3D lco_csum(skb);
> +	} else {
> +		/* Sum the datagram alone: uh->len, not skb->len - outer_th,
> +		 * which also counts non-zero Ethernet padding and so
> +		 * miscomputes the outer checksum.
> +		 */
> +		csum =3D skb_checksum(skb, outer_th, len, 0);
> +	}

[Severity: Medium]
Can skb_checksum_help() and skb_checksum() end up summing live
guest-writable zerocopy fragments here without linearizing them first?

In tun_get_user(), vhost_net zerocopy pins guest pages into
skb_shinfo(skb)->frags[] via zerocopy_sg_from_iter(), then calls
tun_vnet_hdr_tnl_to_skb() before skb_zcopy_init() sets
SKBFL_SHARED_FRAG:

drivers/net/tun.c:tun_get_user() {
    ...
	err =3D tun_vnet_hdr_tnl_to_skb(tun->flags, features, skb, &hdr,
				      (tun->flags & TUN_TYPE_MASK) =3D=3D IFF_TAP);
    ...
	if (zerocopy) {
		skb_zcopy_init(skb, msg_control);
    ...
}

Because SKBFL_SHARED_FRAG is still clear, skb_has_shared_frag(skb) is
false in skb_checksum_help() and __skb_linearize() is skipped.  The same
happens on the mismatch path in virtio_net_hdr_tnl_to_skb() via
__virtio_net_resolve_csum_partial_mismatch().

If the guest modifies its still-mapped TX pages while
skb_checksum_help() and skb_checksum() run, the packet leaves marked
CHECKSUM_NONE with corrupted inner or outer checksums.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217165415.2098=
0-1-zakinko@snowrabbit.org?part=3D9
