Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752270;
	b=Pp04MkLtzF7ZBccNzHx2dCApr81AmmkJJyXkCXjKXDc+fIH6KUL8gZ/yTMtkD7erCXAL
	 IcY/7wM3Uz3ljcI2qWbDCqZBZqEfBMrCw05jITqJIf+wgsvbN6CFMwW0e6/sMO2d5LIPs
	 f5KSrYcwTUnWab7kQtiFY5auJBEP0/SovblJoX2XoJEgq8yHgwDzXEVqsAiKindHOEPI1
	 PtT3hVhUyBfts5pvVOaO3IDRLP/nLP0gs13zFGYaxxlyVpIyGgKK4zUk/PY5RuEoDx/Cl
	 GhIb/DysHXrRdWTqKT7dTZetfOHDwQ3FPMcK/IFjNrr1q2KBFu2AzTP2XWKuU3h6OXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C86g0m8oZmB/4erDoOolnNaI34vBseN3ZIagiGq8ODE=;
	b=KWWqyTdTu/p2CpYjiYPpbKPJWuDWyNrZ9AcsWGhDgChnPq7tr+G4p9jDNsvosi72b/Yj
	 R74aHhoq0M1ADjPHzeWHRGx25W0xfKx5KhmoLhkUk+0VZXGV/loJ0Mt1DFzfsPs9jpwCc
	 UozR2CG4UZYq5aeflEHZb6/XgmJCFJcbc8V8tl4CQFbxvbzggBmN+yjPo8sWTdiR2pfqS
	 aFGvt9GWptxEw/K6UBHdnIEcJcnIUO6RhcQTGrjV8QlnEU9PWR9evnR02/MuIWL6NKLo8
	 V9TXGa63uBU3uXnrhtng1PlCGv1gwJzTc03dIipduCANd64kIcaTfYsEAWftiLVAdxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XFh6Yg/z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DAA9606A339
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 17:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFh6Yg/z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BFB21F00A11;
	Tue,  8 Dec 2026 17:51:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752270;
	bh=C86g0m8oZmB/4erDoOolnNaI34vBseN3ZIagiGq8ODE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XFh6Yg/zG0LLlQG1qq5YluQPYadVWvM0/ZKKSAh0ROftV5WpcMvUaeLqpLWXfgmtx
	 jUcUxIpDTxtbjT38SCXQjeH/2GjRxxhANXeQQXlvdmpCeqynEld94B9PDHB0VpMhSA
	 s4cuZxo79iK7QCtEqv0VecsidHD4/aFKUMyVaB0R8QEpYeOZ0XyKNsS6rkzqZ2h91b
	 0VgHoVWKbsFT5tdSj6W1vVeCYAjNcoHeXN02bS5dbTkl9LAf9l1ikTlbhpa40k8iTh
	 n8UejBJhWWaxZeF4Ez+xpU492K4phoW0hHVHmlrT5hf1DeRmQXN6vm+NnwidaJCVcj
	 sjD6he0+TfSRA==
Message-ID: <sashiko-outbox-257196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v12 4/7] net: resolve uncommon partial checksums
 at ingress
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207.rfcv12.87594.4.zakinko@snowrabbit.org>
References: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>
 <20261207.rfcv12.87594.4.zakinko@snowrabbit.org>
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
Date: Tue, 08 Dec 2026 17:51:09 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] tun: shared atomic64_t rx_csum_sw false-shares hot cacheline
  in tun_struct
- [Medium] net: virtio_net_csum_partial_ok_at_offset() pulls unread
  tcphdr bytes
- [Medium] net/packet: L3 offset mismatch in packet_vnet_hdr_to_skb()
  for raw devices
- [Medium] net/packet: packet_vnet_hdr_to_skb() misclassifies bond/team
  over retyped tun
- [Medium] net/packet: packet_vnet_hdr_to_skb() races with live team
  device type changes
- [Medium] net/packet: packet_snd() clobbers skb->protocol after
  dev_hard_header()
- [Medium] virtio_net: virtio_net_hdr_to_skb_checked() restores stale
  transport_header
--

commit e2a4a6c999bdd68940eb808024f3bd238f1323a0
Author: Michael S. Tsirkin <mst@redhat.com>

net: resolve uncommon partial checksums at ingress

This commit validates virtio_net_hdr CHECKSUM_PARTIAL metadata against pars=
ed
TCP/UDP headers (including inner headers of UDP tunnel GSO packets) at
ingress.  Packets that fail validation are dropped with -EINVAL if GSO, or
have their checksum completed in software via skb_checksum_help().

> diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> index 3135dae031a4d..043590447f8da 100644
> --- a/include/linux/virtio_net.h
> +++ b/include/linux/virtio_net.h

[ ... ]

> @@ -190,6 +198,77 @@ virtio_net_l4_start(struct sk_buff *skb, unsigned in=
t nhoff, __be16 proto,
>  	return false;
>  }
> =20
> +/* Does checksum metadata match a known TCP or UDP header? */
> +static inline bool
> +virtio_net_csum_partial_ok_at_offset(struct sk_buff *skb, u8 hdr_gso_typ=
e,
> +				     unsigned int nhoff, __be16 proto)
> +{

[ ... ]

> +	switch (ip_proto) {
> +	case IPPROTO_TCP:
> +		if (skb->csum_offset !=3D offsetof(struct tcphdr, check) ||
> +		    !pskb_may_pull(skb, thoff + sizeof(struct tcphdr)))
> +			return false;
> +		break;

[Severity: Medium]
Does this pskb_may_pull() pull two unread bytes (tcphdr->urg_ptr) out of pa=
ge
frags on every non-GSO TCP packet with hdr->hdr_len =3D=3D 0?

__tun_vnet_hdr_get() and __packet_snd_vnet_parse() set hdr_len to
csum_start + csum_offset + 2 (thoff + 18 for TCP), so tun/tap zerocopy TX a=
nd
tpacket_snd() build skbs with skb_headlen(skb) two bytes short of
thoff + sizeof(struct tcphdr).  Every such packet will miss the fast path a=
nd
invoke __pskb_pull_tail(skb, 2), which can also expand the head under
GFP_ATOMIC and demote valid TCP packets to skb_checksum_help() on allocation
failure.

Since __virtio_net_hdr_to_skb() already ensured the checksum field is linear
and no tcphdr fields are read here, checking
skb->len < thoff + sizeof(struct tcphdr) (and similarly for udphdr) would
enforce the same header length check without pulling fragment data.

[ ... ]

> +static inline int __virtio_net_resolve_csum_partial_mismatch(struct sk_b=
uff *skb)
> +{
> +	if (skb_is_gso(skb))
> +		return -EINVAL;
> +
> +	return skb_checksum_help(skb) ?: 1;
> +}

[Severity: Medium]
Now that this returns 1 on software checksum completion, can
atomic64_inc(&tun->rx_csum_sw) in tun_get_user() and tun_xdp_one() cause
cacheline false sharing in struct tun_struct?

Commit "net: account for ingress-resolved virtio net hdr state" placed
rx_csum_sw right next to hot read-mostly fields:

drivers/net/tun.c:struct tun_struct {
    ...
	u32 rx_batched;
	atomic_long_t rx_frame_errors;
	atomic64_t rx_csum_sw;
	struct bpf_prog __rcu *xdp_prog;
	struct tun_prog __rcu *steering_prog;
	struct tun_prog __rcu *filter_prog;
    ...
}

Those pointers and rx_batched are read on every RX and TX packet across all
queues of a multiqueue tun device, so dirtying rx_csum_sw on non-TCP/UDP
CHECKSUM_PARTIAL traffic bounces the cacheline across unrelated CPUs.  Using
a per-CPU counter summed in tun_get_ethtool_stats() would avoid both atomic
contention and false sharing.

[ ... ]

> @@ -336,11 +415,58 @@ static inline int __virtio_net_hdr_to_skb(struct sk=
_buff *skb,
>  	return 0;
>  }
> =20

[ ... ]

> +static inline int
> +virtio_net_hdr_to_skb_checked(struct sk_buff *skb,
> +			      const struct virtio_net_hdr *hdr,
> +			      bool can_validate, bool has_eth,
> +			      bool little_endian)
> +{
> +	typeof(skb->transport_header) old_transport =3D skb->transport_header;
> +	int ret =3D __virtio_net_hdr_to_skb(skb, hdr, little_endian,
> +					  hdr->gso_type);

[ ... ]

> +	/*
> +	 * Here we do not trust the checksum metadata.
> +	 * __virtio_net_hdr_to_skb set the transport header to csum_start
> +	 * from virtio hdr, restore it to a known good value.
> +	 */
> +	skb->transport_header =3D old_transport;

[Severity: Medium]
Can restoring old_transport leave a stale skb->transport_header on skbs
recycled by napi_reuse_skb()?

On an IFF_TAP | IFF_NAPI | IFF_NAPI_FRAGS device with GRO holding enabled
across writes (via gro_flush_timeout with busy-poll or vhost_net
tun_napi_poll()), napi_reuse_skb() recycles GRO_MERGED_FREE skbs without
calling skb_unset_transport_header(), and tun_napi_alloc_frags() only resets
skb->protocol.

When a subsequent write carries VIRTIO_NET_HDR_F_NEEDS_CSUM that fails
validation, restoring old_transport keeps skb_transport_header_was_set(skb)
true with the previous frame's offset (which can exceed the new skb->len).
skb_probe_transport_header() in tun_get_user() then skips probing, passing a
stale transport header offset to downstream consumers like BPF helpers.
Calling skb_unset_transport_header(skb) here instead would avoid restoring
stale state.

[ ... ]

> diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
> index 930e85e4bf739..046af7ca4deb1 100644
> --- a/net/packet/af_packet.c
> +++ b/net/packet/af_packet.c
> @@ -2778,6 +2778,37 @@ static int tpacket_parse_header(struct packet_sock=
 *po, void *frame,
>  	return tp_len;
>  }
> =20

[ ... ]

> +static int packet_vnet_hdr_to_skb(struct sk_buff *skb,
> +				  const struct virtio_net_hdr *vnet_hdr)
> +{
> +	const struct net_device *dev =3D skb->dev;
> +	/* Neither RTNL nor RCU is held and team changes both on a live
> +	 * device: read each once.
> +	 */
> +	const struct header_ops *ops =3D READ_ONCE(dev->header_ops);
> +	unsigned short type =3D READ_ONCE(dev->type);

[Severity: Medium]
Can these lockless READ_ONCE() loads race with live team_setup_by_port()
updates and bypass checksum validation on a port type change?

team_setup_by_port() writes dev->header_ops and dev->type with plain stores
on a live IFF_UP team device (an unpaired KCSAN data race), and two separate
loads can observe the new header_ops paired with the stale type.  Even with=
out
a torn read, neither RTNL nor RCU is held across validation and packet_xmit=
():

CPU0                              CPU1
packet_snd()
  packet_vnet_hdr_to_skb()
    /* sees ARPHRD_ETHER, keeps
     * CHECKSUM_PARTIAL at 34 */
                                  team_port_add(ipgre_dev)
                                    team_setup_by_port()
                                    list_add_tail_rcu(...)
                                    team_port_enable(...)
  packet_xmit()
    ...
      ipgre_xmit()
        skb_pull(skb, 24)
        /* keeps CHECKSUM_PARTIAL */  <-- unvalidated offset in payload

In this interleaving, a crafted SOCK_RAW frame validated as Ethernet is
transmitted through the newly added ipgre port, leaving CHECKSUM_PARTIAL
pointing at an unvalidated offset inside the encapsulated payload.

> +	bool has_ll =3D ops && ops->create;
> +	bool has_eth =3D has_ll &&
> +		       (type =3D=3D ARPHRD_ETHER || type =3D=3D ARPHRD_LOOPBACK ||
> +			ops->parse_protocol =3D=3D eth_header_parse_protocol);

[Severity: Medium]
Can has_eth misclassify a bonding or team master wrapping a
TUNSETLINK-retyped IFF_TUN device as Ethernet-framed?

An IFF_TUN device sets dev->header_ops =3D &ip_tunnel_header_ops (non-NULL,
with .create =3D=3D NULL) and dev->hard_header_len =3D 0, and TUNSETLINK ca=
n change
its type to ARPHRD_LOOPBACK or ARPHRD_ETHER.  When enslaved into a bond or
team device, bond_setup_by_slave() and team_setup_by_port() check
slave_dev->header_ops !=3D NULL (not header_ops->create) and install
bond_header_ops, team_header_ops, or eth_header_ops (all with non-NULL
.create) while copying hard_header_len =3D 0.

packet_vnet_hdr_to_skb() then sets has_eth =3D true even though packet_snd()
leaves skb_network_offset(skb) =3D=3D 0 and forwards raw L3 frames to
tun_net_xmit().  virtio_net_l3_start() validates a fake L3/L4 header at
offset ETH_HLEN instead of 0, allowing CHECKSUM_PARTIAL to remain pointing =
at
an arbitrary offset inside the real packet.

> +
> +	return virtio_net_hdr_to_skb_checked(skb, vnet_hdr,
> +					     has_eth || !has_ll, has_eth,
> +					     vio_le());
> +}

[Severity: Medium]
When !has_ll, can virtio_net_l3_start() validate at the wrong offset on
SOCK_RAW sockets for devices with header_ops =3D=3D NULL and hard_header_le=
n > 0?

Devices like ppp (hard_header_len =3D PPP_HDRLEN) and teql
(hard_header_len =3D LL_MAX_HEADER) have header_ops =3D=3D NULL, so !has_ll=
 is true
and virtio_net_l3_start() parses L3 at skb_network_offset(skb).  However, on
SOCK_RAW, packet_snd() and tpacket_fill_skb() set skb_network_offset(skb) to
hard_header_len while copying user payload at offset 0, and neither ppp nor
teql strips hard_header_len bytes on transmit.

A crafted SOCK_RAW frame can embed a fake IP+TCP/UDP header at offset
hard_header_len to retain CHECKSUM_PARTIAL inside the real packet, while
legitimate SOCK_RAW packets with L3 at offset 0 fail validation (dropping G=
SO
frames with -EINVAL).  Requiring skb_network_offset(skb) =3D=3D 0 (or
hard_header_len =3D=3D 0) when !has_ll avoids validating at a misaligned of=
fset.

[ ... ]

> @@ -3163,7 +3194,7 @@ static int packet_snd(struct socket *sock, struct m=
sghdr *msg, size_t len)
>  		skb->no_fcs =3D 1;
> =20
>  	if (vnet_hdr_sz) {
> -		err =3D virtio_net_hdr_to_skb(skb, &vnet_hdr, vio_le());
> +		err =3D packet_vnet_hdr_to_skb(skb, &vnet_hdr);
>  		if (err < 0)
>  			goto out_free;
>  		len +=3D vnet_hdr_sz;

[Severity: Medium]
Does this break SOCK_DGRAM PACKET_VNET_HDR transmit in packet_snd() over a
VLAN device with VLAN_FLAG_REORDER_HDR cleared?

On a reorder_hdr-off VLAN device, dev_hard_header() -> vlan_dev_hard_header=
()
sets both skb->protocol and eth_hdr(skb)->h_proto to vlan->vlan_proto.
Immediately above this hunk, packet_snd() overwrites skb->protocol back to
the inner L3 protocol (unlike tpacket_fill_skb(), which sets skb->protocol
before dev_hard_header()).

virtio_net_l3_start() then sees skb->protocol !=3D eth_hdr(skb)->h_proto and
fails validation, causing a regression that drops all GSO packets with
-EINVAL and forces skb_checksum_help() on non-GSO CHECKSUM_PARTIAL packets.
Setting skb->protocol (and skb->priority) before dev_hard_header() as
tpacket_fill_skb() does would resolve the mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207.rfcv12.875=
94.0.zakinko@snowrabbit.org?part=3D4
