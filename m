Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897963;
	b=hfJEOOHinx+m8iCUUoBblJXbJkdnG6YaAp9l5aUz0svP7hRaFAyFnq2hoWUvIiB+U4G0
	 J8aKagvIPwqq5Uw9M8nDNSMIPMRnXOx4Z0dUEPmsL/eo5bCW91sGolmE/vZslJ5tO3VYd
	 45O/EMXiFNJHSDnjNpDGH3vx5urm3WEgM1FydvQ7R9AMf9H1SIMEbefpxlkOSNnX4dsCP
	 NYFTujb/1/VFy9JXdnnDHEyIem0MKk/o6ldDqcUcZkbEKAQS+2RiszpQ2gUJo2tNp9W4a
	 pjBay/LoHmPpLQpch5pDjDPlfEKkpn3JnmgAV8rI0drcei0LLf6d39vBpdOlm7Uolbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897963;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UNJq7j51EP/YrnIyyW9dzmpuWnVOGlU5w7jsQfIzKgM=;
	b=I9sQ6yGRsVEeQosGdv8omoL1Mt+UtS9eMVKJVfIE/7Vi69LuhDTZ7+lGv2caPxH6HzXk
	 P++7/JAJf1zYxUI/YOaPxmyofFkhBFu7sN4YqqjDkor4TlYqfIc+WwuA076YW9yDnGZev
	 8VgKuFdQuQc+D7AMd1DsIlkrxcp+yv9x/PTrSRONqZhPH4P8FyK/HueyVGKYGrxfk1zpT
	 xtxa5ibKFzUlbR6uOTNtwUhzeE5NheY4SN4BDCRPimTDwm0JsziUqLKKUCAk0VfL5ZY0k
	 /xeopjLL95TyRuuGstmeg48KfD5WWm8XDHS5P7pmdbOf7DCwu7K28UbkbcdIAq/5Ejg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFGxUu7b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038E3606A684
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 10:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFGxUu7b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA76D1F0092B;
	Thu, 10 Dec 2026 10:19:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897962;
	bh=UNJq7j51EP/YrnIyyW9dzmpuWnVOGlU5w7jsQfIzKgM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dFGxUu7bbrBCDxKQ81tHfI9tqNgnja1hNsKPDNVrlzDTGmgNrgr1xJ3geP/7gml+5
	 Am4CNnMjOv7f4Pgw7ANk/DWDcZuZQNOHzGPzSbFTv2wQkbr9bgFTq8WPChfcyhi526
	 e51DzgODFIwbJIBT44NIx0v6UTHNT0kRIUrboROt13/oUhfAhb9tDMKDSK64lwtKFW
	 +e9BMhKg349Srpkrl92oeETGqt49OO4rAHTOEJgA79rxDxNY45LB0nGE6UVUXg3WMw
	 T+7REYqn5Nq2Bp2cdbDCW93vNyC/GZsYkgIS9HBBTswAIgKX4k+utcyNFST/XJopTl
	 /V9to9GclZbsQ==
Message-ID: <sashiko-outbox-260779@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v13 05/10] team: wait for senders when the
 device type changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261209.rfcv13.71530.5.zakinko@snowrabbit.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
 <20261209.rfcv13.71530.5.zakinko@snowrabbit.org>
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
Date: Thu, 10 Dec 2026 10:19:22 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] team: synchronize_net() does not flush queued TX qdisc skbs on
  type change
- [High] bonding: bond_ether_setup() and bond_setup_by_slave() race on
  type change
- [High] team: team_dev_type_check_change() skips update on same-type
  framing mismatch
- [Medium] team: netdev_compute_master_upper_features() clobbers
  hard_header_len
- [Medium] packet: stale hard_header_len desyncs
  packet_vnet_hdr_to_skb() from TX GSO
- [Medium] bonding: bond_ether_setup() changes UP device type without
  closing or syncing
--

commit 5b488cb3064f0828e9ca50fb2093d374e43cabf3
Author: Showta Ishizaki <zakinko@snowrabbit.org>

team: wait for senders when the device type changes

This commit annotates team_setup_by_port() writes to dev->header_ops,
dev->type, and dev->hard_header_len with WRITE_ONCE(), and adds
synchronize_net() in team_dev_type_check_change() so af_packet senders
validating frames under RCU drain before a port of a different type is
enabled.

> diff --git a/drivers/net/team/team_core.c b/drivers/net/team/team_core.c
> index 65ac25e97ae31..277c7146ece51 100644
> --- a/drivers/net/team/team_core.c
> +++ b/drivers/net/team/team_core.c
> @@ -2319,13 +2319,14 @@ static void team_setup_by_port(struct net_device =
*dev,
>  {
>  	struct team *team =3D netdev_priv(dev);
> =20
> +	/* Read without locks by af_packet (packet_vnet_hdr_to_skb()). */
>  	if (port_dev->type =3D=3D ARPHRD_ETHER)
> -		dev->header_ops	=3D team->header_ops_cache;
> +		WRITE_ONCE(dev->header_ops, team->header_ops_cache);
>  	else
> -		dev->header_ops	=3D port_dev->header_ops ?
> -				  &team_header_ops : NULL;
> -	dev->type =3D port_dev->type;
> -	dev->hard_header_len =3D port_dev->hard_header_len;
> +		WRITE_ONCE(dev->header_ops, port_dev->header_ops ?
> +					    &team_header_ops : NULL);
> +	WRITE_ONCE(dev->type, port_dev->type);
> +	WRITE_ONCE(dev->hard_header_len, port_dev->hard_header_len);

[Severity: Medium]
Doesn't netdev_compute_master_upper_features() overwrite dev->hard_header_l=
en
right after this?

After team_dev_type_check_change() and team_port_enable(), team_port_add()
calls netdev_compute_master_upper_features(dev, true) (as does
team_port_del()).  That function initializes max_header_len to ETH_HLEN and
assigns dev->hard_header_len =3D max_header_len with a plain store on the l=
ive
device.

That creates a data race with READ_ONCE(dev->hard_header_len) in af_packet
and clamps dev->hard_header_len back to at least ETH_HLEN.  For an IFF_TUN
port retyped to ARPHRD_ETHER via TUNSETLINK, hard_header_len is raised from
0 to ETH_HLEN, causing packet_vnet_hdr_to_skb() to set has_eth and validate
Ethernet framing on an L3-only tunnel port.

[ ... ]

> @@ -2364,6 +2365,13 @@ static int team_dev_type_check_change(struct net_d=
evice *dev,
>  	dev_uc_flush(dev);
>  	dev_mc_flush(dev);
>  	team_setup_by_port(dev, port_dev);

[Severity: High]
Can team_dev_type_check_change() skip both team_setup_by_port() and
synchronize_net() when a port has the same dev->type but different framing?

At the start of team_dev_type_check_change(), dev->type =3D=3D port_dev->ty=
pe
returns 0 immediately.  Point-to-point ipgre (header_ops =3D=3D NULL,
hard_header_len =3D=3D 0) and NBMA ipgre (ipgre_header_ops,
hard_header_len >=3D 24) both use ARPHRD_IPGRE.

If a team device first holds a point-to-point ipgre port and later adds an
NBMA ipgre port, team_dev_type_check_change() returns early and leaves
dev->header_ops as NULL.  packet_vnet_hdr_to_skb() then validates frames as
L3 from offset 0, while ipgre_xmit() pulls 24 or more bytes of outer header,
shifting a validated CHECKSUM_PARTIAL offset into the inner IPv4 header.
The same early return also leaves stale header_ops or hard_header_len when
TUNSETLINK changes an IFF_TAP or IFF_TUN device's type.

> +	/* The device stays up across the change, unlike a bond, which
> +	 * closes it.  af_packet decides how to validate a frame from the
> +	 * device type and keeps the RCU read lock until the frame is
> +	 * queued: wait for such senders before the port is enabled, so
> +	 * that none that saw the old type transmits through it.
> +	 */

[Severity: High]
Does bonding actually close the device and wait for senders across both of
its type-change paths?

When an UP non-Ethernet bond enslaves an ARPHRD_ETHER slave, bond_enslave()
calls bond_ether_setup(), which saves and restores IFF_UP around
ether_setup() without dev_close(), WRITE_ONCE(), or synchronize_net().

On the other path, bond_setup_by_slave() calls dev_close() before plain
writes to header_ops, type, and hard_header_len, then calls dev_open() with
no post-update synchronize_net():

CPU0                              CPU1
packet_snd()
  check dev->flags & IFF_UP
  packet_alloc_skb() (sleeps)
                                  bond_setup_by_slave()
                                    dev_close(bond_dev)
                                    ... (synchronize_net() returns)
  rcu_read_lock()
  packet_vnet_hdr_to_skb()
    reads old type/header_ops  <-- validates under old type
                                    bond_dev->type =3D slave_dev->type
                                    dev_open(bond_dev, NULL)
                                  bond_enslave() activates slave
  packet_xmit()  <-- transmits old-type frame to new slave
  rcu_read_unlock()

Because packet_snd() and tpacket_snd() check IFF_UP before entering
rcu_read_lock(), a sender can still validate against the old type and
transmit through the newly enslaved non-Ethernet slave.

> +	synchronize_net();

[Severity: High]
Is synchronize_net() enough to drain frames validated under the old type
when a queuing qdisc is attached to the team device?

Although team_setup() sets IFF_NO_QUEUE for the default qdisc, userspace can
attach a queuing qdisc such as netem and keep carrier on while port_list is
empty via team_change_carrier().  packet_snd() and tpacket_snd() drop
rcu_read_lock() as soon as packet_xmit() enqueues the skb:

CPU0                              CPU1
packet_snd()
  rcu_read_lock()
  packet_vnet_hdr_to_skb()
    validates under old type
  packet_xmit()
    __dev_xmit_skb() (enqueues)
  rcu_read_unlock()
                                  team_port_add()
                                    team_dev_type_check_change()
                                      team_setup_by_port()
                                      synchronize_net()  <-- returns
                                    team_port_enable(team, port)
qdisc dequeues skb
  team_xmit()  <-- transmits old-type frame to new port

Because synchronize_net() does not deactivate or reset TX qdiscs, buffered
CHECKSUM_PARTIAL skbs validated under the old device type can be transmitted
through the newly enabled port of a different type.  Deactivating and
resetting the TX queues (as dev_deactivate() does) before enabling the port
would flush them.

[ ... ]

> diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
> index 329fdcc7e4d11..1f4f03cd60a03 100644
> --- a/net/packet/af_packet.c
> +++ b/net/packet/af_packet.c
> @@ -2794,8 +2794,8 @@ static int packet_vnet_hdr_to_skb(struct sk_buff *s=
kb,
>  				  const struct virtio_net_hdr *vnet_hdr)
>  {
>  	const struct net_device *dev =3D skb->dev;
> -	/* Neither RTNL nor RCU is held and team changes both on a live
> -	 * device: read each once.
> +	/* RTNL is not held, and team changes these on a live device
> +	 * (team_setup_by_port()): read each once.
>  	 */

[Severity: Medium]
Is team the only driver that mutates these fields on a live device?

When a live non-Ethernet bond transitions back to ARPHRD_ETHER,
bond_enslave() calls bond_ether_setup() -> ether_setup(), which updates
dev->header_ops, dev->type, and dev->hard_header_len with plain stores while
preserving IFF_UP and without calling synchronize_net() before activating
the Ethernet slave.  A concurrent af_packet sender holding rcu_read_lock()
can read the old non-Ethernet state here, validate an L3 frame from offset
0, and transmit it onto the newly enslaved Ethernet slave, bypassing the
ingress partial-checksum validation added in commit "net: resolve uncommon
partial checksums at ingress".

>  	const struct header_ops *ops =3D READ_ONCE(dev->header_ops);
>  	unsigned short type =3D READ_ONCE(dev->type);

[Severity: Medium]
Can a stale hard_header_len read before rcu_read_lock() desynchronize
packet_vnet_hdr_to_skb() from TX GSO and NIC offloads?

Both tpacket_snd() (once before the entire TX ring loop) and packet_snd()
read dev->hard_header_len before entering rcu_read_lock(), so
synchronize_net() in team_dev_type_check_change() does not wait for them:

CPU0                              CPU1
tpacket_snd()
  hard_header_len =3D 0 (ARPHRD_NONE)
  tpacket_fill_skb()
    skb_network_offset(skb) =3D 0
                                  team_port_add() (ARPHRD_ETHER)
                                    team_setup_by_port()
                                    synchronize_net()
                                    team_port_enable()
  rcu_read_lock()
  packet_vnet_hdr_to_skb()
    reads ARPHRD_ETHER, has_eth=3D1
    validates L3 at offset 14
  packet_parse_headers()
    leaves network_header at 0
  packet_xmit()
    skb_mac_gso_segment()  <-- pulls mac_len=3D0, parses L2 as IP
  rcu_read_unlock()

Unlike the !has_ll branch, the has_eth check in packet_vnet_hdr_to_skb()
does not verify skb_network_offset(skb) =3D=3D ETH_HLEN, and
packet_parse_headers() only updates network_header for VLAN frames.  For
SKB_GSO_UDP this corrupts the Ethernet and IP headers during UFO
fragmentation, for TCP/UDP_L4 GSO segmentation drops the frames with
-EINVAL, and for non-GSO CHECKSUM_PARTIAL frames Ethernet drivers receive
skb_network_offset(skb) =3D=3D 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209.rfcv13.715=
30.0.zakinko@snowrabbit.org?part=3D5
