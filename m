Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897962;
	b=UX0bLnGrflqfGNKzH4mAMSNmlBUDIefPFW2jjVGPA5D46qAmvvaRP0o3WKU3BkELinW6
	 r8gJrSF/xAihCnioBjovx1foNxN4JjUBjp3HY4JAaJjKZ3wsNM+VkzSCojRY6dBkV31XM
	 Y5fbHirFrOfQFSLhKAQEKYdAPp/n+q8swWsqdwBibLNP29EY0zWpLRMztBMGyRwEGLLMf
	 lsGrdS3nCmUDuCODaV2Vj1I/CDzSyUhRB/DnxyIyo3rW2zfk9+mRGnpKHOiyFFf792KI8
	 TCbLW3PJsR+u9jkiEruigLixVVXa7EcnYdDKFtBNch1LCFuQbgPxJi+3gMGJMZMt97g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897962;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/31foo4sqc/CJFvFNogB6bTyUGc5P5WyWVT84LcFMUM=;
	b=y3k6vFkKjl8HWTSBF1/6rkgNo+hgLTv0Gpyas+KP82bsM77K7O6p0I+MYEK/DQgxrku3
	 iOEMAe0+hZqjt6ck9q2f2Ie6SnE+VLn+7AXQtQ0E19iJwnXTyxUKzScUlrk0CSekUeLTU
	 AsHIYS+XAZ7rYI4ir6XRvGW1RF0t9qtAQlC3wAXxvqAsSCzZCz90wkokXzn65HMc+n43v
	 KcEdTe7OxK44uD66mCeI922NOUcbDLLGUdzZ4N0veBxUU/HpT10VKioUbJRCoLvBaZ5l9
	 PzFZlbxUWYmzbYF9RvYUpyL/y8S2Kd5ipouA2rh07zl/RPaahkepwFRLNkb/LVriRDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XEBqO6ZC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFD8606A684
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 10:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XEBqO6ZC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 100C91F00936;
	Thu, 10 Dec 2026 10:19:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897962;
	bh=/31foo4sqc/CJFvFNogB6bTyUGc5P5WyWVT84LcFMUM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XEBqO6ZCd70cAal9AAOybLdyF0ryX/ahWelepZFlQrOGb2wlzTFC8lQLLgD82m0US
	 Nwo3OqyQPO9YvBMPvVFwjnTHZAkJPw5/T5ixwXObCn4aYlBcWRqr0qD3ybcNNHD4ia
	 +3L3FKatNxrAZIj2HFFwO93mmGHuL2ekgaX8EgLZIggv72ivWNFymB3I8hVL2ZyzCx
	 QaoKSZkr9uXM9Kdqvo0PkY1ALnme8nuvrNBWwFRH7SFHTKCL8ZYghGkvur7ablS0Vq
	 EaI+Kx67mSNRitAEYKeHFUA6BE27scUVCfHzrVg7b0AYly3MhCU6xaeskiRgEU9qXU
	 f30R83T+jH1eQ==
Message-ID: <sashiko-outbox-260778@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v13 04/10] net: resolve uncommon partial
 checksums at ingress
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261209.rfcv13.71530.4.zakinko@snowrabbit.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
 <20261209.rfcv13.71530.4.zakinko@snowrabbit.org>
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
Date: Thu, 10 Dec 2026 10:19:21 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] net: team_dev_type_check_change() race with qdisc-buffered
  af_packet skbs
- [Medium] bonding: bond_ether_setup() mutates live bond type without
  synchronize_net()
- [Medium] net/packet: incomplete type-change sync in
  packet_vnet_hdr_to_skb()
- [Medium] net/packet: TOCTOU on hard_header_len in
  packet_vnet_hdr_to_skb()
- [Medium] net/packet: packet_vnet_hdr_to_skb() validates short SOCK_RAW
  frames on teql
- [Medium] net: packet_vnet_hdr_to_skb() misclassifies bond/team over
  IFF_TUN
--

commit edc2ad82f1bc1df75c9ddfa2604479d60f2574f9
Author: Michael S. Tsirkin <mst@redhat.com>

net: resolve uncommon partial checksums at ingress

This commit validates virtio_net_hdr partial checksum metadata against pars=
ed
TCP or UDP headers at ingress, completing mismatched non-GSO checksums in
software and rejecting mismatched GSO packets.  In af_packet, it derives the
frame layout from device properties under rcu_read_lock() across validation
and transmission.

> diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
> index 930e85e4bf739..329fdcc7e4d11 100644
> --- a/net/packet/af_packet.c
> +++ b/net/packet/af_packet.c
> @@ -2778,6 +2778,48 @@ static int tpacket_parse_header(struct packet_sock=
 *po, void *frame,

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
> +	bool has_ll =3D ops && ops->create;
> +	/* A bond or team over an IFF_TUN device gets Ethernet header_ops
> +	 * and type, but the IFF_TUN hard_header_len of 0: no Ethernet
> +	 * header is built, the frame is L3 from offset 0.
> +	 */
> +	bool has_eth =3D has_ll &&
> +		       READ_ONCE(dev->hard_header_len) >=3D ETH_HLEN &&
> +		       (type =3D=3D ARPHRD_ETHER || type =3D=3D ARPHRD_LOOPBACK ||
> +			ops->parse_protocol =3D=3D eth_header_parse_protocol);

[Severity: Medium]
Can the hard_header_len >=3D ETH_HLEN check ever catch a bond or team over =
an
IFF_TUN device?

Both bond_enslave() and team_port_add() call
netdev_compute_master_upper_features(dev, true), which initializes
max_header_len to ETH_HLEN and clamps dev->hard_header_len to at least
ETH_HLEN even when a lower device has hard_header_len of 0.  Fresh bond and
team masters also start with hard_header_len =3D=3D ETH_HLEN and skip type
reconfiguration when enslaving an IFF_TUN device retyped to ARPHRD_ETHER via
TUNSETLINK.

As a result, packet_vnet_hdr_to_skb() sets has_eth =3D true on such a maste=
r.
A SOCK_RAW sender with PACKET_VNET_HDR can place a raw L3 packet whose bytes
at offset 12..13 match ETH_P_IP followed by a fake IP and L4 header, keeping
CHECKSUM_PARTIAL onto tun0 where validate_xmit_skb() mutates the packet aft=
er
sch_handle_egress() or tun_put_user() exports the unvalidated partial
checksum to userspace.

Follow-up commit "team: wait for senders when the device type changes" does
not close this, as team_dev_type_check_change() still returns early when the
types match and netdev_compute_master_upper_features() still resets
hard_header_len to ETH_HLEN afterwards.

> +	/* Without header_ops, SOCK_RAW puts the network header at
> +	 * hard_header_len while the frame is copied from offset 0, and
> +	 * ppp and teql do not strip it: validate only where the network
> +	 * header is the start of the frame.
> +	 */
> +	bool can_validate =3D has_eth ||
> +			    (!has_ll && !skb_network_offset(skb));

[Severity: Medium]
Is there a TOCTOU race between the pre-RCU dev->hard_header_len read in
packet_snd() / tpacket_snd() and the re-read here in packet_vnet_hdr_to_skb=
()?

CPU0 (packet_snd)                 CPU1 (team_port_add / bond_enslave)
hard_header_len =3D READ_ONCE(...)
  /* sees 0, reserve =3D 0 */
skb_network_offset(skb) =3D=3D 0
                                  team_setup_by_port() / bond_ether_setup()
                                    /* hard_header_len =3D ETH_HLEN */
                                  synchronize_net()  /* returns now */
rcu_read_lock()
packet_vnet_hdr_to_skb()
  /* re-reads ETH_HLEN */
  has_eth =3D true                  <-- skb_network_offset(skb) is still 0

Because packet_parse_headers() only updates skb->network_header for VLAN
frames, a non-VLAN SOCK_RAW frame validated as Ethernet at offset ETH_HLEN
reaches packet_xmit() with skb_network_offset(skb) =3D=3D 0.  Egress netfil=
ter
and software GSO then parse L3 at offset 0 while CHECKSUM_PARTIAL targets
the transport header past offset 14.

Checking skb_network_offset(skb) =3D=3D ETH_HLEN on the has_eth branch would
keep validation aligned with how the skb was laid out.

[Severity: Medium]
Does checking !skb_network_offset(skb) actually exclude teql for short
SOCK_RAW frames?

teql_master_setup() sets hard_header_len =3D LL_MAX_HEADER with header_ops =
=3D
NULL and min_header_len =3D 0.  In packet_snd(), when len < reserve +
sizeof(struct ipv6hdr) and dev->min_header_len !=3D hard_header_len,
skb_reset_network_header(skb) resets skb_network_offset(skb) back to 0.

packet_vnet_hdr_to_skb() then sets can_validate =3D true and has_eth =3D fa=
lse,
parsing the leading Ethernet header bytes of a frame destined for an Ethern=
et
slave as a raw IP header.  Crafted leading bytes can pass validation and ke=
ep
CHECKSUM_PARTIAL across egress netfilter and TC hooks on teql0 before
validate_xmit_skb() runs skb_checksum_help() and overwrites 2 bytes of the
frame passed to the slave.

Checking dev->hard_header_len =3D=3D 0 instead of !skb_network_offset(skb) =
when
!has_ll would exclude teql and ppp regardless of frame length.

[ ... ]

> @@ -3162,10 +3211,16 @@ static int packet_snd(struct socket *sock, struct=
 msghdr *msg, size_t len)
>  	if (unlikely(extra_len =3D=3D 4))
>  		skb->no_fcs =3D 1;
> =20
> +	/* Validation decides from the device type: keep it until the
> +	 * frame is queued (see team_dev_type_check_change()).
> +	 */
> +	rcu_read_lock();
>  	if (vnet_hdr_sz) {
> -		err =3D virtio_net_hdr_to_skb(skb, &vnet_hdr, vio_le());
> -		if (err < 0)
> +		err =3D packet_vnet_hdr_to_skb(skb, &vnet_hdr);
> +		if (err < 0) {
> +			rcu_read_unlock();
>  			goto out_free;
> +		}
>  		len +=3D vnet_hdr_sz;
>  	}
> =20
> @@ -3175,6 +3230,7 @@ static int packet_snd(struct socket *sock, struct m=
sghdr *msg, size_t len)
>  		virtio_net_hdr_set_proto(skb, &vnet_hdr);
> =20
>  	err =3D packet_xmit(po, skb);
> +	rcu_read_unlock();

[Severity: Medium]
Does holding rcu_read_lock() only until packet_xmit() returns prevent a
qdisc-buffered skb from crossing a team device type change?

CPU0 (packet_snd / tpacket_snd)   CPU1 (team_port_add)
rcu_read_lock()
packet_vnet_hdr_to_skb()
  /* validated as ARPHRD_ETHER */
packet_xmit()
  __dev_xmit_skb()
    /* buffered in netem qdisc */
rcu_read_unlock()
                                  team_dev_type_check_change()
                                    team_setup_by_port() /* -> ipgre */
                                    synchronize_net() /* returns now */
                                  team_port_enable()
<softirq>
netem_dequeue()
  team_xmit() -> ipgre_xmit()     <-- Ethernet-validated CHECKSUM_PARTIAL

Even after follow-up commit "team: wait for senders when the device type
changes" adds synchronize_net() in team_dev_type_check_change(), the team
device's qdiscs are not deactivated or reset.  When a queuing qdisc such as
netem is attached and carrier stays up, the buffered skb survives the type
change and is later transmitted through the new ipgre port with unvalidated
CHECKSUM_PARTIAL metadata.

[Severity: Medium]
Can an AF_PACKET sender holding rcu_read_lock() race with bond_ether_setup()
when an IFF_UP bond switches from a non-Ethernet slave back to Ethernet?

CPU0 (packet_snd / tpacket_snd)   CPU1 (bond_enslave)
rcu_read_lock()
packet_vnet_hdr_to_skb()
  /* sees ARPHRD_NONE, L3 at 0 */
                                  bond_ether_setup(bond_dev)
                                    /* keeps IFF_UP, plain stores in
                                     * ether_setup(), no sync */
                                  bond_change_active_slave()
packet_xmit()
  bond_start_xmit()               <-- L3-validated skb sent on ether slave

Unlike bond_setup_by_slave(), bond_ether_setup() does not call dev_close()
and no path before publishing the new Ethernet slave calls synchronize_net(=
).
An in-flight sender can validate CHECKSUM_PARTIAL for an L3-at-offset-0
layout and transmit it onto the new Ethernet slave within the same RCU read
side, and ether_setup()'s plain stores to header_ops, type, and
hard_header_len also race with READ_ONCE() in packet_vnet_hdr_to_skb().

Follow-up commit "team: wait for senders when the device type changes" only
updates team_core.c and leaves bond_main.c unaddressed.

[Severity: Medium]
Can a sleeping sender in packet_snd() or tpacket_snd() race with
bond_setup_by_slave() because IFF_UP is not re-checked under rcu_read_lock(=
)?

CPU0 (packet_snd / tpacket_snd)   CPU1 (bond_setup_by_slave)
if (!(dev->flags & IFF_UP))
/* sleeps in skb alloc / copy */
                                  dev_close(bond_dev)
                                    /* synchronize_net() finishes */
rcu_read_lock()
packet_vnet_hdr_to_skb()          bond_dev->header_ops =3D ...
  /* reads stale/torn state */    bond_dev->type =3D ...
                                  dev_open(bond_dev, NULL)
                                  /* no post-update synchronize_net() */
packet_xmit()                     <-- Ethernet-validated skb on ipgre slave

Because CPU0 was not in rcu_read_lock() during dev_close(), the
synchronize_net() inside dev_deactivate_many() does not wait for it.  CPU0
can observe stale or torn Ethernet fields alongside the plain stores in
bond_setup_by_slave() and then transmit onto the newly enslaved non-Ethernet
slave after dev_open().

The plain store to tun->dev->type in __tun_chr_ioctl() for TUNSETLINK
similarly races with READ_ONCE(dev->type) in packet_vnet_hdr_to_skb() for a
sender that checked IFF_UP before the device was brought down.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209.rfcv13.715=
30.0.zakinko@snowrabbit.org?part=3D4
