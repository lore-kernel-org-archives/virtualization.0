Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612970;
	b=jJCA31MmHSgS1ZYVwTW7FGL5eWHdvbn2QC8IkK7VSNEm5dzPemNyeyXbQoceUFGtQpMu
	 McUCH4tWo24gRgp+dEWG5B8FXNikyoa9JTyG3nogi4y0s3ivy6/p7sHdeVqhC378WQPdh
	 qcAmUkHJ0AR3BQF0iLOOyPfE6rem34p29KUWK3Ixu8IzqGAcQGzxt4yQ6vomv2u8451ol
	 BCJKWoyBEiasc7xBdxDUCA1ueqoCfmdNgoOuylTJ8SERnMf0jod1xzq9UvnyrOkxrhrWx
	 yy9KvL6QToTqe/gD//n7rAmd5EHRZK2kTLUM9V7atMnr5f9rGHIgSEym0ZUF8/r5wxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612970;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XZDU9Ife6hqJ97xDm2i5uyc9u/S+u37EeuGLGmQ6Jug=;
	b=ykX6WCNgZ0WOY70mm1YFtHOdPiBF4NuahUjPVFZXtaNcMIEKN3xgltjh+VgVfPitFKZY
	 MSNiZr2kMotwgaKh/CfBcce9JQvRMephfhkfojy15gysqnWrbKy+BVjHRLZY+6ca7tdKm
	 1dlX1J+yGGvoDG2pphTGS9Pms4IiZgzQjcDKRqdZmyn/9wGAXvadPmZRwq/BNeLkH0ump
	 f0Xtt10u0TyQoUACD5EybYe+bOayFFymf8L//cNwQkbkvOH40ZmF8yEEuWmUwUnVH5YaS
	 Z9Lxat4hpu30lCzOC2AnBkmjbMXzNxaSLexFUEjBMp6Qzo0hitNJ5pj2E5DXmTJqkug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ioB/2CIK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D199606A32D
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 16:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ioB/2CIK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6D771F000DE;
	Fri, 18 Dec 2026 16:56:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612969;
	bh=XZDU9Ife6hqJ97xDm2i5uyc9u/S+u37EeuGLGmQ6Jug=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ioB/2CIKTY+0BEFsB3oPXCfCp7LBnZtFMomcV63LcHukxjx4UfDkbMBcDpz2GkRZl
	 5m0KvhPIFFR6YxoHirTrU31XcsbVYl4XpBrO+IbuFjaT/vx8hMYHdBxj8AhSPDlq4x
	 ALkFiprg+bi/mrDKu2JV1Vxa+M84jHy/YqOEDvIWG56ZYtwg0kePGQ6kMfRk74+Hpd
	 NASlJGQTDAlvgiCYLinUEGh8MQ8j3u41bp8a2cBOcnndMyvqvpaJ6UODg/zT7N0Tm3
	 i9xhtOWxEn23qgd5WebjsNgueKTA8uoCVtnjlrWO6LNQMaLSHG5IpZR1p2ihupT3MJ
	 V5USm2NSDJeUQ==
Message-ID: <sashiko-outbox-278225@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v14 12/15] virtio_net: check inner_nh_offset
 against the tunnel header
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217165415.20980-13-zakinko@snowrabbit.org>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
 <20261217165415.20980-13-zakinko@snowrabbit.org>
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
Date: Fri, 18 Dec 2026 16:56:09 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] virtio_net: dropping nested UDP tunnels breaks double
  encapsulation GSO
- [High] virtio_net: VXLAN-to-GENEVE header confusion in
  virtio_net_udp_tnl_hdr_inner()
- [Medium] virtio_net: GENEVE/VXLAN heuristics falsely drop AMT and
  MPLS-over-UDP GSO
- [Medium] virtio_net: virtio_net_udp_tnl_hdr_inner() skips IP check
  after TEB
- [Medium] virtio_net: exact UDP length check in
  virtio_net_ip_hdr_whole() bypassed
- [Medium] virtio_net: TEB parse failure in
  virtio_net_udp_tnl_hdr_inner() bypasses check
- [Medium] virtio_net: VXLAN-GBP check uses VXLAN_GBP_MASK instead of
  VXLAN_GBP_USED_BITS
- [Medium] virtio_net: missing BIG TCP zero-length handling in tunnel
  offset checks
- [Medium] virtio_net: GENEVE OAM flag bypasses
  virtio_net_tnl_inner_nh_check()
--

commit 425976396647017a90eff5c984cb19ca4a931050
Author: Showta Ishizaki <zakinko@snowrabbit.org>

virtio_net: check inner_nh_offset against the tunnel header

This commit validates inner_nh_offset in virtio_net_hdr_tnl_to_skb() against
the tunnel header behind the outer UDP header for VXLAN, GENEVE, and bareud=
p,
while falling back to frame-length checks for GSO packets using other UDP
tunnel headers.

> diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> index 485caa7ddd0df..c51cd49f36adc 100644
> --- a/include/linux/virtio_net.h
> +++ b/include/linux/virtio_net.h

[ ... ]

> @@ -316,6 +318,141 @@ virtio_net_csum_partial_ok_at_offset(struct sk_buff=
 *skb, u8 hdr_gso_type,
>  	}
>  }

[ ... ]

> +	if (flags =3D=3D VXLAN_HF_VNI) {
> +		*proto =3D htons(ETH_P_TEB);
> +	} else if (flags & VXLAN_HF_GBP &&
> +		   (flags & ~(VXLAN_HF_GBP | cpu_to_be32(VXLAN_GBP_MASK))) =3D=3D
> +		   VXLAN_HF_VNI) {
> +		*proto =3D htons(ETH_P_TEB);

[Severity: Medium]
Should this GBP check use VXLAN_GBP_USED_BITS instead of VXLAN_GBP_MASK?

vxlan_nl2conf() configures a VXLAN-GBP device with
used_bits.vx_flags |=3D VXLAN_GBP_USED_BITS, which allows all 24 lower flag
bits (0x00ffffff), whereas VXLAN_GBP_MASK only covers 0x0048ffff.

A VXLAN-GBP packet with any bit in 0x00b70000 set is accepted and
decapsulated by vxlan_rcv(), yet virtio_net_vxlan_inner() returns false.
virtio_net_tnl_inner_nh_check() then returns 0, letting GSO packets bypass
the inner_nh_offset check via virtio_net_tnl_unknown_ok() and demoting
non-GSO packets to software checksum completion.

[ ... ]

> +static inline bool virtio_net_geneve_inner(struct sk_buff *skb,
> +					   unsigned int *off, __be16 *proto)
> +{
> +	const struct genevehdr *gnvh;
> +
> +	if (!pskb_may_pull(skb, *off + sizeof(*gnvh)))
> +		return false;
> +	gnvh =3D (const void *)(skb->data + *off);
> +	if (gnvh->ver !=3D 0 || gnvh->oam)
> +		return false;

[Severity: Medium]
Does rejecting gnvh->oam here let a sender bypass
virtio_net_tnl_inner_nh_check() on any GENEVE GSO packet?

Unlike geneve_gro_receive(), geneve_udp_encap_recv() only checks
geneveh->ver !=3D GENEVE_VER, and geneve_rx() still decapsulates and delive=
rs
packets with gnvh->oam set.  Setting gnvh->oam makes
virtio_net_tnl_inner_nh_check() return 0 instead of -EINVAL, so
virtio_net_hdr_tnl_to_skb() falls back to virtio_net_tnl_unknown_ok() and
accepts a spoofed inner_nh_offset with CHECKSUM_PARTIAL.

> +	*off +=3D sizeof(*gnvh) + gnvh->opt_len * 4;
> +	*proto =3D gnvh->proto_type;
> +	return true;
> +}

[Severity: Medium]
Can these GENEVE and VXLAN-GBP parsers misidentify AMT and MPLS-over-UDP
headers and drop valid GSO packets?

amt_send_multicast_data() writes wire bytes 0x06 0x00 right after the UDP
header, which parses as GENEVE ver =3D=3D 0, opt_len =3D=3D 6, oam =3D=3D 0=
.  For an AMT
IPv6 GSO packet whose first two bytes are 0x65 0x58 (ETH_P_TEB),
virtio_net_geneve_inner() and virtio_net_skip_teb() succeed with the wrong
offset, so virtio_net_tnl_inner_nh_check() returns -EINVAL instead of 0 and
drops the packet rather than calling virtio_net_tnl_unknown_ok().

The same false drop happens for MPLS-over-UDP labels whose bytes collide
with GENEVE (such as 0x00 0x01 0x65 0x58) or with VXLAN-GBP (0x88 followed
by 0x00, 0x08, 0x40, or 0x48 and a zero byte at offset 7).

[ ... ]

> +	if (!virtio_net_vxlan_inner(skb, off, proto) &&
> +	    !virtio_net_geneve_inner(skb, off, proto))
> +		return false;

[Severity: High]
Can a valid VXLAN header fall through virtio_net_vxlan_inner() and be
misinterpreted as GENEVE?

On a VXLAN-GBP device, VXLAN_GBP_USED_BITS clears all lower 24 bits of
cfg->reserved_bits.vx_flags, so vxlan_rcv() accepts an 8-byte header with
vx_flags =3D cpu_to_be32(0x08000800) (VXLAN_HF_VNI set, VXLAN_HF_GBP clear,
low 16 bits equal to ETH_P_IP) and strips only VXLAN_HLEN.
virtio_net_vxlan_inner() rejects that header because flags !=3D VXLAN_HF_VNI
and VXLAN_HF_GBP is clear, falling through to virtio_net_geneve_inner().

virtio_net_geneve_inner() then reads byte 0 (0x08) as ver =3D=3D 0, opt_len=
 =3D=3D 8
(32 bytes of options) and bytes 2..3 as proto_type =3D htons(ETH_P_IP),
advancing *off 32 bytes inside the real inner Ethernet frame.
virtio_net_tnl_inner_nh_check() returns 1 for a spoofed inner_nh_offset,
retaining CHECKSUM_PARTIAL and skb->encapsulation at an attacker-chosen
offset on both GSO and non-GSO packets.

> +	if (*proto =3D=3D htons(ETH_P_TEB))
> +		return virtio_net_skip_teb(skb, off, proto);

[Severity: Medium]
Should a virtio_net_skip_teb() failure here return -EINVAL rather than
falling back to the unknown-tunnel path?

Once virtio_net_vxlan_inner() or virtio_net_geneve_inner() has identified
the tunnel header as VXLAN or GENEVE carrying ETH_P_TEB, returning false
when the inner Ethernet frame has more than VLAN_MAX_DEPTH VLAN tags (or is
truncated) makes virtio_net_tnl_inner_nh_check() return 0.
virtio_net_hdr_tnl_to_skb() then falls back to virtio_net_tnl_unknown_ok()
and accepts a spoofed inner_nh_offset on GSO packets, while vxlan_rcv() and
geneve_rx() still decapsulate frames with more than 8 VLAN tags.

> +	return *proto =3D=3D htons(ETH_P_IP) || *proto =3D=3D htons(ETH_P_IPV6);
> +}

[Severity: Medium]
Doesn't returning virtio_net_skip_teb() directly on the line above skip this
IP EtherType check?

For a VXLAN or GENEVE GSO packet carrying Ethernet over MPLS or NSH over IP,
virtio_net_skip_teb() returns true with *proto set to ETH_P_MPLS_UC or
ETH_P_NSH, so virtio_net_tnl_inner_nh_check() returns -EINVAL and drops the
packet instead of falling back to virtio_net_tnl_unknown_ok().  Skipping
this check also lets false-positive ETH_P_TEB matches on AMT or
MPLS-over-UDP succeed for arbitrary EtherType bytes.

[ ... ]

> @@ -744,6 +881,121 @@ virtio_net_ip6_final_dst(struct sk_buff *skb, unsig=
ned int nhoff,
>  			     dst, sizeof(*dst));
>  }

[ ... ]

> +	/* 16 bits: the length of a GSO packet wraps, see
> +	 * __skb_udp_tunnel_segment().
> +	 */
> +	return (u16)(ntohs(ip6h->payload_len) + sizeof(*ip6h) + sizeof(*uh)) =
=3D=3D
> +	       ntohs(uh->len);
> +}

[Severity: Medium]
Can a sender bypass this exact length check on bareudp IPv6 GSO packets?

ip6_rcv_core() accepts any packet with payload_len + sizeof(*ip6h) <=3D
skb->len and trims trailing bytes via pskb_trim_rcsum().  Setting
ip6h->payload_len to the per-segment payload length (or adding trailing
padding in uh->len) makes virtio_net_ip_hdr_whole() return false, so
virtio_net_tnl_inner_nh_check() returns 0 and virtio_net_hdr_tnl_to_skb()
accepts a spoofed inner_nh_offset via virtio_net_tnl_unknown_ok() while
ip6_rcv_core() still accepts every segment.

> +static inline int
> +virtio_net_tnl_inner_nh_check(struct sk_buff *skb, unsigned int outer_th,
> +			      unsigned int inner_nh, __be16 inner_proto)
> +{
> +	unsigned int off;
> +	__be16 proto;
> +
> +	if (!virtio_net_udp_tnl_hdr_inner(skb, outer_th, &off, &proto))
> +		return 0;
> +	if (off =3D=3D inner_nh && proto =3D=3D inner_proto)
> +		return 1;
> +	/* One nibble is all that said "an IP header right behind the UDP
> +	 * header", and other headers start with it: an MPLS label from
> +	 * 0x40000 on, a GENEVE header of a version to come.
> +	 */
> +	if (off =3D=3D outer_th + sizeof(struct udphdr) &&
> +	    !virtio_net_ip_hdr_whole(skb, outer_th, off, proto))
> +		return 0;
> +	return -EINVAL;
> +}

[Severity: High]
Won't returning -EINVAL here drop valid double-encapsulated VXLAN and GENEVE
GSO packets?

When a double-encapsulated VXLAN or GENEVE packet is built with
NETIF_F_GSO_PARTIAL (vxlan_build_skb() / geneve_build_skb() ->
udp_tunnel_handle_partial()), validate_xmit_skb() has already set the
intermediate IP and UDP headers to per-segment wire lengths and kept
skb->inner_network_header at the innermost IP header.
__skb_udp_tunnel_segment() then produces valid wire segments, contrary to
the comment above, which double_udp_encap.sh tests.

The same regression hits GENEVE GRO with IFLA_GENEVE_GRO_HINT, where
geneve_gro_complete() -> geneve_sk_gro_hint_off() advances past
gro_hint->nested_hdr_len to the innermost IP header and
geneve_post_decap_hint() fixes up nested lengths on receive.  Because
virtio_net_udp_tnl_hdr_inner() only parses the outermost tunnel header, off
points to the middle network header instead of inner_nh and these packets
are dropped with -EINVAL.

[ ... ]

> +	left =3D skb->len - inner_nh;
> +	if (inner_proto =3D=3D htons(ETH_P_IP)) {
> +		iph =3D (const void *)(skb->data + inner_nh);
> +		len =3D ntohs(iph->tot_len);
> +		return len >=3D iph->ihl * 4 && len <=3D left;
> +	}

[Severity: Medium]
Does this reject IPv4 BIG TCP GSO packets over unfollowed UDP tunnels?

For IPv4 BIG TCP packets over 64 KiB, iph_set_totlen() sets iph->tot_len =
=3D 0
and ip_rcv_core() uses iph_totlen(), which treats tot_len =3D=3D 0 as
skb->len - nhoff for TCP GSO.  Unlike the IPv6 branch below, this requires
len >=3D iph->ihl * 4 and drops valid IPv4 BIG TCP GSO packets with -EINVAL.

Similarly, virtio_net_ip_hdr_whole() checks exact 16-bit equality against
uh->len, which fails when ip6h->payload_len is 0 (IPv6 BIG TCP) or when
udp_set_len() sets uh->len to 0 for datagrams over 64 KiB, causing
virtio_net_tnl_inner_nh_check() to return 0 instead of -EINVAL on a spoofed
inner_nh_offset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217165415.2098=
0-1-zakinko@snowrabbit.org?part=3D12
