Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526457;
	b=Zw5Uj/Cvri/OnMipPeSpcR65gRHwL8NF/PHGtVNwxUkwwtHE02455MaUeGzq/dGOXRTK
	 6B5Y6Eg2ixK1VRqXusaTjxc3Yxk4byZUn6JNVNpa+HIwS+re/X69hzacp+3jCfknMOU82
	 GrxOCyVrMs1gt994WmcPhVHB0Qtr41FjqLTYjuKGv6GDSIkLgJlG2ZB3wjfb8dQ35IAB2
	 NdZJD0SHqoPtzoh/xU5mVupV2a8swH2Czda+sD9KzQ4xMuyoK4Y+Uge7wBSpZqy6Th7E2
	 ISnwwugEQ8XnUHAUvIslDmnbjASkzLvFMXi/AjPFv1pVUvB5lagG+KzZ6HFfwN9LoYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526457;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TLEyliKoVcck5ixjRcs3z8bMULiYU05ZQ8Xuh+Bf4q4=;
	b=nf21CVroYd9/NB5jzAvlcalswN1jyPUFq7ZYoot2CbybNDTJjYsRTIJ15LlSnasIifCI
	 sSntIKEYkzxeR6mqRKvhzygk+g/vtEi+YvWshmJ+bSvYJ8SAg2B3yyvckzyrVRQFGMTvW
	 Y1KOipoceWWvh1P2s75j2jf4xmSOQKflSsyYyGVo2GxPE5U99QqN5Aim0XIhspXjDEUVR
	 i+cR3bpQ3jxDI2HtgSSaThA7bC2kJfrxmxYr0/8la5cLvouVl9xQ5fjbVc4bibieUauB9
	 h7ptIAUPATZXWF5DNOqe9MaUwIVt00UI0OO5hGsVHy2FyeklkmLJngFSuDwDmd5uTOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 978EA606A332
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 978EA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 35456C92FA; Fri, 18 Dec 2026 01:54:15 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chris Arges <carges@cloudflare.com>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Jay Vosburgh <jv@jvosburgh.net>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH RFC net v14 00/15] more virtio-net csum hardening
Date: Fri, 18 Dec 2026 01:54:00 +0900
Message-ID: <20261217165415.20980-1-zakinko@snowrabbit.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Michael's series again, now v14. Patches 2-4, 8 and 10 are his; the others
are mine. The changes come from Sashiko's review of v13, from Michael's
question about the second open issue, and from the tun selftest, which
I had not run on v13.

Changes since v13:
- Patch 1 is new. v13 stopped vector_legacy_rx() from freeing the skb
  twice inside patch 1 and said so only in the cover letter. It is a
  patch of its own now, with a Fixes tag.
- Patch 2: tun keeps rx_csum_sw in a u64_stats_t per CPU. As an
  unsigned long it was read while it was written, and it wrapped at
  2^32 on 32 bit. Willem's Reviewed-by on that patch is from before
  this change, so I have not carried it over.
- Patches 6 and 7, for team and bonding, now come before patch 8,
  whose af_packet change relies on them.
- Patch 6 adds netdev_flush_senders() and has team call it where v13
  called synchronize_net(). It waits for the senders that validated
  before the change and drops what they left in a qdisc of the team, or
  of a device stacked on it, so that a frame queued under the old type
  does not leave under the new one. The team flushes in one more case:
  when it is given a port of its own type that builds no Ethernet
  header, an IFF_TUN device made ARPHRD_ETHER. No type changes then,
  but af_packet reads the team differently from there on.
- Patch 7 is new: bond_enslave() flushes after a type change, as team
  does. A slave of the bond's type that builds no Ethernet header can
  be picked to transmit from the moment it is linked, in balance-tlb,
  and af_packet sees it from the same moment. Such a slave is linked in
  the backup state, which no mode transmits on, and gets the state its
  mode set after the flush.
- Patch 8: af_packet validates a frame by the hard_header_len it was
  laid out with and does not read the field again. A bond or team is
  taken for Ethernet only if every port builds an Ethernet header, and
  a device without header_ops is validated only if its hard_header_len
  is 0. The checks v13 had for these did not catch a bond or team over
  an IFF_TUN device made ARPHRD_ETHER, short frames on teql, or a team
  given an NBMA GRE port after a point-to-point one.
- Patch 11: on a device without an Ethernet header NSH is told by
  skb->protocol. v13 dropped an NSH GSO packet written to an IFF_TUN
  device.
- Patch 12 no longer goes by the UDP port. v13 took 4789 for VXLAN and
  6081 for GENEVE, and dropped the tunnel GSO packets of every other
  pairing, GENEVE on 4789 among them. inner_nh_offset is now checked
  against the header that follows the outer UDP header, on any port:
  VXLAN, VXLAN-GBP, VXLAN-GPE, GENEVE, or an IP header right behind
  UDP. A packet with a tunnel GSO type that is too small to segment is
  checked the same way, and has its checksum completed where v13 let it
  through on the ports it did not know.
- Patch 13: a VXLAN header is followed only if the I flag is the one
  flag set, GENEVE OAM packets are not followed, and the checksum field
  has to lie within the UDP datagram. The outer headers are walked
  once. Two encapsulations are followed where v13 followed one; with
  one, VXLAN in GENEVE had every checksum completed at ingress and the
  GENEVE GRO hint no longer did anything.
- Patch 14 is new, for the second open issue. More below.
- Patches 5 and 15 are for the tun selftest. Its *_nogsosz_* cases
  set NEEDS_CSUM without leaving the pseudo-header sum in the checksum
  field, which went unnoticed as long as nothing completed the
  checksum; patch 5 corrects that. Patch 15 adds cases for what the
  series does with a checksum request.

What Michael asked about on v13, validating only while something on
the host can look at packets, is not in the series. My reply to him on
v13 has it as a patch on top of this one, a third value for the sysctl,
with what I measured.

The first open issue was that the inner_nh_offset of a tunnel GSO
packet is the sender's word. With patch 12 it is checked wherever the
header behind UDP is one of the five above. Two things are left.

Behind any other header, such as GUE, an MPLS label, or whatever a BPF
program puts there with bpf_skb_adjust_room(), nothing says where the
inner packet starts. Such a GSO packet is taken if the virtio header
agrees with the frame: an IP header of the stated version at
inner_nh_offset whose length is within the frame, csum_start at the
transport header behind it, and an outer UDP length the frame can
hold. Between those limits inner_nh_offset is still the sender's word:
behind GUE, a packet with a second IP header in its inner UDP payload
and inner_nh_offset at that header is taken. I did not want to drop
these packets, since a BPF encapsulation between two guests sends
them.

A GSO packet with a second UDP tunnel inside the first, and
inner_nh_offset at the innermost header, is dropped. Sashiko asked on
v13 not to drop these. I looked at what the base does with one:
__skb_udp_tunnel_segment() copies everything between the outer UDP
header and the inner network header in front of every segment and
sets the length in the outer UDP header only, so the IP header of the
tunnel in between keeps the total length of the unsegmented packet.
For VXLAN in VXLAN, VXLAN in GENEVE, GENEVE in VXLAN and IP in UDP in
VXLAN, with and without the outer checksum, all 24 segments left that
way and none would be taken by a receiver. With TCP through one tunnel
in another between two namespaces, the tap was handed frames of MTU
size and no tunnel GSO frame, so I did not see Linux send one.

The second open issue was that a checksum completed at ingress goes
stale when a program on the way writes to the packet and relies on
CHECKSUM_PARTIAL. Patch 14 still completes the checksum at ingress, so
that a hook sees the bytes that leave, and notes in an skb extension
where the checksum was stored, what was stored and what the field held
before. Where the packet leaves the stack, in validate_xmit_skb(), for
the reader of a tap and in generic XDP_TX, the sum is taken again from
the note. If nothing wrote to the packet it comes out the same and the
packet is left alone; otherwise the checksum is stored anew. With a tc
pedit that sets one payload byte and has no csum action, on the egress
of a tap bridged to the one the packet came in by, the inner TCP
checksum behind VXLAN on 8472 and behind GUE leaves wrong without patch
14 and right with it.

It has three costs, and I would like to hear whether they are
acceptable.

- What a hook saw is what leaves only as long as nothing behind the
  hook writes to the bytes the request sums. I sent a request that
  names the inner TCP destination port as its checksum field, with a
  payload chosen for it. With nothing editing, an nft egress hook sees
  port 80 and port 80 leaves. With a tc pedit behind the hook that sets
  one payload byte, the hook sees 80 and 22 leaves. The base does the
  same; v13 lets 80 leave in both cases.
- It takes the last skb extension id: there were seven and
  active_extensions has eight bits.
- A packet that is noted and never reaches one of the three exits pays
  for the note and gets nothing for it. On a host that only terminates
  FOU or GUE that is every packet of the tunnel: adding the note took
  about 30 ns per packet in an arm64 VM.

Two cases it does not reach. An edit behind a veth pair still leaves
the checksum stale, as skb_scrub_packet() drops the note with the other
extensions. And a packet edited at ingress and delivered to the host
itself passes no exit: an ICMP echo request edited that way is not
answered. Both are fine on the base. I left them out of this round.

Patch 14 does not change which requests are verified. A plain checksum
request for the inner packet of VXLAN or GENEVE is followed on the IANA
ports, as in v13; on 8472, say, the checksum is still completed at
ingress, one software checksum per packet, and patch 14 only keeps it
right if the packet is edited afterwards.

For patches 6 and 7 I would like to ask Jay and Jiri which way they
prefer. A port of the bond's or team's own type that builds no Ethernet
header, an IFF_TUN device made ARPHRD_ETHER, is accepted today, and
these patches keep it that way at the cost of the flush, a helper in
the core, and af_packet walking the ports. Refusing such a port in
bond_enslave() and team_port_add() would make all of that unnecessary,
but would break a setup that works now. I went with keeping it, and I
am happy to change to refusing if that is preferred.

The checks from v9 to v13 and the 54 findings Sashiko made on those
rounds are one suite now, run in an arm64 VM. On v14 its 27485 cases
pass and none fails; with KASAN and UBSAN the same, and no report from
either. A fuzzer that mutates the virtio header and the frame wrote
3.5 million frames into four entry points without breaking an
invariant, and under KCSAN it and the statistics test gave no report
in code the series touches. The tun selftest has 113 cases with
patches 5 and 15 and all are ok. The um patches I ran this time, in
UML with a GRE vector device in legacy receive mode.

Michael S. Tsirkin (5):
  net: account for ingress-resolved virtio net hdr state
  um: vector: trim skbs before verifying the header
  virtio_net: parse tunnel csum_start little-endian
  net: resolve uncommon partial checksums at ingress
  net: add a sysctl to opt out of virtio net hdr checksum validation

Showta Ishizaki (10):
  um: vector: free the skb once when the header check fails
  selftests: net: tun: send the pseudo-header sum with NEEDS_CSUM
  team: flush senders when a port changes how frames start
  bonding: flush senders when a slave changes how frames start
  net: virtio: compute the outer checksum of non-GSO tunnel packets
  virtio_net: validate checksum metadata behind NSH headers
  virtio_net: check inner_nh_offset against the tunnel header
  virtio_net: accept the inner checksum of plain encapsulated packets
  net: complete an unverified virtio checksum again when the packet
    leaves
  selftests: net: tun: check what becomes of a virtio checksum request

 Documentation/admin-guide/sysctl/net.rst     |  19 +
 arch/um/drivers/vector_kern.c                |   7 +-
 arch/um/drivers/vector_transports.c          |   4 +-
 drivers/net/Kconfig                          |   3 +
 drivers/net/bonding/bond_main.c              |  31 +
 drivers/net/tap.c                            |  10 +-
 drivers/net/team/team_core.c                 |  28 +-
 drivers/net/tun.c                            |  89 +-
 drivers/net/tun_vnet.h                       |   4 +-
 drivers/net/virtio_net.c                     |   2 +-
 include/linux/netdevice.h                    |  36 +
 include/linux/skbuff.h                       |  31 +
 include/linux/virtio_net.h                   | 918 ++++++++++++++++++-
 include/net/netns/core.h                     |   1 +
 net/Kconfig                                  |   4 +
 net/core/dev.c                               | 170 ++++
 net/core/net_namespace.c                     |   1 +
 net/core/skbuff.c                            |   5 +
 net/core/sysctl_net_core.c                   |  60 ++
 net/packet/Kconfig                           |   1 +
 net/packet/af_packet.c                       | 104 ++-
 tools/testing/selftests/net/Makefile         |   1 +
 tools/testing/selftests/net/config           |   1 +
 tools/testing/selftests/net/tun.c            | 695 +++++++++++++-
 tools/testing/selftests/net/tuntap_helpers.h | 121 ++-
 25 files changed, 2301 insertions(+), 45 deletions(-)


base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
-- 
2.54.0 (Apple Git-157)

