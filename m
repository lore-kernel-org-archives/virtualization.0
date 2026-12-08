Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752272;
	b=mf8Q5fRS2DcdwHZMLf+1hYYu/9d78aJIKjkL5ASCj00aeWmG3nVFsFdDmq3Wf1dcwLgx
	 PpPilqnsyFqHC6tFRHHUfQdPmF+73iSniJOHHC+fgl5e4wIBXVVU1yP4i9Wi0B8Ai5h0b
	 bci4AsmGYkMIuRzGOXjdbJdaRVK5rDCIntd/hSF1/rWEEhWCI2lKoG2cHPu/mjVf2230k
	 T2q07N3209cIx1bfiQfk7Z1rWB58jNkJjiWsvkFCBH6GqnIp1ZA7px9/SD7cEbmpVc722
	 POIRSNXO2A999PV314n6cUFWeerQ6i3mJ3FZFDhvnVMY5I2+KEC9D0ey+pJ6rM+8upw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752272;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZfU0BTDKXqo8DFj8y7I0CkTiNfiozilq5XdCMFMFfek=;
	b=p2q67Nuj9dn5cJJwlylFz0GBwdsE28pTqy6G5H/6/a0ldzSTr7+QzT5zi27xLKCn70q3
	 gn+KuD96TJdw4veZgm/iQkAuEHxqefgV8zVjv4/eZx/p+r0KB6duOMWNGfcjPeJRO6gNc
	 hLmn3X22GPILK2ZBXjzajlfN30aMHLvCm3LCzt4Tujj9Se8gI8yHKrqkc17/hHHtuewgr
	 /adoxzw0QMamUFmhPfZIl3kuMInDyRfKqRkz21BCrlL8r5XqHuvIr9ycLLARu3nCG4a4a
	 cJ77D8ik51v0rj/DgGdJzrWaO4GpOeDybuuMKAn/3dTCvIh/8obWpfuhnDdaB1eUW/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5UHQvUs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED01606A335
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 17:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5UHQvUs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 470391F00A12;
	Tue,  8 Dec 2026 17:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752272;
	bh=ZfU0BTDKXqo8DFj8y7I0CkTiNfiozilq5XdCMFMFfek=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U5UHQvUsttMHwMWkpUdPanwfer3eCE+oh9LHeT6pTiLzKuoNj/xTYUpPKusgVRoSS
	 ec4yV4mbCcyB+8G/nEBqJkQiw4IJkI0opGZzcWb4DWrKCXMyoUpfqctVepjAzgRaQx
	 z3ZyW76ihFqOSvUcDK0QUb55Px2/7YTliLS9/zPnucTs2RdyCaeILyBn6oW2vfnIFR
	 MwqojvwInnu5MJ846chB9bpDGZyVobxxOeTR4T/cZlwEn0N5ev8OirIRKt4h19EHOn
	 mf65/rn/MzSp49yYg3n+SgF6/0KYhzKbmm7gYfZMiFXUDnOhL7ItHrEg8w6m4ALXP1
	 QIoIbvbGDvoJw==
Message-ID: <sashiko-outbox-257199@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v12 7/7] virtio_net: validate checksum metadata
 behind NSH headers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207.rfcv12.87594.7.zakinko@snowrabbit.org>
References: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>
 <20261207.rfcv12.87594.7.zakinko@snowrabbit.org>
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
Date: Tue, 08 Dec 2026 17:51:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Critical] virtio_net: NSH skip in virtio_net_l3_start() allows NSH
  UDP tunnel GSO
--

commit 33a6b4d802b032930d96cf52ce739a1d5af03bea
Author: Showta Ishizaki <zakinko@snowrabbit.org>

virtio_net: validate checksum metadata behind NSH headers

This commit adds virtio_net_nsh_l3_start() and calls it from
virtio_net_l3_start() to skip NSH headers when locating the L3 header for
virtio_net checksum validation.

> diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> index 42a3ef34a0d61..199ede8536021 100644
> --- a/include/linux/virtio_net.h
> +++ b/include/linux/virtio_net.h

[ ... ]

> @@ -152,6 +185,9 @@ virtio_net_l3_start(struct sk_buff *skb, bool has_eth=
, int *nhoff,
>  			if (!*proto)
>  				return false;
>  		}
> +		if (*proto =3D=3D htons(ETH_P_NSH) &&
> +		    !virtio_net_nsh_l3_start(skb, nhoff, proto))
> +			return false;

[Severity: Critical]
Does calling virtio_net_nsh_l3_start() unconditionally in
virtio_net_l3_start() reintroduce the UDP tunnel GSO regression fixed by
73e08d50eb13 ("net: virtio: validate outer protocol of UDP tunnel GSO
packets")?

virtio_net_l3_start() is shared with virtio_net_tnl_offsets_ok().  A guest =
or
TAP writer entering tun_get_user() can now inject an ETH_P_NSH frame carryi=
ng
outer IP/UDP and an inner GSO payload with a UDP tunnel GSO vnet header, and
virtio_net_tnl_offsets_ok() accepts it.

During nsh_gso_segment() -> inet_gso_segment() -> __skb_udp_tunnel_segment(=
),
__skb_udp_tunnel_segment() already pushes each segment back to the outer
Ethernet header, so inet_gso_segment() overwrites it (nhoff is 0) and
nsh_gso_segment() runs __skb_push(skb, nsh_len + outer_hlen) a second time.

This underflows skb->data before skb->head, causing slab out-of-bounds reads
or skb_under_panic() on the next skb_push().

Additionally, virtio_net_hdr_tnl_from_skb() checks vlan_get_protocol(skb) =
=3D=3D
htons(ETH_P_IPV6), which returns ETH_P_NSH for an accepted NSH + IPv6 UDP
tunnel GSO packet and mislabels it as VIRTIO_NET_HDR_GSO_UDP_TUNNEL_IPV4.

Limiting NSH skipping to virtio_net_csum_partial_ok() would keep
virtio_net_tnl_offsets_ok() and virtio_net_tnl_set_outer_csum() rejecting
outer ETH_P_NSH frames.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207.rfcv12.875=
94.0.zakinko@snowrabbit.org?part=3D7
