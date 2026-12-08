Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752271;
	b=Ekhy+6AfOW46K7XQHP95V9koShIywjZCZriK7pDOE51AJtMsdtka7IxH9RzBscHPhBGs
	 lt4IScjda1PppjoUDt+HT5q+XZGi9o6lcfKa8/lA1D1iS5d9/WjjNk7NzcmlQ3nM9bzJB
	 DVl0C3PdeZdV5UkVUfE41cEUuZCjeXij/Bdml3CoCloo3UIw+togrsrG5MNiUldNM39oR
	 iGflw0UDbmB+mmxKqNxEbFkfcK05MzGVOpUvb1fcRkf9/GEF21IYX1r/kgszDrIVuAugM
	 G4mmVqVI1UouZ9hF/TZ6upQgVB3VojZZGH5pgPaPyH29p+xBqZEq4sq+UvIJYvnFqkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752271;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3OmccGzALQGuNWMUlsBvRtnToTtwd178wA1L9b14R0M=;
	b=Ff6uIGuxr9gKr3SvtJzCdXyPeKEvHKb73nuIEsTJimOFeQYMhHaUgUCGVqYF3B6gTp/Y
	 /YI6RMB5kgL+DEFCQxJtN2HPjg2tczsqhbvEVml+77xody/K9WgkJj53qGbrebTV9pA9R
	 llQaVxxr0QwO+IlAliMfckEl2WSBctb2u6SoArVu0nKPz6xE0RakRe6Iq6I4yGwkZ6V45
	 Y9T5UohngoAqo/zGipwoP8q2BPsdT8QKRVhv2pQfdV9WbsHlF8tdrFQ961208f2Vc64kL
	 v0poTs9YVTaeegqRG6PyaANbC59NZUqVjWB5vWj0b32VTf7DWf4tou+0q2UgyhIw+xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XVi0B2Hq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28AD9606A31D
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 17:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XVi0B2Hq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFFE11F00A11;
	Tue,  8 Dec 2026 17:51:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752271;
	bh=3OmccGzALQGuNWMUlsBvRtnToTtwd178wA1L9b14R0M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XVi0B2HqbIJahYN4MR3inxz06MmsHzgAp+KC+FD5ILpHaRoGEqwHbzz2DNpWGO8SX
	 SyPp37Qb8XbSoRnnKOWFeUa3Sbu2KRQ4xMWwWG+WUNa3ibfB0tAqQtnHAS4Ub5+qbL
	 i1D12dUh+NdZ9pS0oa4LOhvvMZbQHb0TkOzz/BczGo5zCq8VRIiCj3UDzP7E8bF2ta
	 tdOezqxA1DHMyviOfT16ipkXCGrPG01DeApeuStEkAbGp6cJGQTSSlrZn1+uSZejTx
	 wpa/+EtVNesrCpeQDfOBQIooe57XfSt7fzgminNCqi8eNxJ+eFWqeiu0iuoDs9exdE
	 3+EHAvcu8B3eQ==
Message-ID: <sashiko-outbox-257197@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v12 5/7] net: virtio: compute the outer checksum
 of non-GSO tunnel packets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207.rfcv12.87594.5.zakinko@snowrabbit.org>
References: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>
 <20261207.rfcv12.87594.5.zakinko@snowrabbit.org>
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
Date: Tue, 08 Dec 2026 17:51:10 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: virtio: return positive status on tunnel outer csum
  fallback
- [Medium] net: virtio: virtio_net_hdr_tnl_to_skb() leaves
  skb->encapsulation set
- [Low] net: virtio: redundant outer header parsing in
  virtio_net_tnl_set_outer_csum()
- [Low] net: virtio: virtio_net_ip6_final_dst() ignores subsequent
  Routing headers
--

commit ad66d697f92aa916a249d23ca84d24412dee9014
Author: Showta Ishizaki <zakinko@snowrabbit.org>

net: virtio: compute the outer checksum of non-GSO tunnel packets

This commit adds virtio_net_tnl_set_outer_csum() and
virtio_net_ip6_final_dst() to compute the outer UDP checksum of non-GSO
UDP tunnel packets when VIRTIO_NET_HDR_F_UDP_TUNNEL_CSUM is set, using
local checksum offload or a full software checksum when inner checksum
metadata mismatches or LCO preconditions do not hold.

> diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> index 043590447f8da..cc8d45286b25e 100644
> --- a/include/linux/virtio_net.h
> +++ b/include/linux/virtio_net.h

[ ... ]

> @@ -573,6 +576,134 @@ virtio_net_tnl_offsets_ok(struct sk_buff *skb, bool=
 has_eth, bool outer_isv6,
>  	return ip_proto =3D=3D IPPROTO_UDP && outer_th =3D=3D thoff;
>  }
> =20
> +/* RFC 8200 8.1: with a Routing header the pseudo-header carries the
> + * final destination, which at the sender is the last element of that
> + * header.  A type 2 header has one address (RFC 6275 6.4.1) and the
> + * segment routing header lists the last segment first (RFC 8754 2), so
> + * for both it is the address behind the fixed part.  Other types are
> + * not followed.
> + */
> +static inline int
> +virtio_net_ip6_final_dst(struct sk_buff *skb, unsigned int nhoff,
> +			 struct in6_addr *dst)
> +{
> +	const struct ipv6_rt_hdr *rh;
> +	int flags =3D IP6_FH_F_SKIP_RH;
> +	struct ipv6_rt_hdr _rh;
> +	unsigned int off =3D nhoff;
> +	int ret;
> +
> +	BUILD_BUG_ON(offsetof(struct rt2_hdr, addr) !=3D
> +		     offsetof(struct ipv6_sr_hdr, segments));
> +
> +	/* IP6_FH_F_SKIP_RH: a header with no segments left names no
> +	 * other destination than the IPv6 header does.
> +	 */
> +	ret =3D ipv6_find_hdr(skb, &off, NEXTHDR_ROUTING, NULL, &flags);
> +	if (ret =3D=3D -ENOENT)
> +		return skb_copy_bits(skb, nhoff +
> +				     offsetof(struct ipv6hdr, daddr),
> +				     dst, sizeof(*dst));
> +	if (ret < 0)
> +		return -EINVAL;
> +
> +	rh =3D skb_header_pointer(skb, off, sizeof(_rh), &_rh);
> +	if (!rh)
> +		return -EINVAL;
> +	if (rh->type !=3D IPV6_SRCRT_TYPE_2 && rh->type !=3D IPV6_SRCRT_TYPE_4)
> +		return -EINVAL;
> +	if (ipv6_optlen(rh) < sizeof(struct rt2_hdr))
> +		return -EINVAL;
> +
> +	return skb_copy_bits(skb, off + offsetof(struct rt2_hdr, addr),
> +			     dst, sizeof(*dst));
> +}

[Severity: Low]
Can virtio_net_ip6_final_dst() pick the wrong destination address when an
IPv6 packet carries more than one Routing header with segments_left > 0?

ipv6_find_hdr() stops at the first matching NEXTHDR_ROUTING header, while
virtio_net_l4_start() walks past multiple Routing headers.  If a packet
has an SRH prepended ahead of another active Routing header (for example
via __seg6_do_srh_inline()), the first header only holds an intermediate
address, so the outer UDP checksum is computed with the wrong destination
or an unsupported later Routing header type is not rejected.

Walking the remaining extension headers to update dst from every active
Routing header (or rejecting packets with more than one active Routing
header) would handle this.

[ ... ]

> +static inline int
> +virtio_net_tnl_set_outer_csum(struct sk_buff *skb, bool has_eth,
> +			      bool outer_isv6, unsigned int outer_th)
> +{
> +	struct in6_addr daddr6;
> +	unsigned int thoff;
> +	struct udphdr *uh;
> +	int ip_proto, nhoff;
> +	__be16 proto;
> +	__wsum csum;
> +	int len, err;
> +
> +	/* virtio_net_tnl_offsets_ok() has passed; this finds nhoff. */
> +	if (!virtio_net_l3_start(skb, has_eth, &nhoff, &proto) ||
> +	    !virtio_net_l4_start(skb, nhoff, proto, &thoff, &ip_proto))
> +		return -EINVAL;

[Severity: Low]
Can virtio_net_tnl_offsets_ok() return nhoff instead of re-parsing the
outer L3 and L4 headers here?

virtio_net_tnl_offsets_ok() already runs virtio_net_l3_start() and
virtio_net_l4_start(), and thoff and ip_proto are unused here.

Similarly, virtio_net_ip6_final_dst() calls ipv6_find_hdr() and
skb_copy_bits() even when outer_th =3D=3D nhoff + sizeof(struct ipv6hdr)
guarantees there are no IPv6 extension headers.  In
virtio_net_hdr_tnl_to_skb(), SKB_GSO_UDP_TUNNEL{,_CSUM} is also set in
gso_type unconditionally only to be cleared right below when
!skb_is_gso(skb).

[ ... ]

> +	if (skb->ip_summed =3D=3D CHECKSUM_PARTIAL &&
> +	    ((skb_checksum_start_offset(skb) - outer_th) & 1 ||
> +	     outer_th + len !=3D skb->len)) {
> +		err =3D skb_checksum_help(skb);
> +		if (err)
> +			return err;
> +		uh =3D (struct udphdr *)(skb->data + outer_th);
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
> +
> +	if (outer_isv6) {
> +		const struct ipv6hdr *ip6h =3D (void *)(skb->data + nhoff);
> +
> +		uh->check =3D udp_v6_check(len, &ip6h->saddr, &daddr6, csum);
> +	} else {
> +		const struct iphdr *iph =3D (void *)(skb->data + nhoff);
> +
> +		uh->check =3D udp_v4_check(len, iph->saddr, iph->daddr, csum);
> +	}
> +	if (uh->check =3D=3D 0)
> +		uh->check =3D CSUM_MANGLED_0;
> +
> +	return 0;
> +}

[Severity: Medium]
Should virtio_net_tnl_set_outer_csum() return a positive value when it
falls back to skb_checksum_help()?

virtio_net_hdr_tnl_to_skb() documents returning >0 when the checksum is
completed in software, and callers such as tun_get_user() and
tun_xdp_one() rely on that to increment tun->rx_csum_sw.  When a padded
non-GSO tunnel frame hits skb_checksum_help() here, returning 0 leaves
software checksum fallbacks unaccounted.

Returning 1 when skb_checksum_help() runs (and checking err < 0 on the
mismatch path in virtio_net_hdr_tnl_to_skb()) would keep the contract
consistent.

[ ... ]

> @@ -681,6 +824,25 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
>  	skb->inner_mac_header =3D inner_nh + skb_headroom(skb);
>  	skb->transport_header =3D outer_th + skb_headroom(skb);
>  	skb->encapsulation =3D 1;
> +
> +	if (!skb_is_gso(skb)) {
> +		/* Too small to segment.  Senders do tag small packets with
> +		 * GSO headers, e.g. packetdrill sets gso_type and gso_size
> +		 * with --mss, whatever the packet size.  Nothing consumes
> +		 * the seed the sender left in the outer uh->check without
> +		 * GSO, so compute the outer checksum if one was asked for.
> +		 */
> +		skb_shinfo(skb)->gso_type &=3D ~(SKB_GSO_UDP_TUNNEL_CSUM |
> +					       SKB_GSO_UDP_TUNNEL);
> +		if (hdr->flags & VIRTIO_NET_HDR_F_UDP_TUNNEL_CSUM) {
> +			ret =3D virtio_net_tnl_set_outer_csum(skb, has_eth,
> +							    outer_isv6,
> +							    outer_th);
> +			if (ret)
> +				return ret;
> +		}
> +	}
> +
>  	return 0;
>  }

[Severity: Medium]
Should skb->encapsulation be cleared when !skb_is_gso(skb) and
virtio_net_tnl_set_outer_csum() completes the checksum in software?

When a padded or odd-offset non-GSO tunnel packet hits skb_checksum_help(),
skb->ip_summed becomes CHECKSUM_NONE while skb->encapsulation remains 1.
This violates the invariant enforced by iptunnel_handle_offloads(), causing
downstream paths such as skb_mpls_push() to reject the packet with -EINVAL
or mlx4_en_xmit() to enable inner checksum offload on a CHECKSUM_NONE
frame.

Clearing skb->encapsulation when skb->ip_summed !=3D CHECKSUM_PARTIAL keeps
LCO working while matching the mismatch path above.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207.rfcv12.875=
94.0.zakinko@snowrabbit.org?part=3D5
