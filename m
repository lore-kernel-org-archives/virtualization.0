Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356903;
	b=Gm1mi9wppAQ6WzFgYjI+G4MCZ/mmMQYGf4NOsCLTM7TOYA47Fj2jAIX0k8juJo0qyZnu
	 TpynGy8lVDXAp5u6Xurbc4ql9asDVkJYd+8/nG31/s9TG03rcZ6rjhkk7siGL92Kd/rAJ
	 yRd1q0sDarQKtTxcx3wig/r4Bwohe5IjEScaJ21o2UB0bLU8YAD+dq6j1Coo9Ifmk0kPx
	 E56KJQEi9BTpkiesqxptwtlUtGXC7B8lkhDlck4+l5qCGwoZHHn9m5n9l3/q4I+pffsou
	 ZOfSZVVfYcnkq9pRYxTzp7s9TlqiqP280qU31co3prAN7Q+8GpnMuK/VuDqV9xs6guw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356903;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=g/nOn6dEcEYfz4tSGWr4ply5nFQeDEwFV3n7zbyfN/o=;
	b=ti/aN+vpvhTDxAEAZMDkAHWQOZZkdAhA9CBgORakGuMq34a2lyFLMo+XsYOVRwQMUxZI
	 jJQNIo4q878ptlH80T+AoVMt8oL/P+1IxpZZyH8CLb2W9Rix/gIRVM2DjQuj5H3U4x5vi
	 T7QybWdOI+viJRHV2FN8DR3ksoUTi3DIzZkT19+c0mB+k1ehpwd1rvUPqOzfdSAAd6tje
	 hapSRLdUOZbLrHjjNZWc8ZZawWThIPcETsJgekFEbaVi9KtECNvRUklZ1TyOZ4tINxrdX
	 qoUJBd1gTFYLNDbltZgGTp9WlLr5iXd9hacOl2TzMkyp8RcSomi/66u8SY/DQocTrYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA3F6606A33A
	for <virtualization@lists.linux.dev>; Fri,  4 Dec 2026 04:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA3F6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id E01BAC92FE; Fri,  4 Dec 2026 13:01:35 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Michael S. Tsirkin <mst@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	David S. Miller <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Eugenio Pérez <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chris Arges <carges@cloudflare.com>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	Björn Töpel <bjorn@kernel.org>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH RFC net v11 0/6] more virtio-net csum hardening
Date: Fri, 04 Dec 2026 13:01:23 +0900
Message-ID: <20261204.rfcv11.99731.0.zakinko@snowrabbit.org>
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

Michael's series again, now v11. Patches 1-4 and 6 are his; patch 5 is
mine. The only change since v10 is in patch 4.

Changes since v10:
- Patch 4: AF_PACKET took has_eth from dev->type, which TUNSETLINK can
  also change on an IFF_TAP device that still builds Ethernet headers.
  Its frames were then validated from the network header, so a non-IP
  EtherType with an IPv4 header behind it kept CHECKSUM_PARTIAL and a
  VLAN-tagged frame lost it. A device with eth_header_ops now counts as
  Ethernet too. Sashiko found this.

The two issues Michael listed as open in v7 are still open, hence the
RFC: the inner packet of a tunnel can have a valid header at
inner_nh_offset that overlaps the real transport header, and completing
the checksum at input breaks nf/BPF programs that edit the payload and
rely on CHECKSUM_PARTIAL.

Patches 1-3, 5 and 6 are unchanged from v10 and were tested as described
there. For patch 4 I sent, through AF_PACKET with a vnet header on a tap
that TUNSETLINK made ARPHRD_NONE, a plain IPv4/UDP frame, one with
EtherType 0x88cc and an IPv4/UDP header after it, and an 802.1Q-tagged
one, and looked at the skb at __dev_queue_xmit(): v11 keeps the partial
checksum on the first and the third and completes the second. The
TUNSETLINK'd IFF_TUN case from v9 behaves as before. Based on net
e6474ead54b8, the same base as v10; it also applies to current net
(90ae4042bd9f).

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
 include/linux/virtio_net.h               | 263 ++++++++++++++++++++++-
 include/net/netns/core.h                 |   1 +
 net/core/dev.c                           |   7 +
 net/core/net_namespace.c                 |   1 +
 net/core/sysctl_net_core.c               |  50 +++++
 net/packet/af_packet.c                   |  24 ++-
 13 files changed, 405 insertions(+), 24 deletions(-)


base-commit: e6474ead54b8acecb8b0462dde2d77f46d2b7dc1
-- 
2.54.0 (Apple Git-157)

