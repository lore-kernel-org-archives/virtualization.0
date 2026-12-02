Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183420;
	b=wrBUUCXHF/l42Ew9M1d07yHFadFAw6Cu1Wc+96PRyAoeGsCB0OrRGEyY1lhR3ojvNq8I
	 Cz8sxB2w0mhTlqlUrbu/Rz2YY+N7fw4xpm1G9TPmHlpkEtFgJVwXrXVGSxbgwpm/ZEnxs
	 amAgLiIu4TOZFEUPVzpnWJvrtqVee8cXytoUU0iKvFtekmC/glv3m7V2IO2GMdJNOB5GZ
	 oHFLek+flgMxuDm8Eabgkv9uMl1QuvnWVVHTIuVzFslpvYdGhusCjPL9qWArT5XWyD7VB
	 OXps16iKkQ6UoGdXA8n7EbCfUsxp31AvFFh7CGQK9PxpuZgrL/zWtPN0R6YHvZrN38g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183420;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Z0ezdayaNaf+krwCNdMa5gtNv+iaKeyLdTGEp5wBJGI=;
	b=kOL5IdW1BJbp09KU5E1VsEXv7qIQtV7exOkm0Sq81WQuHejuJVcCtQZrG5Adpg8QGDbG
	 OOYihsyPJvtfHv6+r2NWq49JQElKEGkjyKD1qbeeaQdqPw10mc5VXii5a0uKfzxe2ai1s
	 FsSYUw5uJ/OBaDWDFDsJflaK54HW3c4J/GMHlX0w6iZljVTwq6riSVBF1982gWMdAq+ed
	 V/gZd/zZIf5Npoe1EkwwNVrwGvi2zYocoWzymMA/i0rtIn/liNxHmQ4CMvYPDmt5aPdXu
	 T8qQpOLiU00vTbMG45OReti01prIBzb0jty0x40e2DRsOT+bUXXPeIoE5eW/5vBxWGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9DCB3606A33F
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 03:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DCB3606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 76E05C92FA; Wed,  2 Dec 2026 12:50:18 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	=?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chris Arges <carges@cloudflare.com>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	=?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH RFC net v9 0/6] more virtio-net csum hardening
Date: Wed, 02 Dec 2026 13:00:00 +0900
Message-ID: <20261202.rfcv9.41657.0.zakinko@snowrabbit.org>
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

Michael's series again, now v9. Patches 1-4 and 6 are his; patch 5 is
mine. The only change since v8 is in patch 4, addressing the two points
the Sashiko AI review raised on it; what I changed is noted above my
sign-off there.

Changes since v8:
- Patch 4: has_eth is now derived from dev_has_header() as well as
  dev->type. TUNSETLINK can set an IFF_TUN device to ARPHRD_ETHER while
  its frames still start with the L3 header and it has no header-create
  op, so dev->type alone had packet_vnet_hdr_to_skb() validate csum_start
  against a phantom layout 14 bytes in.
- Patch 4: virtio_net_l3_start() records skb->protocol when it resolves
  it from the frame, so a later virtio_net_hdr_set_proto() cannot relabel
  an IPv6 frame as IPv4 for GSO_UDP_L4.

The two issues Michael listed as open in v7 are still open, hence the
RFC: the inner packet of a tunnel can have a valid header at
inner_nh_offset that overlaps the real transport header, and completing
the checksum at input breaks nf/BPF programs that edit the payload and
rely on CHECKSUM_PARTIAL.

For the has_eth change I put a kprobe on __dev_queue_xmit and sent, over
a TUNSETLINK'd tun via AF_PACKET with csum_start=34, a frame that is a
genuine IPv4/UDP datagram at offset 0 but whose source-address bytes also
read as an inner header (src 8.0.69.1 so bytes 12-13 are 0x0800 and the
bytes at offset 14 parse as an unfragmented IPv4/UDP header). Without the
change __dev_queue_xmit sees it with CHECKSUM_PARTIAL kept and csum_start
at offset 34, into the payload; with the change it is resolved, and a
plain partial checksum at the real offset is kept either way.

Patches 1-3, 5 and 6 are unchanged from v8 and were tested as described
there. Based on net e6474ead54b8, the same base as v8 and where the tests
ran; it also applies to current net (250b42eb17b7).

Michael S. Tsirkin (5):
  net: account for ingress-resolved virtio net hdr state
  um: vector: trim skbs before verifying the header
  virtio_net: parse tunnel csum_start little-endian
  net: resolve uncommon partial checksums at ingress
  net: add a sysctl to opt out of virtio net hdr checksum validation

Showta Ishizaki (1):
  net: virtio: compute the outer checksum of non-GSO tunnel packets

 Documentation/admin-guide/sysctl/net.rst |  19 ++
 arch/um/drivers/vector_kern.c            |   6 +-
 arch/um/drivers/vector_transports.c      |   4 +-
 drivers/net/tap.c                        |   4 +-
 drivers/net/tun.c                        |  44 +++-
 drivers/net/tun_vnet.h                   |   4 +-
 drivers/net/virtio_net.c                 |   2 +-
 include/linux/virtio_net.h               | 255 ++++++++++++++++++++++-
 include/net/netns/core.h                 |   1 +
 net/core/dev.c                           |   7 +
 net/core/net_namespace.c                 |   1 +
 net/core/sysctl_net_core.c               |  50 +++++
 net/packet/af_packet.c                   |  21 +-
 13 files changed, 394 insertions(+), 24 deletions(-)


base-commit: e6474ead54b8acecb8b0462dde2d77f46d2b7dc1
-- 
2.54.0 (Apple Git-157)

