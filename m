Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897964;
	b=iZFiXh/4fv8bFhOfUIHThEOIA5Q9tP2je8+diRNRG2n8ZA+LooLyj8HAtRVKerfeRP8H
	 5hFJRSgqlmFwup29nyVU1FFQXaeWh6vD+8pVsKVqLsid5ZvGgD1kvbxGHPRqo5QIF8L2m
	 MhqUOw1lZZSrJXEl/4vUmQzAe+/V8gxiZ0hPG+k7XJwA1Hw9OZcNA0skz07JkIZtGLusJ
	 OHXWSrqXH5OXssB5lXkt0K/Vzka8lXixn/fjaovsvIW43it+SLls+wZ7TVg+yWdTfhfw0
	 TiRusodfJRptP3EVDYM6EmZe+p2zZfV0FNdHdAS4eNiBVMfoLIp1RxF4POiFm8cSwcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897964;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ABkfwPLf3UqhyeKgSWGYkyB8KAJAPWJgYksY8qiWGA8=;
	b=uWF36gTYXqUp72oNbKeLkppOt5NjXh0etGROte9D0ZsuOWvTI8stxGfc916yPgWE8bFA
	 wd+NQGYWrG+jTpUyUA6Q6ItQt7vXgk54mKrk/g4z1FJ94keCeEfr4r4gp5gHMmpyhHw5v
	 ZrR3G6oYbMEjZIi8TF9tvpwINE4RcsRX7r2tvqR4Z27Vrzt4e12pBlY1CGC8YYvxrXhVW
	 vA++5zqKtYknTgVx3HLuLW0MGGk1IWy1BcIG3s+wf5oz2gR88gLdXnXsyYd1s8qcfN8E+
	 NJ8un0fIMUocKYAiVHuDfZW6WvMzTHjBii9nZaXDi6mwZs70Aq+IfN/eBq6M0zTt1Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOUsCvaO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BD2606A339
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 10:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOUsCvaO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 880251F0092B;
	Thu, 10 Dec 2026 10:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897964;
	bh=ABkfwPLf3UqhyeKgSWGYkyB8KAJAPWJgYksY8qiWGA8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mOUsCvaOdnhiSjRv7nZQTOG4Y+60YUD2QK7nvCwgitb3lpOZAqrOCyzhq/5tMsTXq
	 QIPqLcuF455CP45f/8hgHnP8zRxJBQBZs0mwdH8Fmt9gP1FpHCyV5TOB6PwpFGaqJz
	 9W0c+Y2WxbE5SJL6y4KgeRczHZRGDEGse7oXaz6faq/FCuhOEnVZdX5nyFvt9WRBHX
	 rV6GSGGE7pAz57AIAnvK2RpT3VEr0A6hECB0rbZOmQ0O1LKBrGEcbav5V1mExwmae4
	 5LiDDkSXdzBnefN7P23O8SUQExuzD+aDe3N3jrDFh/x0AbSgbp2UfjZq4PA1thTlPM
	 GNRnC3QYGTmQg==
Message-ID: <sashiko-outbox-260784@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v13 10/10] virtio_net: accept the inner checksum
 of plain encapsulated packets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261209.rfcv13.71530.10.zakinko@snowrabbit.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
 <20261209.rfcv13.71530.10.zakinko@snowrabbit.org>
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
Date: Thu, 10 Dec 2026 10:19:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] virtio_net: duplicate outer header walk and unguarded pull in
  csum check
- [Medium] virtio_net: lax UDP tunnel checks in
  virtio_net_udp_tnl_inner()
--

commit f5fcf4296285db90c96690c1db68c1feed837638
Author: Showta Ishizaki <zakinko@snowrabbit.org>

virtio_net: accept the inner checksum of plain encapsulated packets

This commit extends virtio_net_csum_partial_ok() to look one
encapsulation deep for non-GSO packets when csum_start does not match
the outer transport header, parsing IPIP, IPv6-in-IP, GRE, VXLAN, and
GENEVE headers.  It also factors out UDP tunnel header parsing from
virtio_net_tnl_inner_nh_ok() into virtio_net_udp_tnl_inner().

> diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> index c7ba78499d85a..b5c0cc05c87c0 100644
> --- a/include/linux/virtio_net.h
> +++ b/include/linux/virtio_net.h

[ ... ]

> @@ -309,11 +310,132 @@ virtio_net_csum_partial_ok_at_offset(struct sk_buf=
f *skb, u8 hdr_gso_type,

[ ... ]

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
> +	case IANA_VXLAN_UDP_PORT: {
> +		const struct vxlanhdr *vxh;
> +
> +		if (!pskb_may_pull(skb, *off + sizeof(*vxh)))
> +			return -EINVAL;
> +		vxh =3D (const void *)(skb->data + *off);
> +		/* RFC 7348 5: the I flag is set for a valid VNI. */
> +		if (!(vxh->vx_flags & VXLAN_HF_VNI))
> +			return -EINVAL;
> +		*off +=3D sizeof(*vxh);
> +		*proto =3D htons(ETH_P_TEB);
> +		break;
> +	}
> +	case GENEVE_UDP_PORT: {
> +		const struct genevehdr *gnvh;
> +
> +		if (!pskb_may_pull(skb, *off + sizeof(*gnvh)))
> +			return -EINVAL;
> +		gnvh =3D (const void *)(skb->data + *off);
> +		/* RFC 8926 3.4: version 0; opt_len counts 4-byte words. */
> +		if (gnvh->ver !=3D 0)
> +			return -EINVAL;
> +		*off +=3D sizeof(*gnvh) + gnvh->opt_len * 4;
> +		*proto =3D gnvh->proto_type;
> +		break;
> +	}
> +	default:
> +		return 0;
> +	}
> +
> +	if (*proto =3D=3D htons(ETH_P_TEB) && !virtio_net_skip_teb(skb, off, pr=
oto))
> +		return -EINVAL;
> +	return 1;
> +}

[Severity: Medium]
Can an untrusted guest or AF_PACKET sender bypass the ingress partial
checksum checks on UDP ports 4789 and 6081?

For IANA_VXLAN_UDP_PORT, virtio_net_udp_tnl_inner() checks only
VXLAN_HF_VNI and assumes ETH_P_TEB, ignoring VXLAN_HF_NP, VXLAN_HF_OAM,
and VXLAN_HF_VER.  Since vxlan_config_validate() allows VXLAN-GPE on
port 4789, a raw IP inner packet gets misparsed by virtio_net_skip_teb().

A crafted packet can then keep CHECKSUM_PARTIAL pointing at a real inner
port field so egress checksum completion overwrites 2 bytes after host
netfilter or tc inspection, weakening commit "net: resolve uncommon
partial checksums at ingress".

The GENEVE branch also omits the gnvh->oam check (unlike
geneve_gro_receive()), letting OAM frames and arbitrary UDP payloads on
ports 4789 and 6081 match a fake inner header and mutate 2 bytes on TX.

Finally, uh->len is never checked (unlike
virtio_net_tnl_set_outer_csum()), so a forwarded or bridged packet with
a short uh->len inside a larger iph->tot_len can place a fake inner
header and CHECKSUM_PARTIAL past th + ntohs(uh->len).

[ ... ]

> @@ -327,7 +449,22 @@ virtio_net_csum_partial_ok(struct sk_buff *skb, bool=
 has_eth,
>  	    !virtio_net_nsh_l3_start(skb, &nhoff, &proto))
>  		return false;
> =20
> -	return virtio_net_csum_partial_ok_at_offset(skb, hdr_gso_type, nhoff,
> +	if (virtio_net_csum_partial_ok_at_offset(skb, hdr_gso_type, nhoff,
> +						 proto))
> +		return true;
> +
> +	/* A guest without tunnel offload, but with NETIF_F_HW_CSUM, leaves
> +	 * the inner checksum of IPIP, GRE or UDP tunnel packets partial:
> +	 * csum_start is at the inner transport header, behind the outer
> +	 * one.  That is not a mismatch, so look one encapsulation deep.
> +	 * Not for GSO, where segmentation would need the tunnel GSO type.
> +	 */
> +	if ((hdr_gso_type & ~VIRTIO_NET_HDR_GSO_ECN) !=3D VIRTIO_NET_HDR_GSO_NO=
NE ||
> +	    !virtio_net_l4_start(skb, nhoff, proto, &thoff, &ip_proto) ||
> +	    !virtio_net_encap_inner(skb, thoff, ip_proto, &inner, &proto))
> +		return false;
> +
> +	return virtio_net_csum_partial_ok_at_offset(skb, hdr_gso_type, inner,
>  						   proto);
>  }

[Severity: Medium]
Does virtio_net_csum_partial_ok() parse the outer L3 header twice on
every plain encapsulated packet?

virtio_net_csum_partial_ok_at_offset() calls virtio_net_l4_start() and
discards thoff and ip_proto, and then this fallback path calls
virtio_net_l4_start() again with the same arguments.  For outer IPv6
IPIP, IPv6-in-IPv6, or GRE packets, that runs out-of-line
ipv6_find_hdr() twice per packet on the hot path.

This path also calls virtio_net_encap_inner() without checking
skb_checksum_start_offset(skb) > thoff, so mismatched packets with
csum_start <=3D thoff can still invoke pskb_may_pull() past csum_start and
linearize paged skbs unnecessarily.

Calling virtio_net_l4_start() once here, matching the outer header when
skb_checksum_start_offset(skb) =3D=3D thoff, and only entering
virtio_net_encap_inner() when skb_checksum_start_offset(skb) > thoff
would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209.rfcv13.715=
30.0.zakinko@snowrabbit.org?part=3D10
