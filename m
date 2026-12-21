Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851692;
	b=T1OmD/0ylKTKtTy/KNCIQRfQGS7AiQjsHRDWSStxzwSk8IPqSug6+O5J7ZOyUmIsUxCf
	 +/Lvr8sc8yKyCaXHFUuX7AqzPVRBdxpvI4T2u6msdn7pnkL8uclXLhz3bABi64Bd5Z3xt
	 RmWfr/xsiy6x+e4MGnigbx/TZ5Bbs0TIIMGxuINT+yawpSQ22Yr9j/y3syTVmDRJ+yAPG
	 1INwuMY0ZF+SStOQ82oqP0/JkkJRikoKb8iPnlAWp5vU28i0APBjr9JILnZ7P2NmKjyXE
	 oryAp0lkUG39CqKgPC4u+mO8XWKwrVRhysY1mnk6pLk6teJwG1R/OA21aWsLGC8NJAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851692;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fOu3uVKZeX5u7wbGU1ri3bizvMFEops24rbhB/fsL/g=;
	b=OK7BRr8TmFJY3pyjLziyp0yRjgTyvRZe/qU6fmrObmmQyGHBXbw2W7+M68rjYQdfxHUr
	 vEJVLRnS+jH41Seb4ZQzS860nS7Lfg52Pu8Ylxe4R+yogYfGga4nT5P8AcpkyGX4nhpln
	 J85fbaqgbyqmh/JCiGQVs12P0AhbQiSnAgFFxz292yzS1B0wgXD/MDK1IwaANXoStf4si
	 BZxe3VApgky3s5zbvTLHtYXJ5873S1taoYG84cfZN8q/1QBKAtDG+i0m/SLZuV4sNzePY
	 rf/dYHOQNUmq3d5SgTd+TICruHz/oC++UrGrTo3IR4JJM/F8cPdYXwofGq/o9ah+VFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b="J8V4n/+/";
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5153B606A68D;
	Mon, 21 Dec 2026 11:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5153B606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=J8V4n/+/
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id C00EEC9344; Mon, 21 Dec 2026 20:14:44 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797851684;
	bh=fOu3uVKZeX5u7wbGU1ri3bizvMFEops24rbhB/fsL/g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=J8V4n/+/IpXUF/evjEl5DpZ8zy54dVlihmq1LPFevRIJzOi9iCVwRScta6q2zl7Lp
	 QxUxUrN7jmAks9aEN/30FPqWU9nqa3zQ6JlAjtJSL3X3+o5PSHPZM2BsA7Mm7kGpub
	 vkr2Z1mZ9989sRbz+/LwyNxuWMiUp6MWdKpawExDkagYqnGwLNIDUJ2D/Eg+2lOMEv
	 SKwm62He1KVukHUuWyhSsjdda276jDvuvttyzxpPV7JwGC1v4GIuvbJ7IJh4hfKlkm
	 HnqmBMgPorhRtWwfyI1m7i4fiGp4W03iVALaMXFjGakGFmai2CK7z0Jec/MqM/5qAg
	 MlmvjQHyaNW2g==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Eugenio Pérez <eperezma@redhat.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH RFC net v13 04/10] net: resolve uncommon partial checksums at ingress
Date: Mon, 21 Dec 2026 20:14:20 +0900
Message-ID: <20261221.rfcv13-reply-04.zakinko@snowrabbit.org>
In-Reply-To: <sashiko-outbox-260778@kernel.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
	<20261209.rfcv13.71530.4.zakinko@snowrabbit.org>
	<sashiko-outbox-260778@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Thu, 10 Dec 2026 10:19:21 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can the hard_header_len >= ETH_HLEN check ever catch a bond or team over an
> IFF_TUN device?

Thanks for going through this. It cannot. For v12 I had only read this
case; this time I set it up, as I did the others below, on net
6902a2bb708c with v13 in an arm64 VM.

An IFF_TUN device made ARPHRD_ETHER with TUNSETLINK was the only port of
a team in activebackup mode and, in a second run, the only slave of a
bond. An ordinary IPv4/UDP packet sent from offset 0 with csum_start 20
had its checksum completed: it was read as Ethernet and did not match.
A packet built to read both ways, as IPv4/UDP from offset 0 and as
Ethernet, IPv4 and UDP with the transport header at 34, sent with
csum_start 34, reached the tun device still CHECKSUM_PARTIAL with
csum_start 34. On the base both stay partial, as nothing is validated
there.

For v14 af_packet walks the ports of a bond or team and takes the device
for Ethernet only if every port builds an Ethernet header. Otherwise
the frame is not validated and its checksum is completed, which is what
then happens to both packets.

> [Severity: Medium]
> Is there a TOCTOU race between the pre-RCU dev->hard_header_len read in
> packet_snd() / tpacket_snd() and the re-read here in packet_vnet_hdr_to_skb()?

There is, although I only got into it by widening it. The sender has to
read hard_header_len while the type is being changed, sleep, and wake
after an Ethernet port has taken over: with a port that has no link
layer header the value is 0 only between team_setup_by_port() and
netdev_compute_master_upper_features().

I parked 40 senders at a time in the skb allocation, behind a full send
buffer, entering 6 ms apart while a tun port was being added, then
replaced the port by a veth and let them go. In ten rounds each on a
team and on a bond, 800 frames, none left with the network header at
offset 0. With a 150 ms sleep added in that window, 22 of 40 on the
team and 26 of 40 on the bond left through the veth CHECKSUM_PARTIAL
with csum_start 34 and the network header at 0.

For v14 packet_vnet_hdr_to_skb() is passed the hard_header_len the
caller laid the frame out with, and does not read it again. With the
same sleep those frames then have their checksum completed.

> [Severity: Medium]
> Does checking !skb_network_offset(skb) actually exclude teql for short
> SOCK_RAW frames?

It does not. On teql0 hard_header_len is 96 in my configuration. Frames
shorter than that are refused by dev_validate_header(), with or without
the series. Frames of 96 to 135 bytes get the network header at offset
0 and are validated as IP: one that reads as IPv4/UDP from offset 0
passed the nft egress hook of teql0 with its checksum field unfilled,
and for the Ethernet slave the two bytes written afterwards are the
first half of the IPv4 source address. From 136 bytes on the checksum
is completed at ingress.

For v14 a device without header_ops is validated only if its
hard_header_len is 0, as you suggest. The field is then filled in
before the egress hook at every length.

> [Severity: Medium]
> Does holding rcu_read_lock() only until packet_xmit() returns prevent a
> qdisc-buffered skb from crossing a team device type change?

Not in one configuration. I put a plug qdisc on a team with a veth
port, sent a frame that validates as Ethernet, replaced the port by a
tun device and released the qdisc. Nothing arrived: when the last port
leaves, the carrier goes with it and the qdisc is reset. After
"ip link set <team> carrier on" the frame stayed queued across the
change and left through the tun device CHECKSUM_PARTIAL with csum_start
34.

For v14 team calls a new netdev_flush_senders() where it called
synchronize_net(). It waits, resets the qdiscs of the team and of the
devices stacked on it, and waits again, and nothing arrives in that
configuration either.

> [Severity: Medium]
> Can an AF_PACKET sender holding rcu_read_lock() race with bond_ether_setup()
> when an IFF_UP bond switches from a non-Ethernet slave back to Ethernet?

It can, and here I needed two delays to see it. A bond is validated as
L3 from offset 0 only when it has no header_ops, which is after a
point-to-point GRE slave; over a tun device it gets bond_header_ops and
is not validated at all. And only for a sender that read hard_header_len
as 0, in the window above. Every other sender has the network header at
14 and gets its checksum completed.

In a plain loop of 60 seconds, with the slave alternating between a GRE
device and a veth 1376 times and 15.1 million frames sent, no frame
reached the veth still partial. With the 150 ms sleep from above and
400 ms more between validation and packet_xmit(), 29 of 30 frames left
through the Ethernet slave CHECKSUM_PARTIAL with csum_start 20.

For v14 bond_enslave() calls netdev_flush_senders() after either type
change and before the slave is attached, as team does. With the same two
delays none of the frames reach the Ethernet slave.

> [Severity: Medium]
> Can a sleeping sender in packet_snd() or tpacket_snd() race with
> bond_setup_by_slave() because IFF_UP is not re-checked under rcu_read_lock()?

For a sender that sleeps across the whole change, no: it wakes to the
new type, the frame is not validated and the checksum is completed.
dev_close() also waits for every sender that is validating or holding a
frame at that moment, and what such a sender transmits afterwards is
dropped by the noop qdisc.

What is left is a sender that wakes after dev_close() has returned and
before the three assignments. With a 300 ms sleep between the two and
the 400 ms after validation, 10 of 10 frames left through the new tun
slave CHECKSUM_PARTIAL with csum_start 34; without the sleep, none.
The flush above comes after the assignments, and with it
none of them reach the tun slave.

> The plain store to tun->dev->type in __tun_chr_ioctl() for TUNSETLINK
> similarly races with READ_ONCE(dev->type) in packet_vnet_hdr_to_skb() for a
> sender that checked IFF_UP before the device was brought down.

This one I could not make matter. For a tun or tap device the type does
not change what a frame is validated as: an IFF_TUN device has no
header_ops->create and is L3 whatever its type, an IFF_TAP device has
eth_header_parse_protocol() and is Ethernet whatever its type. I parked
senders across a TUNSETLINK on each, with the device taken down and up
around it, and the frames came out as they do with nothing racing.

Showta
