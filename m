Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897964;
	b=Vc/TeMVz7Mb0EgX+ihIrcZw/RVvYwpSgWyrrfgAi5bdESYiOCnuRIIjL/eKT47RyGa0z
	 3iLLcu3jdDzx2B01/KxENUEduLvF1YPQLUSCOePOKNvnvn0+DxpIUfL00osGaKk2ye4UD
	 QBiP5/a/QcpviMDQGv+OnmH+E0bi51f2KdUSDd7fXYGT3H2oEhSR8e0W83xg8LTLXJaVx
	 f4l02WoIrZWQr8WZHk6Fnao2sjqM3Oaf3EzZ+5LEpXB8em0pF0WQxNzoY+NmgX1AD3TEx
	 qKXuQFBityBjpUBE77TJo1Jzv6jAurqqhztzihGMJWBiWFwkENGAlfbqYXAIdNFtQGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897964;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YMijxU/n/amC2Rko187d8M0URDE+RyjsVkGz6DG3mpM=;
	b=5aue+jdSECwd3Ll8YkCWmOYEZZtykHYN6n9XgOpixgx3C3Y4KV1LxjB31DAFK3wptVZZ
	 Lm0RGSCqnKHPG1ao7DFtexQOjFLM7AAX/A/LzA/KyxLn1fYEbRKird1Xww6IgPl0htLsQ
	 Qn7qG0i+NmXqoy6alut6uuM0/RAErq99qhcB7LbsQVDQtNQVI+0Q66s7Yi9mjwk+d0evz
	 Sgxs5/AXz/oHRLQdmwcZjhhZgK9erMn3J3W1caTz3aj8CfkHOztgiEZ5fTy1Hh/eaKtH/
	 Aw+XdVERm1mW/Gx7c9idBAW1T1wLuw0CQkc9O30o+LxqsKKayOFcE2oaSPN0MKKn7OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DgeSAZ/d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E56606A339
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 10:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgeSAZ/d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E51C81F0092B;
	Thu, 10 Dec 2026 10:19:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897964;
	bh=YMijxU/n/amC2Rko187d8M0URDE+RyjsVkGz6DG3mpM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DgeSAZ/dhp6HdEgIpWmlYrooECMVG6liD7Mgd9M4Ci0RcwUAg9HzZAMwB4N04J+gt
	 epeHdPsRfi53xBisTP2dAl4O7wdK8TFpMA6yOlHK+nfR6m+1hjNtz74ScxUBv8vWbs
	 m6QVJ79HuNCG/vg4xODKN7W/F1OoaIKM6VR3fJLK+ncJ1Png7vRT6X/MysUekoPjhR
	 zIYQNedxvY+iD+3tcjXKyk0gNunP8ZVGkMRpcYuWnVqSJaDCPMWPkXHwfciUPFclfq
	 K8jAyl8RzQnMGKuW2LsgIaM4nKkkiNFBcnocrpydNX84OtmHvwrE81mObdNXA2QqAT
	 eAb/1NyIowv+A==
Message-ID: <sashiko-outbox-260783@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v13 09/10] virtio_net: check inner_nh_offset
 against VXLAN and GENEVE headers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261209.rfcv13.71530.9.zakinko@snowrabbit.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
 <20261209.rfcv13.71530.9.zakinko@snowrabbit.org>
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
Date: Thu, 10 Dec 2026 10:19:23 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] virtio_net: hardcoded ports 4789/6081 in
  virtio_net_tnl_inner_nh_ok()
- [High] virtio_net: virtio_net_tnl_inner_nh_ok() drops double-encap
  GSO/GRO
- [Medium] virtio_net: virtio_net_tnl_inner_nh_ok() skips non-4789/6081
  UDP ports
--

commit 63e839a6555d35c2ecdb40841a05ea71791a8a02
Author: Showta Ishizaki <zakinko@snowrabbit.org>

virtio_net: check inner_nh_offset against VXLAN and GENEVE headers

This commit adds virtio_net_tnl_inner_nh_ok() to verify the sender's
inner_nh_offset against the VXLAN or GENEVE tunnel header on their IANA
UDP ports during virtio_net_hdr_tnl_to_skb() validation.

> diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> index 972f5f773f8bb..c7ba78499d85a 100644
> --- a/include/linux/virtio_net.h
> +++ b/include/linux/virtio_net.h

[ ... ]

> +static inline bool
> +virtio_net_tnl_inner_nh_ok(struct sk_buff *skb, unsigned int outer_th,
> +			   unsigned int inner_nh, __be16 inner_proto)
> +{

[ ... ]

> +	switch (ntohs(uh->dest)) {
> +	case IANA_VXLAN_UDP_PORT: {
> +		const struct vxlanhdr *vxh;
> +
> +		if (!pskb_may_pull(skb, off + sizeof(*vxh)))
> +			return false;
> +		vxh =3D (const void *)(skb->data + off);
> +		/* RFC 7348 5: the I flag is set for a valid VNI. */
> +		if (!(vxh->vx_flags & VXLAN_HF_VNI))
> +			return false;
> +		off +=3D sizeof(*vxh);
> +		proto =3D htons(ETH_P_TEB);
> +		break;
> +	}
> +	case GENEVE_UDP_PORT: {
> +		const struct genevehdr *gnvh;
> +
> +		if (!pskb_may_pull(skb, off + sizeof(*gnvh)))
> +			return false;
> +		gnvh =3D (const void *)(skb->data + off);
> +		/* RFC 8926 3.4: version 0; opt_len counts 4-byte words. */
> +		if (gnvh->ver !=3D 0)
> +			return false;
> +		off +=3D sizeof(*gnvh) + gnvh->opt_len * 4;
> +		proto =3D gnvh->proto_type;
> +		break;
> +	}

[Severity: High]
Can switching on uh->dest break non-VXLAN tunnels on port 4789 and
non-GENEVE tunnels on port 6081?

Linux UDP tunnel drivers allow arbitrary destination ports, and
tools/testing/selftests/net/tun.c runs GENEVE on port 4789 (VN_PORT).
Its build_geneve_header() leaves bytes 0-1 zeroed, which fails the
VXLAN_HF_VNI check and drops all tun_vnet_udptnl GSO tests with -EINVAL.

VXLAN-GPE on port 4789 and VXLAN on port 6081 are similarly misparsed and
dropped.

Against a host running GENEVE on port 4789, an untrusted sender can also
set bit 3 of opt_len to pass VXLAN_HF_VNI, making this check validate fake
headers inside GENEVE options while geneve_udp_encap_recv() skips
8 + opt_len * 4 bytes.

> +	default:
> +		return true;
> +	}

[Severity: Medium]
Should the default branch accept unvalidated ports for non-GSO packets?

An untrusted guest can tag a small UDP packet on any other port (such as
port 53 or 443) with a UDP tunnel GSO type and a gso_size larger than the
payload so !skb_is_gso(skb).  Returning true lets virtio_net_hdr_tnl_to_skb=
()
keep CHECKSUM_PARTIAL pointing at an attacker-chosen payload offset.

Later egress checksumming then overwrites 2 bytes after host firewall or
BPF inspection, whereas returning false when !skb_is_gso(skb) would
complete the checksum in software at ingress instead of dropping traffic.

IANA_VXLAN_GPE_UDP_PORT (4790) and Linux's default VXLAN port (8472) also
fall into this default branch and remain unvalidated.

[ ... ]

> +	return off =3D=3D inner_nh && proto =3D=3D inner_proto;
> +}

[Severity: High]
Does requiring off =3D=3D inner_nh drop valid double-encapsulated GSO packe=
ts
over VXLAN and GENEVE?

For nested tunnels, vxlan_build_skb() and geneve_build_skb() call
udp_tunnel_handle_partial() and iptunnel_handle_offloads(), leaving
skb->inner_network_header at the innermost IP header.

Because virtio_net_tnl_inner_nh_ok() skips only one outer tunnel header,
off stops at the middle IP header and
__virtio_net_resolve_csum_partial_mismatch() drops the GSO packet with
-EINVAL.

GENEVE gro_hint GRO packets on port 6081 hit the same -EINVAL drop because
geneve_opt_gro_hint_off() advances skb->inner_network_header by
gro_hint->nested_hdr_len, which is not accounted for here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209.rfcv13.715=
30.0.zakinko@snowrabbit.org?part=3D9
