Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851692;
	b=h+m3F5x2jqSBcEuoAVpwx3aFr0Xtt3t4XKfHgw0www8XT8a2SiEx0J1SvocJz87gUi3T
	 d1De3oJ06bkv/Cq+0i5JmCvqcXpkOvBqfzVb5FzYG7ugnaIBxh0qInqTBjjCb4F7bh3gd
	 3fHWloXKGmUqpW+emtWJej1YbJ3sGcTv4ZKEPKfDdYdHAHgY/e2bR2rY9+7GRiQ1OTWzX
	 0A/4N/n+XnGCzlA6sy4GTvp+PEiqDNkBdXSYE+wa16b/Jzd64qgXDtL3WFUo1GkuK/zfx
	 cGEAlciAkkxChf05otn5mmCr42VZcgcqDcHQdt69iVmdh+vOrK5APXUjHgZYRJhuDFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851692;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=meYwW8hXDKbYylLt+N2MH2iON6eaI9kzS7sLIrw9V2E=;
	b=W0H3Ekso4e7zbQGLpmJg0SSsaKyTIjuLbKJT8D63P6XrfzNc9MDnYDIIeE2vB0KYTVst
	 ySHPl2dlPpA3WLnyNL9yxIVjK4c7bOWb9aQ/FNUUY3kc1s1MS2gzMg4gjIwVeBxhmm5Ir
	 RfLCd1deRMNZ8IokhB1+nStTGIg/AVqICE2mI30VX0u1kvv96hFNvnv9zMi64kE/WzTrx
	 /D1FuPSjVhA0dZPjdh9TrwlkQKMKNuYPsX6rwJmpCsn2DrQqFV341MVJcEl9XlSl3rXPN
	 fUTHr6muZ4FhHPE5ErrbCmlJIk/NO8NSoMBdM0LYjR6SzPLM+YEqqAI44h/tEAszOaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=LSKHRS4y;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8EAC606A688;
	Mon, 21 Dec 2026 11:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8EAC606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=LSKHRS4y
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 0C257C9341; Mon, 21 Dec 2026 20:14:51 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797851691;
	bh=meYwW8hXDKbYylLt+N2MH2iON6eaI9kzS7sLIrw9V2E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=LSKHRS4yg+PXgu/qaCiVeWVNEsDrOJs8WWzGPTHGkmld8J0pbjhHZ/5dBj72EWQ0D
	 nzR2hilFvYmJtgnXpeXQsPOZe7TzS6kgdGYNC1V4a43QJHnwZdK42ruAUtpqVQbWnZ
	 QqDgKY1R0hu3YIhs0LnuzSey51dOw4dCVRLkBiUPzIZyxOx4GOELgZk9N0WsWRKWsf
	 Q00J8Tdexxcmt2jU7LTbZoIvhrjzQjvTtJO5TB9VNE373P/k+JiPcJlGU4e+xqJYFt
	 Nhuxax4g4hLjg23xY0xEcbCrXKuIDwDW6MtTZdw2HPKbxwtfrrJAi/5c98S7oxoDDI
	 iUvAI9GYwaykA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Eugenio Pérez <eperezma@redhat.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH RFC net v13 09/10] virtio_net: check inner_nh_offset against VXLAN and GENEVE headers
Date: Mon, 21 Dec 2026 20:14:20 +0900
Message-ID: <20261221.rfcv13-reply-09.zakinko@snowrabbit.org>
In-Reply-To: <sashiko-outbox-260783@kernel.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
	<20261209.rfcv13.71530.9.zakinko@snowrabbit.org>
	<sashiko-outbox-260783@kernel.org>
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

On Thu, 10 Dec 2026 10:19:23 +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can switching on uh->dest break non-VXLAN tunnels on port 4789 and
> non-GENEVE tunnels on port 6081?
>
> Linux UDP tunnel drivers allow arbitrary destination ports, and
> tools/testing/selftests/net/tun.c runs GENEVE on port 4789 (VN_PORT).
> Its build_geneve_header() leaves bytes 0-1 zeroed, which fails the
> VXLAN_HF_VNI check and drops all tun_vnet_udptnl GSO tests with -EINVAL.

Thanks. It does, and I had not run that selftest on v13, which I should
have. On net 6902a2bb708c all 103 cases are ok. With v13, 44 are not.
32 of them are the tun_vnet_udptnl GSO cases, dropped by this check.

The other 12, the *_nogsosz_* cases, fail with patches 1 to 8 alone as
well, and for a reason of their own. They set
VIRTIO_NET_HDR_F_NEEDS_CSUM on a packet whose inner UDP checksum field
does not hold the pseudo-header sum: build_udp_packet_csum() sums
udph->len bytes with the length still in network byte order, and with
the old checksum in place. As long as the packet stays CHECKSUM_PARTIAL
nothing verifies it. Once the series completes the checksum in software
it comes out wrong and the packet is dropped. v14 has a patch for the
selftest that leaves the pseudo-header sum in the field.

It is not only the selftest. Between two network namespaces joined by
taps that have the tunnel offloads, TCP over GENEVE on 4789 moved 67 MB
in 4 seconds on the base and 0.8 MB with v13, and over VXLAN on 6081
1.0 MB. Every tunnel GSO frame got EINVAL.

> VXLAN-GPE on port 4789 and VXLAN on port 6081 are similarly misparsed and
> dropped.

Yes, a VXLAN-GPE GSO packet on 4789 with IPv4 behind the header gets
EINVAL as well.

> Against a host running GENEVE on port 4789, an untrusted sender can also
> set bit 3 of opt_len to pass VXLAN_HF_VNI, making this check validate fake
> headers inside GENEVE options while geneve_udp_encap_recv() skips
> 8 + opt_len * 4 bytes.

Yes. With opt_len 9 on 4789, the packet whose inner_nh_offset is the
real inner header is dropped, and the one whose inner_nh_offset points
into the options is accepted.

The port does not say what the tunnel is, so in v14 the check does not
look at it. It reads the header behind the outer UDP header and takes
it for what its first bytes say: VXLAN with the I flag alone, VXLAN-GBP,
VXLAN-GPE with IPv4, IPv6 or Ethernet next, GENEVE with version 0 and
no OAM bit, or an IP header right behind UDP, as bareudp sends. No
header reads as two of these. inner_nh_offset then has to be where
that header puts the inner packet, on any port.

With that, TCP over GENEVE on 4789, VXLAN on 6081 and 8472, VXLAN-GPE,
VXLAN-GBP and bareudp between the two namespaces moves 67 MB in 4
seconds again, and nothing is refused. A GSO packet whose
inner_nh_offset points at a second IP header placed in the inner UDP
payload is dropped behind VXLAN on 4789 and behind GENEVE on 6081,
where the base takes it. So is one whose inner_nh_offset is where
another of these headers would have put the inner packet: a VXLAN
header read as GENEVE with opt_len 8, VXLAN-GPE read as GENEVE, an IP
header behind UDP read as VXLAN. With opt_len 9 on 4789 it is now the
packet pointing at the real inner header that is accepted and the one
pointing into the options that is dropped.

Some headers cannot be read this way: GUE, an MPLS label, or whatever a
BPF program puts behind UDP with bpf_skb_adjust_room(). Dropping the
GSO packets behind those would break such a tunnel between two guests,
so they are taken if the virtio header agrees with the frame: an IP
header of the stated version at inner_nh_offset whose length is within
the frame, csum_start at the transport header behind it, and an outer
UDP length the frame can hold. Within that, inner_nh_offset is still
the sender's word: the packet with the second IP header in its payload
is accepted behind GUE. The three segments it is cut into are right
when read the way the virtio header says, and when read with the inner
packet right behind the GUE header a receiver drops all three. I say
so in the cover letter.

> [Severity: Medium]
> Should the default branch accept unvalidated ports for non-GSO packets?
>
> An untrusted guest can tag a small UDP packet on any other port (such as
> port 53 or 443) with a UDP tunnel GSO type and a gso_size larger than the
> payload so !skb_is_gso(skb). Returning true lets virtio_net_hdr_tnl_to_skb()
> keep CHECKSUM_PARTIAL pointing at an attacker-chosen payload offset.

It does, and that is not new with this patch: a datagram to port 53
with a tunnel GSO type, a gso_size above its length and csum_start at
something in the payload that reads as an inner TCP header keeps
CHECKSUM_PARTIAL there on the base, with patches 1 to 8 and with v13.

For v14 I took your suggestion. A packet with a tunnel GSO type that is
not GSO goes through the same check, and when the header is not one of
those above, or inner_nh_offset is not where the header puts it, the
checksum is completed at ingress. Nothing is dropped for it. The port
53 packet has its checksum completed and rx_csum_sw goes up.

> [Severity: High]
> Does requiring off == inner_nh drop valid double-encapsulated GSO packets
> over VXLAN and GENEVE?

A VXLAN in VXLAN GSO packet that I built, with inner_nh_offset at the
innermost IP header, is accepted on the base and gets EINVAL with v13,
so yes for such a packet. I then looked at what the base makes of it.
__skb_udp_tunnel_segment() copies everything between the outer UDP
header and the inner network header in front of every segment and sets
the length in the outer UDP header only. The IP header of the tunnel in
between keeps the total length of the unsegmented packet, which is
longer than the segment. For VXLAN in VXLAN, VXLAN in GENEVE, GENEVE in
VXLAN and IP in UDP in VXLAN, with and without the outer checksum, all
24 segments left like that, and a receiver drops every one of them.

So I have kept the drop for this one packet in v14, now on any port
and with that reason in the comment. If I am missing a case where such
a packet is segmented correctly, I would like to know.

I could not get the stack to send one either: with VXLAN in VXLAN,
GENEVE in VXLAN or VXLAN in GENEVE between the two namespaces, the tap
was handed frames of MTU size and no tunnel GSO frames, and TCP moved
67 MB in 4 seconds with v13 and with v14.

The gro_hint case I set up as well: VXLAN inside GENEVE with the hint,
through a router that has a GENEVE socket with the hint and a tap with
NAPI on the side the packets come from. On the base GRO puts the
packets together there, with 24688 calls of skb_gro_receive() in 4
seconds, but what the router hands on through a tap with the tunnel
offloads is again frames of MTU size and no tunnel GSO frame, so I got
no EINVAL this way either.

What I did see with v13 there is something else. The router completes
the checksum of every one of those frames at ingress, 50293 of them in
one run, since patch 10 looks one encapsulation deep and no further,
and skb_gro_receive() is not called at all any more. For v14 a packet
that is not GSO is followed two encapsulations deep, which is as far
as GRO and the hint go themselves. The router then completes none of
them, and skb_gro_receive() is called 24553 times in the 4 seconds.

Showta
