Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262869;
	b=GjowOONR31pw7Zq52LZFuZms6c9FhxuNQmkyc+c2wsunUMedmOTTfz4iNpM/urQiSizU
	 68P2nz0ENLcXxfsK1XYSLdl3vrsAS3NGGNkp3M3e67eFfoUcgiX8CKSEem5rGbARTomQS
	 rHhxMI5kEmLV84isHp4XjuQYMAHz1sBs8kVhw/aFZYPd7WKBSf9l9Eql2DnfF/4J978zC
	 KRtgMZR/jg5NwgTRPWJL5TaMSQBvmV0aMcWlqJXm5J8c6Z1wjlCQcv43MUFfIABodU7ut
	 xtcmf7oR3bIWw9rRP+wEnKvtHWuGLM7AmNCQg+aZleOzSQ/hlW3eeQDCQt1LedbRFgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262869;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=StpfUQ8phXbVcIsPIi/7I+q/26/xbol3Ihj2ooaoOWM=;
	b=DOt6eiHHbQ2Hf+jMawzxPET6AXg20pmUfjOXYeeGxMFfTtAUYIzH9Z/oQ19pxBqreNat
	 7GDJIp7JU+68p8yDym//qTQXb1zGw4p1pKE/PboqSiYH5w9ez1dH14YOLcWOKDiO/aOlA
	 ddNqfbxWubFl4InE//duJf+8yqpPZTeZbzoTSdxWXMjCf0tN6Nmo5V+hmMJwhGjqytZJT
	 VEn5hiffMlgt6WQO5I9hCJMEUApMAY+ThfL/ROC3Ng1O96cAMpwg+290BvQN72Me6kTgl
	 LI7PqI32OoFNNQs1adqdNN40ZWwNJv0HV/+n6sQ4I0rtRcOg6dedbmHm+Uf44sOIFyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04494606A32C
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 01:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04494606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 2FEB9C92FC; Thu,  3 Dec 2026 10:54:27 +0900 (JST)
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
Subject: [PATCH RFC net v10 0/6] more virtio-net csum hardening
Date: Thu, 03 Dec 2026 10:53:19 +0900
Message-ID: <20261203.rfcv10.52108.0.zakinko@snowrabbit.org>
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

Michael's series again, now v10. Patches 1-4 and 6 are his; patch 5 is
mine. The only change since v9 is in patch 5.

Changes since v9:
- Patch 5: the non-GSO fallback summed skb->len - outer_th for the outer
  UDP checksum, which also covers trailing Ethernet padding, so a frame
  with non-zero padding got a wrong outer checksum. Sum uh->len instead,
  bounded so a length from the frame cannot over-read. Chris Arges found
  this in testing and sent the fix.

The two issues Michael listed as open in v7 are still open, hence the
RFC: the inner packet of a tunnel can have a valid header at
inner_nh_offset that overlaps the real transport header, and completing
the checksum at input breaks nf/BPF programs that edit the payload and
rely on CHECKSUM_PARTIAL.

Patches 1-4 and 6 are unchanged from v9 and were tested as described
there. For patch 5 I sent, through a tap bridged to a tap with no
offloads, a non-GSO UDP tunnel frame whose inner checksum is completed
in software (an inner more-fragments bit) with non-zero Ethernet
padding; without the fix the outer UDP checksum comes out wrong for both
a v4 and a v6 outer, with it they verify. Based on net e6474ead54b8, the
same base as v9; it also applies to current net (c1c39137dcc3).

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
 net/packet/af_packet.c                   |  21 +-
 13 files changed, 402 insertions(+), 24 deletions(-)


base-commit: e6474ead54b8acecb8b0462dde2d77f46d2b7dc1
-- 
2.54.0 (Apple Git-157)

