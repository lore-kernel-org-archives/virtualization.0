Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612969;
	b=mm2UxD6KcOEfnQoqmPv5WSOYdCGjlId3mfYbRCgbS0L9a2SP5/7M1Fgsyp1nnS9pEnKV
	 KyG4FtquQWdNd7a2gzHmqUVdhqVgFox7FZ92w/zjW6hK1uFPKod8vTH27Wpo1quhjdDFS
	 bNaNTd4JdfzmjpjtBez9KK25g6Ue446Uy7MjovHSSQL9lA8tFZQjAJShu7I7Z/7biZwcM
	 L0lIY2bPp0L7dEYOIGvDVDpqe/Cbv5n/gSf0H2WfgeZvaBy6NbxbDtx/8Nqhy2UEibyHn
	 ol8v/CqKL+xJqtQAaar4emQVjDWrCsH/Vf8XuDjBesrI+StXIAFX5Fu3pGlZhZaewUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612969;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y1H3SiprcmBheQW1WBUEN7ZgS0Y8vzcOwRu9uuWVsHM=;
	b=H3a7tfJrMGXYVAGhKKc4+mTpijUPAeInbMgE8uruDX7roBrg9JVSC9S5WO1Jlq+frQjI
	 kOZSlqyjqwwXEhzMhf1QJCt0hFsRK8aOLldpWoJTvIp2YxSybYfbP9DF4P626OG58ozFb
	 82VM6zUjQJ2Lgg95896HSDfqa1LuZ7KEcJzEBFOnH5mYluPceFM49WqzPn6QT97Y0vTA0
	 DSN27pCKgPx5ac+5qlnUe1k9uM58frXsbdp8jcq6Ks7d7RRJXYw3sA1XtVj+GJkDGdlVy
	 ee1Kk8fy/vnE4Yy7pQCEgSCoIyxl9rtMAjqgmKkPi3+Pj0ubktxTZVUQYFFSGulnqzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ozy74/Dm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2699606A32D
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 16:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ozy74/Dm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F0F31F000DB;
	Fri, 18 Dec 2026 16:56:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612969;
	bh=Y1H3SiprcmBheQW1WBUEN7ZgS0Y8vzcOwRu9uuWVsHM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ozy74/DmuPYjNSB94N7umz/ur3hDerdXrd2tcpqxW+wEpdvJtbxjXaz8g17C7+yhb
	 tLtxYIXZBjVR97TjRRl4l1mmOHgHN05gwU54xD9Ry1J0wVDrbwzCt529KuFKVq4Tai
	 0nsWzgcTf30HSU6buYbw9+X4GiUAhMEGGW2uR3rSn0Cyv6xB0RzYK8bTAA44hKG0dp
	 1HgsxDPFuNlBwGlXYyG00YKLQQw6AFBZkxCNqEI8ul5WZ7AyB22isWtLkSa6mHPQl4
	 Ij8koKs3WuPvZ1aXw0dfiJ+lOp1/AZXgv4qQdPDKZLzui/mdn/Zkl57O7l7VfVdggb
	 WWmxqDxST9HkA==
Message-ID: <sashiko-outbox-278224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v14 11/15] virtio_net: validate checksum
 metadata behind NSH headers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217165415.20980-12-zakinko@snowrabbit.org>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
 <20261217165415.20980-12-zakinko@snowrabbit.org>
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
- [Medium] virtio_net: virtio_net_nsh_l3_start() skips NSH version check
--

commit e540897aaa2c1482d58ec0856290672c55545dca
Author: Showta Ishizaki <zakinko@snowrabbit.org>

virtio_net: validate checksum metadata behind NSH headers

This commit teaches virtio_net_csum_partial_ok() to skip NSH headers before
locating the L3/L4 headers, and accepts skb->protocol =3D=3D htons(ETH_P_NS=
H)
in virtio_net_l3_start() when no Ethernet header is present.

> diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> index f002c556004c5..485caa7ddd0df 100644
> --- a/include/linux/virtio_net.h
> +++ b/include/linux/virtio_net.h

[ ... ]

> @@ -114,6 +116,37 @@ static inline bool virtio_net_hdr_validate_disabled(=
struct sk_buff *skb)
>  	return disabled;
>  }
> =20
> +/* nsh_gso_segment() gives up once the GSO recursion count passes
> + * IP_TUNNEL_RECURSION_LIMIT, and the IP header behind NSH counts too.
> + */
> +#define VIRTIO_NET_NSH_MAX_DEPTH	4
> +
> +/* Skip NSH headers as nsh_gso_segment() does, to the IP header behind
> + * them.  An Ethernet frame or MPLS behind NSH is not followed.
> + */
> +static inline bool
> +virtio_net_nsh_l3_start(struct sk_buff *skb, int *nhoff, __be16 *proto)
> +{
> +	int depth;
> +
> +	for (depth =3D 0; *proto =3D=3D htons(ETH_P_NSH); depth++) {
> +		const struct nshhdr *nsh;
> +		unsigned int len;
> +
> +		if (depth =3D=3D VIRTIO_NET_NSH_MAX_DEPTH)
> +			return false;
> +		if (!pskb_may_pull(skb, *nhoff + NSH_BASE_HDR_LEN))
> +			return false;
> +		nsh =3D (const struct nshhdr *)(skb->data + *nhoff);
> +		len =3D nsh_hdr_len(nsh);
> +		if (len < NSH_BASE_HDR_LEN)
> +			return false;
> +		*proto =3D tun_p_to_eth_p(nsh->np);
> +		*nhoff +=3D len;
> +	}
> +	return true;
> +}

[Severity: Medium]
Should virtio_net_nsh_l3_start() check nsh_get_ver(nsh) =3D=3D 0?

RFC 8300 requires NSH version 0 (top two bits 0b00), whereas IPv4 (0x4x) and
IPv6 (0x6x) headers both have nsh_get_ver() =3D=3D 1.  Because
virtio_net_l3_start() trusts skb->protocol =3D=3D htons(ETH_P_NSH) when has=
_eth
is false, skipping the version check lets a raw IP packet be parsed as NSH.

An AF_PACKET sender with PACKET_VNET_HDR and sll_protocol =3D htons(ETH_P_N=
SH)
on an IFF_TUN | IFF_NO_PI device can craft a raw IPv6 packet whose leading
bytes decode as an NSH header with nsh->np =3D TUN_P_IPV4 followed by a fake
IPv4 header inside the IPv6 addresses, passing virtio_net_csum_partial_ok().

This leaves CHECKSUM_PARTIAL pointing at an attacker-chosen offset such as
the real IPv6 destination address or L4 port.  After egress hooks inspect
the original packet, validate_xmit_skb() overwrites those two bytes via
skb_checksum_help() before tun_put_user() drops skb->protocol under IFF_NO_=
PI.

Checking nsh_get_ver(nsh) !=3D 0 in virtio_net_nsh_l3_start(), as parse_nsh=
()
does in net/openvswitch/flow.c, avoids this parser mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217165415.2098=
0-1-zakinko@snowrabbit.org?part=3D11
