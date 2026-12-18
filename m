Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612971;
	b=Me+Z1n2Kl6nxsBTQBBceKf/no73z8J+qtpTP7e5p2Dy5nkXmZubA3snkVpFeoHwKdNdF
	 /vvC7gGw+98mpAsay5HPjptGkOOC+R86YV6WfxGkFEAx7TbY+CZjdPh7UKP+u/6NRyS3S
	 JaZ0Df94rAlLFvFPNEDxFxpfztC/2RKAuJ0bRZMEkc0XlG35lrWemuJAdvvO0EvTNSJFS
	 LuXlYa/8ltw06ckD5Pbdj4wdEBOJ4uM9wQ70Jzl5IEmRYtuEbHYS2U22Cj6/S4T1Acb3g
	 9Wp5bRDisxYaYK3Hg0vxV8cE3uDfed6zkaGLyKdepZ8AUejN5PnWVBe1CbD3CPRFiGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612971;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nP+FQZT6+0jqn0VWoH7urqx0lRvXas3UWIbRfOsFfqs=;
	b=EHcQgxAJfsSRR/Zf4dQ6QuOAi7NbC1vChIbMMz/if1+eKdW1x6PJg1a3puFB9QI/c3cb
	 /ndvy6CwYKqGD9WzAd5hlZ9WVHPs2M5U8VwnzNLdfNCCIjoPSBNlPBmF0x4PvD/i0Buge
	 oHsZEes0iU/Uwm8S9dtJ1FHZa6a1EaINVO47bwXbBfCkWi2PuUeVJ7HX+bqmAtohFOt+o
	 DLYtYPLylkJdrvxNLoWDcx7y5ia+LKUdriyfF7HErNKjix2eGTAMRQmDN1Hj0Aj2I3P+T
	 BbjIPs+C7cUQLyUgAD5fLzvXj60NNfyIYSSdmG0Pqwh/w5hiM96iBQ9U+50/B80hrKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIr5cz7z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60DA5606A32E
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 16:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIr5cz7z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BBBA1F008B0;
	Fri, 18 Dec 2026 16:56:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612971;
	bh=nP+FQZT6+0jqn0VWoH7urqx0lRvXas3UWIbRfOsFfqs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DIr5cz7zgL5iK0Mw9QZqf0+yrkoCKWjOz4mQ0wuDybIy1sP0+KyR/ikuqZbS1QvQ1
	 mH96GSudPYeiBhd8d2UxUXFL6vrU9UfIbm6gm4j2S87EjPObvpZp1U16hnbPVA9udy
	 IQW2/X+4/ckENDZlMP7S+9YAi1QVPI3ea8yNTa31nMYMiz1P84igh8JH68iHhvuQh9
	 0ZR0Nz+tQGYKwu9boinS8+yDx3sb1kbFDWsf8LZOWMOrx+2tgY2DKyDkVRzl29rcdN
	 9gyqOnKS3IE3RrYKlPV3hNyjdgbVx6nQ53RBAn7ti74QEDwsN3tX81FBOWip9I9nsp
	 VWH+NCbf0TmfQ==
Message-ID: <sashiko-outbox-278227@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v14 14/15] net: complete an unverified virtio
 checksum again when the packet leaves
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217165415.20980-15-zakinko@snowrabbit.org>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
 <20261217165415.20980-15-zakinko@snowrabbit.org>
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

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] virtio_net: redo allowed on invalid outer TCP/UDP csum_offset
  at thoff
- [High] net: zerocopy ingress runs skb_checksum_help_redo() before
  SKBFL_SHARED_FRAG
- [Medium] net: missing skb_csum_redo_forget() on BPF and generic XDP
  length shifts
- [Medium] virtio_net: virtio_net_csum_behind_l3() ignores IPPROTO_AH in
  IPv6 walk
- [Medium] net: skb_csum_redo len anchoring breaks checksum redo across
  VLAN untagging
- [Medium] net: __skb_checksum_redo() mutates packet bytes with stale
  CHECKSUM_COMPLETE
- [Medium] net: skb_checksum_redo() forces zerocopy linearization and
  repeated resumming
- [Medium] net: unconditional SKB_EXTENSIONS selection inflates
  skbuff_ext_cache slabs
- [Medium] net: skb_checksum_redo() bypassed on peer-redirect, reader,
  and local paths
- [Low] net: UML_NET_VECTOR omits NET_CSUM_REDO and PACKET forces
  SKB_EXTENSIONS
- [Low] net: __skb_checksum_redo() mishandles OOM in pull, linearize,
  and ext COW
--

commit 9a7f115a2cf80c33a660883b5cabfb557f089691
Author: Showta Ishizaki <zakinko@snowrabbit.org>

net: complete an unverified virtio checksum again when the packet leaves

This commit records unverified virtio checksum requests that start behind
the network header in a new SKB_EXT_CSUM_REDO skb extension after completing
them at ingress, and recomputes the checksum at egress in
validate_xmit_skb(), tap_handle_frame(), and generic_xdp_tx().

> diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> index 9b899f668af65..18bbff3003540 100644
> --- a/include/linux/virtio_net.h
> +++ b/include/linux/virtio_net.h
> @@ -629,16 +629,47 @@ virtio_net_csum_partial_ok(struct sk_buff *skb, boo=
l has_eth,
>  	return false;
>  }
> =20
> +/* Does the checksum request start behind the network header?  Then
> + * nothing on the way of a forwarded packet writes to the bytes it sums
> + * but what the administrator put there: the stack itself changes the
> + * TTL or hop limit, the ECN bits and the IPv4 header checksum, all in
> + * front of the transport header.
> + */
> +static inline bool virtio_net_csum_behind_l3(struct sk_buff *skb, bool h=
as_eth)
> +{
> +	unsigned int thoff;
> +	int nhoff, ip_proto;
> +	__be16 proto;
> +
> +	if (!virtio_net_l3_start(skb, has_eth, &nhoff, &proto))
> +		return false;
> +	if (proto =3D=3D htons(ETH_P_NSH) &&
> +	    !virtio_net_nsh_l3_start(skb, &nhoff, &proto))
> +		return false;
> +	if (!virtio_net_l4_start(skb, nhoff, proto, &thoff, &ip_proto))
> +		return false;

[Severity: Medium]
Should virtio_net_csum_behind_l3() reject IPPROTO_AH here?

virtio_net_l4_start() passes IP6_FH_F_AUTH to ipv6_find_hdr(), which stops =
at
NEXTHDR_AUTH and returns IPPROTO_AH without scanning later extension header=
s.
Other callers reject IPPROTO_AH via their protocol switch, but discarding
ip_proto here lets a crafted IPv6 packet with AH followed by a Fragment or
Routing header attach SKB_EXT_CSUM_REDO with redo.start inside the IPv6
extension headers.

> +
> +	return skb_checksum_start_offset(skb) >=3D thoff;
> +}

[Severity: High]
Can this allow an untrusted sender to rewrite outer TCP or UDP header fields
after netfilter FORWARD hooks?

When the outer protocol is TCP or UDP and the sender sets csum_start =3D=3D=
 thoff
with a bogus csum_offset (such as destination port or TCP flags),
virtio_net_csum_partial_ok() rejects it, yet virtio_net_csum_behind_l3()
still returns true because thoff >=3D thoff.  A legitimate checksum behind =
an
unfollowed tunnel starts past the outer transport header, not at thoff.

On a host performing standard POSTROUTING SNAT or MASQUERADE,
tcp_manip_pkt() and __udp_manip_pkt() update the transport checksum or sour=
ce
port behind thoff, changing the sum over [thoff, skb->len) by a predictable
delta.  At egress, __skb_checksum_redo() then overwrites the targeted field
at csum_offset after firewall inspection; for IPv4 UDP with uh->check =3D=
=3D 0
and source-port NAT, the rewritten packet remains checksum-valid on the wir=
e.

[ ... ]

> diff --git a/net/Kconfig b/net/Kconfig
> index 76ab44aa439a6..e63723dc3d45c 100644
> --- a/net/Kconfig
> +++ b/net/Kconfig
> @@ -66,6 +66,10 @@ config SKB_DECRYPTED
>  config SKB_EXTENSIONS
>  	bool
> =20
> +config NET_CSUM_REDO
> +	bool
> +	select SKB_EXTENSIONS

[Severity: Medium]
Is the slab and struct sk_buff footprint growth from unconditionally
selecting SKB_EXTENSIONS acceptable?

Because CONFIG_PACKET selects NET_CSUM_REDO, CONFIG_SKB_EXTENSIONS becomes
enabled on nearly every kernel, adding an 8-byte extensions pointer to
struct sk_buff (16 bytes to struct sk_buff_fclones) on minimal builds that
previously kept it off.

Adding the 16-byte struct skb_csum_redo to skbuff_ext_cache also pushes that
SLAB_HWCACHE_ALIGN cache across 64-byte boundaries: from 192 to 256 bytes
(+33%) with all extensions enabled, or from 128 to 192 bytes (+50%) with
three other extensions (such as BRIDGE_NETFILTER, XFRM, and NET_TC_SKB_EXT).

> diff --git a/net/core/dev.c b/net/core/dev.c
> index cbf013c35497c..8b3ef9d58b312 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -3727,6 +3727,118 @@ int skb_checksum_help(struct sk_buff *skb)
>  }
>  EXPORT_SYMBOL(skb_checksum_help);

[ ... ]

> +int skb_checksum_help_redo(struct sk_buff *skb)
> +{
> +	struct skb_csum_redo *redo;
> +	unsigned int start, off;
> +	__sum16 seed;
> +	int ret;
> +
> +	if (skb->ip_summed !=3D CHECKSUM_PARTIAL || skb_is_gso(skb))
> +		return skb_checksum_help(skb);
> +
> +	start =3D skb_checksum_start_offset(skb);
> +	off =3D start + skb->csum_offset;
> +	if (off + sizeof(__sum16) > skb_headlen(skb))
> +		return skb_checksum_help(skb);
> +	seed =3D *(__sum16 *)(skb->data + off);
> +
> +	ret =3D skb_checksum_help(skb);
> +	if (ret)
> +		return ret;

[Severity: High]
Can a zerocopy sender use this to rewrite already-inspected header bytes at
egress without any host hook modifying the packet?

Guest / userspace            Host
                             tun_get_user()
                               zerocopy_sg_from_iter()
                               skb_checksum_help_redo()
                                 skb_has_shared_frag() =3D=3D false
                                 skips __skb_linearize()
                                 attaches SKB_EXT_CSUM_REDO
                               skb_zcopy_init() -> SKBFL_SHARED_FRAG
                             netfilter / BPF hooks accept header
mutates word in shared frag
                             validate_xmit_skb()
                               __skb_checksum_redo()
                                 __skb_linearize()
                                 *(__sum16 *)(data + off) =3D check
                                   <-- overwrites inspected header

In tun_get_user(), tap_get_user(), and tpacket_snd(),
virtio_net_hdr_to_skb_checked() runs before skb_zcopy_init() sets
SKBFL_SHARED_FRAG.  skb_checksum_help() therefore skips linearization and
attaches SKB_EXT_CSUM_REDO over live sender-writable frag pages, so mutating
a shared frag after host hooks run causes __skb_checksum_redo() to overwrite
the linear header at csum_offset with a sender-chosen 16-bit value.

> +
> +	/* Without the note the checksum is not redone, nothing else. */
> +	redo =3D skb_ext_add(skb, SKB_EXT_CSUM_REDO);
> +	if (redo) {
> +		redo->len =3D skb->len;
> +		redo->start =3D start;
> +		redo->offset =3D skb->csum_offset;
> +		redo->seed =3D seed;
> +		redo->check =3D *(__sum16 *)(skb->data + off);
> +	}
> +	return 0;
> +}

[Severity: Medium]
Does anchoring redo->len and redo->start to ingress skb->data break checksum
redo for VLAN-tagged packets?

virtio_net_l3_start() skips inline VLAN headers, so redo->len includes the
4-byte VLAN tag.  __netif_receive_skb_core() then calls skb_vlan_untag(),
moving the tag into skb->vlan_tci and shrinking skb->len by 4.

At egress, validate_xmit_skb() calls skb_checksum_redo() before
validate_xmit_vlan(), and tap_handle_frame() only pushes ETH_HLEN, so
skb->len !=3D redo.len always drops SKB_EXT_CSUM_REDO and leaves modified V=
LAN
packets with stale checksums.  Anchoring to the network header or tail
instead would avoid this.

> +int __skb_checksum_redo(struct sk_buff *skb)
> +{
> +	const struct skb_csum_redo *note;
> +	struct skb_csum_redo redo, *upd;
> +	unsigned int off;
> +	__sum16 check;
> +	__wsum csum;
> +	int ret;
> +
> +	note =3D skb_ext_find(skb, SKB_EXT_CSUM_REDO);
> +	if (!note)
> +		return 0;
> +	redo =3D *note;
> +	off =3D redo.start + redo.offset;
> +
> +	/* Something else has taken charge of the checksum, or of the
> +	 * frame.
> +	 */
> +	if (skb->ip_summed =3D=3D CHECKSUM_PARTIAL || skb_is_gso(skb) ||
> +	    skb->len !=3D redo.len || !skb_frags_readable(skb) ||
> +	    !pskb_may_pull(skb, off + sizeof(__sum16)) ||
> +	    *(__sum16 *)(skb->data + off) !=3D redo.check)
> +		goto forget;
> +
> +	/* As in skb_checksum_help(). */
> +	if (skb_has_shared_frag(skb) && __skb_linearize(skb))
> +		goto forget;
> +
> +	/* The sum as it was taken at ingress, with the seed where the
> +	 * checksum is now.
> +	 */
> +	csum =3D skb_checksum(skb, redo.start, skb->len - redo.start, 0);
> +	csum =3D csum_block_sub(csum, csum_unfold(redo.check), redo.offset);
> +	csum =3D csum_block_add(csum, csum_unfold(redo.seed), redo.offset);
> +	check =3D csum_fold(csum) ?: CSUM_MANGLED_0;
> +	if (check =3D=3D redo.check)
> +		return 0;

[Severity: Medium]
Does this cause a significant throughput and zerocopy regression for
unfollowed UDP tunnels?

Non-IANA UDP tunnels such as Linux's default port 8472 VXLAN, GUE, or MPLS
over UDP miss virtio_net_csum_partial_ok() and hit skb_checksum_help_redo().
Every such packet now allocates an skb_ext, sets skb->slow_gro =3D 1,
linearizes shared vhost_net zerocopy frags in __skb_checksum_redo(), and
runs a second full-packet software checksum even when unmodified.

Leaving SKB_EXT_CSUM_REDO attached after returning 0 also repeats the
full-packet checksum at every stacked L2 hop (such as bridge -> VLAN ->
bond -> NIC) where skb->len is unchanged.

> +
> +	ret =3D skb_ensure_writable(skb, off + sizeof(__sum16));
> +	if (ret)
> +		return ret;
> +	*(__sum16 *)(skb->data + off) =3D check;

[Severity: Medium]
Does writing the new checksum here leave skb->csum stale when skb->ip_summed
is CHECKSUM_COMPLETE or CHECKSUM_UNNECESSARY?

__skb_checksum_redo() only skips CHECKSUM_PARTIAL.  If a packet acquires
CHECKSUM_COMPLETE in the stack (for example via __skb_checksum_complete()
and bpf_skb_store_bytes() with BPF_F_RECOMPUTE_CSUM), updating the two bytes
without calling skb_checksum_complete_unset(skb) or adjusting skb->csum
leaves stale checksum metadata across virtual wires like veth, where
skb_scrub_packet() preserves ip_summed and skb->csum.

> +
> +	/* A device stacked below this one may redo it once more. */
> +	upd =3D skb_ext_add(skb, SKB_EXT_CSUM_REDO);
> +	if (upd)
> +		upd->check =3D check;
> +	return 0;
> +
> +forget:
> +	skb_ext_del(skb, SKB_EXT_CSUM_REDO);
> +	return 0;
> +}

[Severity: Low]
Should allocation failures in __skb_checksum_redo() return -ENOMEM rather
than silently succeeding?

After checking skb->len =3D=3D redo.len, !pskb_may_pull() and __skb_lineari=
ze()
only fail on -ENOMEM, yet both jump to forget: and return 0, letting a
modified packet leave with a stale checksum instead of dropping it like
skb_checksum_help() does.

Also, if skb_ext_add() fails to COW a shared skb_ext after writing the new
checksum, SKB_EXT_CSUM_REDO remains active with the old redo.check rather
than calling skb_ext_del().

[ ... ]

> @@ -4216,6 +4328,9 @@ static struct sk_buff *validate_xmit_skb(struct sk_=
buff *skb, struct net_device
>  	if (unlikely(!skb))
>  		goto out_null;
> =20
> +	if (unlikely(skb_checksum_redo(skb)))
> +		goto out_kfree_skb;

[Severity: Medium]
Are packets still left with stale checksums on paths that bypass
validate_xmit_skb() or scrub extensions first?

In skb_do_redirect(), bpf_redirect_peer() (BPF_F_PEER) calls
skb_scrub_packet() before peer egress or ingress, wiping SKB_EXT_CSUM_REDO
so skb_checksum_redo() never runs.

AF_PACKET ingress readers (packet_rcv() and tpacket_rcv()), local tunnel
decapsulation after tc ingress or generic XDP edits, and generic XDP XSKMAP
redirects (xdp_do_generic_redirect_map()) also never call
skb_checksum_redo(), delivering the stale pre-edit checksum with
CHECKSUM_NONE.

[ ... ]

> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 8ac7ad1378a12..e4cc102059445 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -2856,6 +2856,8 @@ static int pskb_trim_rcsum_complete(struct sk_buff =
*skb, unsigned int len)
>   */
>  int pskb_trim_rcsum_slow(struct sk_buff *skb, unsigned int len)
>  {
> +	skb_csum_redo_forget(skb);

[Severity: Medium]
Can BPF and generic XDP head/tail adjustments bypass skb_csum_redo_forget()
and shift redo.start into L3 or L2 headers?

bpf_skb_change_tail() calls __skb_trim_rcsum() directly rather than
pskb_trim_rcsum_slow(), and neither __bpf_skb_change_head() nor
bpf_prog_run_generic_xdp() (for bpf_xdp_adjust_head()/tail()) calls
skb_csum_redo_forget().

A matching head prepend and tail trim preserves skb->len =3D=3D redo.len wh=
ile
shifting skb->data backwards, moving redo.start and redo.offset into the L3
or L2 header so __skb_checksum_redo() can overwrite header bytes at egress.

[ ... ]

> diff --git a/net/packet/Kconfig b/net/packet/Kconfig
> index 2997382d597c2..89a0853f5ebd3 100644
> --- a/net/packet/Kconfig
> +++ b/net/packet/Kconfig
> @@ -5,6 +5,7 @@
> =20
>  config PACKET
>  	tristate "Packet socket"
> +	select NET_CSUM_REDO

[Severity: Low]
Should UML_NET_VECTOR in arch/um/drivers/Kconfig also select NET_CSUM_REDO?

arch/um/drivers/vector_transports.c calls virtio_net_hdr_to_skb(), so UML
builds without TUN, TAP, VIRTIO_NET, or PACKET silently compile out
NET_CSUM_REDO.  Conversely, selecting NET_CSUM_REDO here unconditionally
pulls SKB_EXTENSIONS into nearly all kernel builds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217165415.2098=
0-1-zakinko@snowrabbit.org?part=3D14
