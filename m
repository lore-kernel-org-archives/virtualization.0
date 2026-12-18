Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612970;
	b=sGYjxT8oBWwcvj7aKkQ2HF2Umbw3uoByGMWWv9LC1zuUr7c87qfyQqMlRSYYc5vmNGrg
	 Y2SOsApUO9HeuY7oIZGcUUFm1xVdeBmYvMjk02F0e5TchKq4AVppg+VDz4sUfzAyUvEvh
	 48TtDKEEghqO/2fDsmus4JSmKhnsy9jGdtgrbDwUjnuroDAMePl4no+gfiqWiFTWiSQpD
	 mVbAo08edEDOCGt5iXLGEDcj8Gozms2imyuJQhJndSGDrPdfzwZ9ISo93CDorDxjXFG+5
	 ZBRMQkrH6M01sOZeaWnCv50j4Ssoa6nLgeCZpY0tuChJPai6LH0JGQchjPEWtdcEJ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612970;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TDZFDdCxrZ6YVo6tDRMhSzuF+mfZV0UfkqXnSu33pP0=;
	b=CmebEvAiO4DVtnSeUCmeBFggkcJVcJaLBr395gj1LBbjNSm2k1KFXEjXOHS3WySNzaaD
	 TrrEkhZfz35M+I/TN6vr1FargZoaXmH03rTW8mMLAeerFeB02LjZZMZMe1dR23O3o2x9G
	 l1zDdHqI03RkOctPjqgxTy/HzeuUSLuvvrTO5mqpDap6qQm+EWIBDT5O02IuXIxWftIWi
	 dKPlgnVXzLFIFHemzisW/KVu8n4MtNXjcYFLRmrdlGR/x01E6V6wQlgP5op6+93JfqxUV
	 wNmZ9AKHRq59gAHMkK8aL7GHDYrSsUPk7DHydEMbfLRcCqXxA9ssOVrIj4LVhtxE5Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+EgwYPi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD14606A333
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 16:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+EgwYPi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 609481F000DB;
	Fri, 18 Dec 2026 16:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612970;
	bh=TDZFDdCxrZ6YVo6tDRMhSzuF+mfZV0UfkqXnSu33pP0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a+EgwYPi2+Es5WMniQv5GdGs9dwqSXScPSvmyL65cR0EDTGSy105FN+hLnYGKn2ck
	 N7O+FJvdqKvBdarEnQve0+qfRO75lB/C0MJz8J3lQXuvjzA9PxmYQYF5fuD6FbZ/zH
	 NNruApqxVib0obvGEsIQkbwGRCmmh2MsKkBMyO3W/G90wRX/iOzmbGwrvKG3/Y+hfz
	 /lmZFuCB47fDb+iQ4haoww/yY3vIU8PJWHPubp1AHPxbIUMzToZfWElMWLm+75XKAu
	 /GSQqsL3mcMWxixyP2Ghnz/rsYpGBX5jRl7RQegPwrLvSJ3qaIrl00n9cNHLIegbRu
	 2WiHOvvQBtWJQ==
Message-ID: <sashiko-outbox-278226@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v14 13/15] virtio_net: accept the inner checksum
 of plain encapsulated packets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217165415.20980-14-zakinko@snowrabbit.org>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
 <20261217165415.20980-14-zakinko@snowrabbit.org>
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
Date: Fri, 18 Dec 2026 16:56:10 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] virtio_net: virtio_net_encap_inner() ignores IP header
  lengths in min_end
- [Low] virtio_net: inner TCP header length checked against skb->len,
  not min_end
- [Low] virtio_net: port-based UDP tunnel heuristic allows payload csum
  mutation
--

commit 27c31efc308dea3b9ba45e7027a71c59f1dc7336
Author: Showta Ishizaki <zakinko@snowrabbit.org>

virtio_net: accept the inner checksum of plain encapsulated packets

This commit extends virtio_net_csum_partial_ok() to follow up to two levels
of IPIP, GRE, and IANA-port VXLAN or GENEVE encapsulation for non-GSO
packets whose csum_start lies past the outer transport header.

> diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> index c51cd49f36adc..9b899f668af65 100644
> --- a/include/linux/virtio_net.h
> +++ b/include/linux/virtio_net.h

[ ... ]

> @@ -407,8 +432,42 @@ static inline bool virtio_net_geneve_inner(struct sk=
_buff *skb,
>  }
> =20
>  /* Where does the tunnel header behind the UDP header at @th put the
> - * inner network header of a packet the sender says is a UDP tunnel (a
> - * tunnel GSO type in the virtio header)?  The port does not say what
> + * inner network header?  Only the IANA ports of VXLAN and GENEVE are
> + * known.  Returns 1 with *@off and *@proto set, 0 for another port,
> + * -EINVAL if the tunnel header is truncated or not one that is followed
> + * here.
> + */
> +static inline int virtio_net_udp_tnl_inner(struct sk_buff *skb,
> +					   unsigned int th, unsigned int *off,
> +					   __be16 *proto)
> +{
> +	const struct udphdr *uh;
> +
> +	*off =3D th + sizeof(*uh);
> +	if (!pskb_may_pull(skb, *off))
> +		return -EINVAL;
> +	uh =3D (const void *)(skb->data + th);
> +
> +	switch (ntohs(uh->dest)) {
> +	case IANA_VXLAN_UDP_PORT:
> +		if (!virtio_net_vxlan_inner(skb, off, proto, false))
> +			return -EINVAL;
> +		break;
> +	case GENEVE_UDP_PORT:
> +		if (!virtio_net_geneve_inner(skb, off, proto))
> +			return -EINVAL;
> +		break;
> +	default:
> +		return 0;
> +	}

[Severity: Low]
Can matching uh->dest against IANA_VXLAN_UDP_PORT and GENEVE_UDP_PORT leave
CHECKSUM_PARTIAL set inside a non-tunnel UDP payload?

An untrusted guest can send a regular UDP packet to port 4789 or 6081 whose
payload mimics a plain VXLAN or GENEVE header and inner IP/L4 headers.
Because encapsulation is inferred solely from packet bytes, CHECKSUM_PARTIAL
survives host firewall or BPF hooks and egress completion mutates 2 bytes.

[ ... ]

> @@ -453,11 +512,72 @@ static inline bool virtio_net_udp_tnl_hdr_inner(str=
uct sk_buff *skb,
>  	return *proto =3D=3D htons(ETH_P_IP) || *proto =3D=3D htons(ETH_P_IPV6);
>  }
> =20
> +/* Where is the inner network header of an IPIP, IPv6-in-IP, GRE, or
> + * VXLAN or GENEVE (IANA port) packet whose transport header is at
> + * @th?  Each is worked out from the headers in the packet, not from
> + * anything the sender claims.
> + */
> +static inline bool virtio_net_encap_inner(struct sk_buff *skb,
> +					  unsigned int th, int ip_proto,
> +					  unsigned int *off, __be16 *proto,
> +					  unsigned int *end)
> +{
> +	const struct udphdr *uh;
> +	const __be16 *greh;
> +	unsigned int ulen;
> +	__be16 flags;
> +
> +	*end =3D skb->len;
> +	switch (ip_proto) {
> +	case IPPROTO_IPIP:
> +		*off =3D th;
> +		*proto =3D htons(ETH_P_IP);
> +		return true;
> +	case IPPROTO_IPV6:
> +		*off =3D th;
> +		*proto =3D htons(ETH_P_IPV6);
> +		return true;
> +	case IPPROTO_GRE:
> +		if (!pskb_may_pull(skb, th + 4))
> +			return false;
> +		greh =3D (const void *)(skb->data + th);
> +		flags =3D greh[0];
> +		/* As gre_parse_header(): no routing, version 0
> +		 * (RFC 2784 2.1); checksum, key and sequence number
> +		 * (RFC 2890) are 4 bytes each.
> +		 */
> +		if (flags & (GRE_VERSION | GRE_ROUTING))
> +			return false;
> +		*proto =3D greh[1];
> +		*off =3D th + 4 + (flags & GRE_CSUM ? 4 : 0) +
> +		       (flags & GRE_KEY ? 4 : 0) + (flags & GRE_SEQ ? 4 : 0);
> +		if (*proto =3D=3D htons(ETH_P_TEB))
> +			return virtio_net_skip_teb(skb, off, proto);
> +		return true;
> +	case IPPROTO_UDP:
> +		if (virtio_net_udp_tnl_inner(skb, th, off, proto) <=3D 0)
> +			return false;
> +		/* The length is from the frame: the datagram can end
> +		 * before the frame does, and what is behind it is not
> +		 * the inner packet.
> +		 */
> +		uh =3D (const void *)(skb->data + th);
> +		ulen =3D ntohs(uh->len);
> +		if (ulen < sizeof(*uh) || ulen > skb->len - th)
> +			return false;
> +		*end =3D th + ulen;
> +		return true;
> +	default:
> +		return false;
> +	}
> +}

[Severity: Medium]
Should min_end also be bounded by the enclosing IPv4 tot_len or IPv6
payload_len?

Neither virtio_net_l4_start() nor virtio_net_encap_inner() checks the IP
header length: IPIP, IPv6-in-IP, and GRE leave *end at skb->len, and UDP
only checks uh->len against skb->len - th.

An untrusted guest can send a non-GSO encapsulated frame with a short outer
IP length and fake inner headers in trailing L2 padding.  The frame keeps
CHECKSUM_PARTIAL pointing past the IP packet, allowing egress checksum
completion to mutate 2 trailing bytes after bridge, TC, or BPF inspection.

Folding each layer's IPv4 tot_len or non-zero IPv6 payload_len into min_end
would close this.

[ ... ]

> +	for (depth =3D 0; depth < VIRTIO_NET_ENCAP_MAX_DEPTH; depth++) {
> +		if (!virtio_net_encap_inner(skb, thoff, ip_proto, &inner,
> +					    &proto, &end) ||
> +		    !virtio_net_l4_start(skb, inner, proto, &thoff, &ip_proto))
> +			return false;
> +		min_end =3D min(min_end, end);
> +		if (skb_checksum_start_offset(skb) > thoff)
> +			continue;
> +		/* The checksum field is in the inner packet the outer
> +		 * headers describe, not behind it.
> +		 */
> +		return virtio_net_csum_partial_ok_l4(skb, hdr_gso_type, proto,
> +						     thoff, ip_proto) &&
> +		       skb_checksum_start_offset(skb) + skb->csum_offset +
> +		       sizeof(__sum16) <=3D min_end;
> +	}

[Severity: Low]
Does this accept an inner TCP header truncated to 18 or 19 bytes inside the
UDP datagram?

virtio_net_csum_partial_ok_l4() checks sizeof(struct tcphdr) (20 bytes)
against skb->len, while the check here only bounds up to the checksum field
(18 bytes).  With 1-2 bytes of trailing frame padding, a VXLAN or GENEVE
packet missing urg_ptr still retains CHECKSUM_PARTIAL at ingress.

Passing min_end into virtio_net_csum_partial_ok_l4() would close this
2-byte mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217165415.2098=
0-1-zakinko@snowrabbit.org?part=3D13
