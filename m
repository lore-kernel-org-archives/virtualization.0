Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612968;
	b=dwKpVylhsU9kBNSBsLQWKZD0I1dADME/RYs1rQLEWct/tpzhLEJsFXumXwH32dDUk8oO
	 hRIS/LDiagCkvk/zrzZJqZzBiSD89dMAVAwx8ld1S0a0/i3pKQUwBphcLnBq2lFxuMWSR
	 R6kcB6IYjvYAq7wCVw3j2thrPiA/YOedzNU74GTfqp0MPw4twTylLnYhdi9Yvh70dtXpB
	 Su4dl0g9HX0FQe6jjQs5xZZT1h71gG+4SXfnSJ3bt4HESA2R+24Qxi544VprChLYk5AIQ
	 tT5JWrhxogtCrW0ROj7N0vsG+lfErFSoKxqDoCWwSBI4/92pFkOwEw6HqhS+BDT9JsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612968;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XRXGfepcl2yXliQVO+dTqaSniwA1CuRJbQNnCk0oWKI=;
	b=mN+YY3lt3IiixZCNhximfqbHU9T6DRWyIZLGxNlqpllUw/PPRsuEks5z1ltrr6aiZi35
	 JNdHV0crW2fa9j4C81uYbzfjZoeFwddiM6bjrA7Y7hpZIcPd43iKePaNy23sndQkFHuyf
	 ZK3+pdg/Z0TU+EC3a7nlKBb/xFsVacV0cazJHZZT00w/GghLCbPC5hU/KEWI2k4WkUK1p
	 ueIS4nb34j/yVZygx30S2rKk4RMi1I71Cxqr+JigQOiKIKlWX78HJP8q3a5j9UAKPmIV8
	 DfxjtsSHnc3x51UXrqmf/ygfwlJNvZJXcbhob79A1U7025WwryzLnPFPRfsjf38YMfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5gBxJRD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21178606A32F
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 16:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5gBxJRD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C995F1F000DB;
	Fri, 18 Dec 2026 16:56:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612968;
	bh=XRXGfepcl2yXliQVO+dTqaSniwA1CuRJbQNnCk0oWKI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F5gBxJRDPrjHqOn8XQA2oFiI9TlWvLPQjusJrQl0yUcsUayb2J+oIllIw0TS/Oe/v
	 qjzhcezDrByZuUEG4N2NiwbbyUw5F39CdyHG6DIWrBOysxUtdi5ajewNfRBzctjjYT
	 48HEk4IuqIkoghXHOyTfvaPY/42vz6+kSgskUjV/Gi7Z/h3PJPCE9rAHOqrDcFev0O
	 ldCmGGuoFq8hQOuCzcV7NfhtlQ0VhpyuaZB4Vc+1QsNaEzWHZBVWbPAdDueZTvbMW/
	 qkX4iTamJovqvfPFGPUkcDZegNCYOh283XEPEAFVzzOzraTPCd6gn0h2H1CbWBHEss
	 LZHUZrN1HjSJw==
Message-ID: <sashiko-outbox-278221@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v14 08/15] net: resolve uncommon partial
 checksums at ingress
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217165415.20980-9-zakinko@snowrabbit.org>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
 <20261217165415.20980-9-zakinko@snowrabbit.org>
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
Date: Fri, 18 Dec 2026 16:56:07 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] net/packet: stale pre-RCU hard_header_len in
  packet_vnet_hdr_to_skb()
- [Medium] net: nested LAG enslavement skips netdev_flush_senders()
- [Medium] net: unmarked stores race with READ_ONCE() in
  packet_vnet_hdr_to_skb()
- [Medium] net/packet: stacked Ethernet uppers bypass LAG lower check
- [Medium] net/packet: per-packet O(N) lower walk in
  packet_vnet_hdr_to_skb()
- [Medium] net/packet: packet_vnet_hdr_to_skb() skips
  skb_network_offset() check
--

commit 38b2ee041fce27680dcbddbd35cbaee6768058eb
Author: Michael S. Tsirkin <mst@redhat.com>

net: resolve uncommon partial checksums at ingress

This commit validates CHECKSUM_PARTIAL metadata against parsed TCP/UDP
headers at virtio_net_hdr ingress, completing non-GSO mismatches in
software and dropping GSO mismatches.  For AF_PACKET, it adds
packet_vnet_hdr_to_skb() to infer whether frames start with an Ethernet
header from the target device's properties under the RCU read lock.

> diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
> index 930e85e4bf739..9fbfbcba19ae0 100644
> --- a/net/packet/af_packet.c
> +++ b/net/packet/af_packet.c
> @@ -2778,6 +2778,71 @@ static int tpacket_parse_header(struct packet_sock=
 *po, void *frame,
>  	return tp_len;
>  }

[ ... ]

> +static int packet_vnet_hdr_to_skb(struct sk_buff *skb,
> +				  const struct virtio_net_hdr *vnet_hdr,
> +				  int hard_header_len)
> +{
> +	const struct net_device *dev =3D skb->dev;
> +	/* RTNL is not held, and team changes these on a live device
> +	 * (team_setup_by_port()): read each once.
> +	 */
> +	const struct header_ops *ops =3D READ_ONCE(dev->header_ops);
> +	unsigned short type =3D READ_ONCE(dev->type);

[Severity: Medium]
Do these lockless READ_ONCE() loads race with unmarked concurrent stores on
bond and tun devices?

While team_setup_by_port() uses WRITE_ONCE(), bond_ether_setup() calls
ether_setup() on a live IFF_UP bond master and writes dev->header_ops,
dev->type, and dev->hard_header_len with plain stores.  The same applies to
bond_setup_by_slave(), TUNSETLINK in __tun_chr_ioctl(), and
netdev_compute_master_upper_features(), which can all run concurrently with
AF_PACKET senders that already passed the IFF_UP check.

Mixing plain stores with READ_ONCE() is a data race (triggering KCSAN and
allowing store tearing on dev->header_ops before ops->create is
dereferenced).  Should those writers use WRITE_ONCE() as well?

> +	bool has_ll =3D ops && ops->create;
> +	/* @hard_header_len is the value the caller laid the frame out
> +	 * with, read once: the device's can have changed since, with its
> +	 * type.  An Ethernet header needs room for one.
> +	 */
> +	bool has_eth =3D has_ll && hard_header_len >=3D ETH_HLEN &&
> +		       (type =3D=3D ARPHRD_ETHER || type =3D=3D ARPHRD_LOOPBACK ||
> +			ops->parse_protocol =3D=3D eth_header_parse_protocol);
> +	bool can_validate;

[Severity: Medium]
Can has_eth be set here even when skb_network_offset(skb) !=3D ETH_HLEN?

packet_snd() and tpacket_fill_skb() place the network header at
hard_header_len (or 0 for short frames in packet_snd()), which differs from
ETH_HLEN on ARPHRD_ETHER drivers with hard_header_len > ETH_HLEN (such as
smsc95xx or thunderbolt-net) or during a team/bond transition from ipgre.

virtio_net_csum_partial_ok() then validates L3/L4 at offset ETH_HLEN and
retains CHECKSUM_PARTIAL and GSO, while packet_parse_headers() only updates
skb->network_header for VLAN-tagged frames.  Non-VLAN frames enter
packet_xmit() with skb->network_header pointing to a different offset than
validation checked, breaking downstream GSO and checksum offloads.

[ ... ]

> +	if (has_eth && netif_is_lag_master(dev) &&
> +	    netdev_walk_all_lower_dev_rcu((struct net_device *)dev,
> +					  packet_lower_no_eth, NULL))
> +		has_eth =3D false;

[Severity: Medium]
Does gating this lower-device walk on netif_is_lag_master(dev) let stacked
Ethernet uppers bypass the check?

A macvlan, vlan, ipvlan, or bridge stacked over a bond or team enslaving a
TUNSETLINK(ARPHRD_ETHER) IFF_TUN device inherits Ethernet header_ops, type,
and hard_header_len, so has_eth stays true while netif_is_lag_master(dev) is
false.  Frames validated against a fake Ethernet header retain
CHECKSUM_PARTIAL and are forwarded verbatim down to the IFF_TUN slave, which
parses raw L3 from offset 0.

[Severity: Medium]
When a nested bond or team master that already contains a non-Ethernet lower
device is enslaved into an outer LAG master, does this race with in-flight
AF_PACKET senders?

bond_enslave() and team_dev_type_check_change() only check
dev_has_eth_header() on the immediate slave or port.  An inner LAG master
holding a TUNSETLINK(ARPHRD_ETHER) IFF_TUN slave still reports
dev_has_eth_header() =3D=3D true, so netdev_flush_senders() is skipped:

CPU0                              CPU1
packet_snd()
  rcu_read_lock()
  packet_vnet_hdr_to_skb()
    netdev_walk_all_lower_dev_rcu()
    /* inner LAG not linked yet */
    has_eth =3D true
                                  bond_enslave(outer, inner)
                                    dev_has_eth_header(inner) =3D=3D true
                                    /* skips netdev_flush_senders() */
                                    link inner and activate TX
  packet_xmit(po, skb)            <-- Ethernet-validated skb hits IFF_TUN
  rcu_read_unlock()

Ethernet-validated CHECKSUM_PARTIAL frames already in flight on the outer
master can then reach the IFF_TUN slave parsing offset 0 as L3.

[Severity: Medium]
Does netdev_walk_all_lower_dev_rcu() introduce a per-packet O(N) walk on the
AF_PACKET TX hot path?

In the common all-Ethernet LAG case, packet_lower_no_eth() returns 0 for
every port, so every transmitted packet traverses the entire lower-device
subtree.  This also runs when VIRTIO_NET_HDR_F_NEEDS_CSUM is not set, even
though virtio_net_hdr_to_skb_checked() ignores has_eth and can_validate in
that case.

Skipping this check when VIRTIO_NET_HDR_F_NEEDS_CSUM is clear, and tracking
non-Ethernet lower devices with an RTNL-maintained flag or counter on the
master, would keep the hot path O(1).

[ ... ]

> +	can_validate =3D has_eth || (!has_ll && !hard_header_len);

[Severity: Medium]
Can hard_header_len be stale here because packet_snd() and tpacket_snd()
sample it before sleeping and before rcu_read_lock()?

CPU0                              CPU1
packet_snd()
  hard_header_len =3D READ_ONCE(dev->hard_header_len)  /* 0 (IFF_TUN port) =
*/
  packet_alloc_skb() / copy_from_iter()  /* sleeps outside RCU */
                                  team_setup_by_port(dev, ppp_dev)
                                    header_ops =3D NULL
                                    hard_header_len =3D PPP_HDRLEN
                                    netdev_flush_senders(dev)  /* returns */
  rcu_read_lock()
  packet_vnet_hdr_to_skb(..., 0)
    ops =3D READ_ONCE(dev->header_ops)  /* NULL -> has_ll =3D false */
    can_validate =3D !has_ll && !hard_header_len  <-- true with stale 0

The frame is then validated as raw L3 at offset 0 and keeps CHECKSUM_PARTIAL
even though it is transmitted to a ppp or teql port with a non-zero
hard_header_len.  Checking !READ_ONCE(dev->hard_header_len) as well inside
the RCU read-side section would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217165415.2098=
0-1-zakinko@snowrabbit.org?part=3D8
