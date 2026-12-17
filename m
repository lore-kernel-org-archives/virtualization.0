Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526460;
	b=RgVCqkUKgDa1SJzLMQ+4z8GjgeNZ8KFOnMGZUwbxeJLColtmpMtHyXrkMGr6tT6esnbK
	 6nRT7KVfMYuqmvux9zVrQERwp9PPTu7Dag7YFbdm/+1npY75XO4xkv975Nf3OoyTIcjVr
	 ly8mqvlKrN6A1vKoMHQlCKLeJaXvFgQ+3S2GESfVnDIQciQx+EWCbynVS51pW28dTD/mD
	 nmpHRR2degldjRwyDssVZG8kppqXbDZC6wojplmktVPf6dlXbtq5O33ardwWscoAoAyrX
	 Ob6Z6k9kE/5yHWDoZRrM5+WPz5uEwWbLDlzP/HqM+f4lFEnT37HkigV2w42bvL/tYrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526460;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=epml04JLgcENDLSR4zmOsGpy8ihbTHade6M9e6UHh4g=;
	b=VPY8JifLocJnF+YDF/Sxe8xECe08+x19JAqf175rG2CxgbDXskHVWSDXSuf1ip4PGjeZ
	 bvj6iPuYwf4Dj0/zCObAiConUJiuX8pX6029zPwcG47VSI+0fomplpcQae4MUIkC0/AI4
	 Gk6YiI11xssAHKKD0IwK1EgtpNl+GjmTa33Aghc3fFOT+P30vxZpMdCg8O6j+Cli8NyFo
	 deMNoDj7H1POl81ISCruESPimziTxnSDUrpm40YfKIByQsGsZ2Vy9TlkcDYXxk9RHj0v8
	 g+6/IQdy/5GXlh18cAVBwRQXJkVySZQCNTyvzG4xFqV4D5P3DVwIvE7fL6Y/YxWaMmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B080606A6B2
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B080606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 91C97C935A; Fri, 18 Dec 2026 01:54:15 +0900 (JST)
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
Subject: [PATCH RFC net v14 08/15] net: resolve uncommon partial checksums at ingress
Date: Fri, 18 Dec 2026 01:54:08 +0900
Message-ID: <20261217165415.20980-9-zakinko@snowrabbit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217165415.20980-1-zakinko@snowrabbit.org>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: "Michael S. Tsirkin" <mst@redhat.com>

As reported first by Paulos Yibelo <habte.yibelo@gmail.com> (after which
others, credited below, found more ways the bug can affect users) a
virtio net header can place CHECKSUM_PARTIAL at any in-packet offset.
If that state is retained, later checksum completion can modify the
packet after protocol processing has made decisions from it.

Let's fix that: let's validate csum_start and csum_offset and only keep
CHECKSUM_PARTIAL when csum_start and csum_offset match a parsed TCP or
UDP header, while handling VLAN headers, IPv4 options and IPv6 extension
headers.  Complete other non-GSO checksums immediately, before any
protocol processing runs.

We can't easily "complete the checksum" for GSO we don't recognize - GSO
assumes knowledge of the protocol. We could segment ignoring the
checksum then do whatever csum_start and csum_offset say, but that
seems like an overkill for something that shouldn't happen.

There's some risk here:
- non-gso packets which can't be parsed get checksum calculated in
  software, adding performance overhead
- gso packets which can't be parsed get dropped

Note that for zero copy, userspace can change the data after the
checksum has been calculated.  This is fundamental to zero copy by
design, and the only outcome is a bad checksum and a packet drop.

To mitigate the risks, a later patch will add a sysctl knob to
bypass the resolution. This is reasonable if the setup is such that
there is no protocol processing at all.

UDP tunnel headers get the same handling on the inner header.

Packets without VIRTIO_NET_HDR_F_NEEDS_CSUM are unaffected.

Note a fundamental limitation of this approach: an nf/BPF program
that tweaks the payload of a packet in flight may rely on the
checksum being fixed up later, assuming the packet carries
CHECKSUM_PARTIAL.

For metadata that fails validation the checksum
is now completed at input, so such edits leave a stale checksum
and the packet is dropped at the receiver.  Protocols whose
transport header we cannot parse (anything but TCP and UDP) are
affected even when the metadata is self-consistent.

The sysctl added later in the series is the escape hatch for these setups,
but it is a very blunt tool.

Reported-by: Paulos Yibelo <habte.yibelo@gmail.com>
Reported-by: Chris Arges <carges@cloudflare.com>
Fixes: f43798c27684 ("tun: Allow GSO using virtio_net_hdr")
Suggested-by: Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
[showta: rebased, the parsing helpers are in the tree already; has_eth
 is passed in by the caller, as TUNSETLINK can change the device type
 either way; af_packet takes it from the header_ops, the type and the
 hard_header_len the frame was laid out with, for a bond or team from
 its ports, and holds the RCU read lock until the frame is queued; a
 device whose link layer header is not Ethernet is not validated;
 skb->protocol is recorded during validation and put back when that
 fails; the tnl_csum_negotiated check stays ahead of the validation; a
 tunnel packet with bad inner metadata is dropped here, a later patch
 handles the ones too small to segment; a checksum completed here is
 taken again at egress by a later patch if something wrote to the bytes
 it sums on the way, so from then on a hook can see other bytes at
 csum_offset than leave]
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 arch/um/drivers/vector_transports.c |   2 +-
 drivers/net/tun_vnet.h              |   4 +-
 include/linux/virtio_net.h          | 165 ++++++++++++++++++++++++++--
 net/packet/af_packet.c              | 104 ++++++++++++++++--
 4 files changed, 253 insertions(+), 22 deletions(-)

diff --git a/arch/um/drivers/vector_transports.c b/arch/um/drivers/vector_transports.c
index 6cab3485d82c..be7724922890 100644
--- a/arch/um/drivers/vector_transports.c
+++ b/arch/um/drivers/vector_transports.c
@@ -207,7 +207,7 @@ static int raw_verify_header(
 		);
 	}
 	skb_set_network_header(skb, ETH_HLEN);
-	if (virtio_net_hdr_to_skb(skb, vheader,
+	if (virtio_net_hdr_to_skb(skb, vheader, true,
 			virtio_legacy_is_little_endian()) < 0)
 		return -1;
 	return 0;
diff --git a/drivers/net/tun_vnet.h b/drivers/net/tun_vnet.h
index 3364e08dd6e0..5411258eeef6 100644
--- a/drivers/net/tun_vnet.h
+++ b/drivers/net/tun_vnet.h
@@ -180,7 +180,9 @@ static inline int tun_vnet_hdr_put(int sz, struct iov_iter *iter,
 static inline int tun_vnet_hdr_to_skb(unsigned int flags, struct sk_buff *skb,
 				      const struct virtio_net_hdr *hdr)
 {
-	return virtio_net_hdr_to_skb(skb, hdr, tun_vnet_is_little_endian(flags));
+	/* Only tap.c, where a frame always starts with an Ethernet header. */
+	return virtio_net_hdr_to_skb(skb, hdr, true,
+				     tun_vnet_is_little_endian(flags));
 }
 
 /*
diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
index 3135dae031a4..5ffb7075e8ea 100644
--- a/include/linux/virtio_net.h
+++ b/include/linux/virtio_net.h
@@ -111,6 +111,12 @@ virtio_net_l3_start(struct sk_buff *skb, bool has_eth, int *nhoff,
 		 */
 		if (skb->protocol && skb->protocol != h_proto)
 			return false;
+		/* Fill in a missing claim from the frame, so that a later
+		 * guess (virtio_net_hdr_set_proto()) cannot disagree
+		 * with what is validated here.
+		 */
+		if (!skb->protocol)
+			skb->protocol = h_proto;
 		*nhoff = ETH_HLEN;
 		*proto = h_proto;
 		if (eth_type_vlan(*proto)) {
@@ -141,6 +147,8 @@ virtio_net_l3_start(struct sk_buff *skb, bool has_eth, int *nhoff,
 			return false;
 		if (skb->protocol && skb->protocol != *proto)
 			return false;
+		if (!skb->protocol)
+			skb->protocol = *proto;
 	}
 	return true;
 }
@@ -190,6 +198,81 @@ virtio_net_l4_start(struct sk_buff *skb, unsigned int nhoff, __be16 proto,
 	return false;
 }
 
+/* Does checksum metadata match a known TCP or UDP header? */
+static inline bool
+virtio_net_csum_partial_ok_at_offset(struct sk_buff *skb, u8 hdr_gso_type,
+				     unsigned int nhoff, __be16 proto)
+{
+	unsigned int thoff;
+	int ip_proto;
+
+	if (!virtio_net_l4_start(skb, nhoff, proto, &thoff, &ip_proto))
+		return false;
+
+	if (skb_checksum_start_offset(skb) != thoff)
+		return false;
+
+	/* No header field is read here, and __virtio_net_hdr_to_skb() made
+	 * the checksum field linear: check the length without pulling the
+	 * rest of the header into the head.
+	 */
+	switch (ip_proto) {
+	case IPPROTO_TCP:
+		if (skb->csum_offset != offsetof(struct tcphdr, check) ||
+		    skb->len < thoff + sizeof(struct tcphdr))
+			return false;
+		break;
+	case IPPROTO_UDP:
+		if (skb->csum_offset != offsetof(struct udphdr, check) ||
+		    skb->len < thoff + sizeof(struct udphdr))
+			return false;
+		break;
+	default:
+		return false;
+	}
+
+	switch (hdr_gso_type & ~VIRTIO_NET_HDR_GSO_ECN) {
+	case VIRTIO_NET_HDR_GSO_NONE:
+		return true;
+	case VIRTIO_NET_HDR_GSO_TCPV4:
+		return proto == htons(ETH_P_IP) && ip_proto == IPPROTO_TCP;
+	case VIRTIO_NET_HDR_GSO_TCPV6:
+		return proto == htons(ETH_P_IPV6) && ip_proto == IPPROTO_TCP;
+	case VIRTIO_NET_HDR_GSO_UDP:
+	case VIRTIO_NET_HDR_GSO_UDP_L4:
+		return ip_proto == IPPROTO_UDP;
+	default:
+		return false;
+	}
+}
+
+static inline bool
+virtio_net_csum_partial_ok(struct sk_buff *skb, bool has_eth,
+			   u8 hdr_gso_type)
+{
+	int nhoff;
+	__be16 proto;
+
+	if (!virtio_net_l3_start(skb, has_eth, &nhoff, &proto))
+		return false;
+
+	return virtio_net_csum_partial_ok_at_offset(skb, hdr_gso_type, nhoff,
+						   proto);
+}
+
+/*
+ * Handle a packet whose checksum metadata does not match the packet:
+ * GSO packets are dropped, as segmentation needs one checksum per
+ * segment; others are completed in software.
+ */
+static inline int __virtio_net_resolve_csum_partial_mismatch(struct sk_buff *skb)
+{
+	if (skb_is_gso(skb))
+		return -EINVAL;
+
+	return skb_checksum_help(skb) ?: 1;
+}
+
 static inline int __virtio_net_hdr_to_skb(struct sk_buff *skb,
 					  const struct virtio_net_hdr *hdr,
 					  bool little_endian, u8 hdr_gso_type)
@@ -336,11 +419,59 @@ static inline int __virtio_net_hdr_to_skb(struct sk_buff *skb,
 	return 0;
 }
 
+/*
+ * @can_validate: false when the caller cannot tell how the frame will
+ * be parsed.  The checksum metadata is then handled as if it did not
+ * match.
+ * @has_eth: the frame starts with an Ethernet header, see
+ * virtio_net_l3_start().
+ *
+ * Return value:
+ * 0 - success
+ * >0 - checksum was completed in software (slow path)
+ * <0 - failure
+ */
+static inline int
+virtio_net_hdr_to_skb_checked(struct sk_buff *skb,
+			      const struct virtio_net_hdr *hdr,
+			      bool can_validate, bool has_eth,
+			      bool little_endian)
+{
+	int ret = __virtio_net_hdr_to_skb(skb, hdr, little_endian,
+					  hdr->gso_type);
+	__be16 old_protocol;
+
+	if (ret < 0)
+		return ret;
+
+	old_protocol = skb->protocol;
+	if (likely(skb->ip_summed != CHECKSUM_PARTIAL ||
+		   (can_validate &&
+		    virtio_net_csum_partial_ok(skb, has_eth, hdr->gso_type))))
+		return 0;
+
+	/*
+	 * Here we do not trust the checksum metadata.
+	 * __virtio_net_hdr_to_skb set the transport header to csum_start
+	 * from virtio hdr: unset it, so that it is probed later.  Not the
+	 * value from before, which on an skb recycled by napi_reuse_skb()
+	 * is the previous frame's.
+	 */
+	skb_unset_transport_header(skb);
+	/* virtio_net_l3_start() may have filled in skb->protocol from a
+	 * frame that then failed: leave the protocol as the caller had it.
+	 */
+	skb->protocol = old_protocol;
+
+	return __virtio_net_resolve_csum_partial_mismatch(skb);
+}
+
 static inline int virtio_net_hdr_to_skb(struct sk_buff *skb,
 					const struct virtio_net_hdr *hdr,
-					bool little_endian)
+					bool has_eth, bool little_endian)
 {
-	return __virtio_net_hdr_to_skb(skb, hdr, little_endian, hdr->gso_type);
+	return virtio_net_hdr_to_skb_checked(skb, hdr, true, has_eth,
+					     little_endian);
 }
 
 /* This function must be called after virtio_net_hdr_from_skb(). */
@@ -447,6 +578,12 @@ virtio_net_tnl_offsets_ok(struct sk_buff *skb, bool has_eth, bool outer_isv6,
 	return ip_proto == IPPROTO_UDP && outer_th == thoff;
 }
 
+/*
+ * Return value:
+ * 0 - success
+ * >0 - checksum was completed in software (slow path)
+ * <0 - failure
+ */
 static inline int
 virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
 			  const struct virtio_net_hdr_v1_hash_tunnel *vhdr,
@@ -459,16 +596,20 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
 	unsigned int inner_nh, outer_th, inner_th;
 	unsigned int inner_l3min, outer_l3min;
 	u8 gso_inner_type, gso_tunnel_type;
+	__be16 inner_proto;
 	bool outer_isv6, inner_isv6;
 	int ret;
 
 	gso_tunnel_type = hdr->gso_type & VIRTIO_NET_HDR_GSO_UDP_TUNNEL;
 	if (!gso_tunnel_type)
-		return virtio_net_hdr_to_skb(skb, hdr, little_endian);
+		return virtio_net_hdr_to_skb(skb, hdr, has_eth, little_endian);
 
 	/* Tunnel not supported/negotiated, but the hdr asks for it. */
 	if (!tnl_hdr_negotiated)
 		return -EINVAL;
+	if (hdr->flags & VIRTIO_NET_HDR_F_UDP_TUNNEL_CSUM &&
+	    !tnl_csum_negotiated)
+		return -EINVAL;
 
 	/* Either ipv4 or ipv6. */
 	if (gso_tunnel_type == VIRTIO_NET_HDR_GSO_UDP_TUNNEL)
@@ -521,12 +662,20 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
 			return -EINVAL;
 	}
 
-	skb_set_inner_protocol(skb, inner_isv6 ? htons(ETH_P_IPV6) :
-						 htons(ETH_P_IP));
-	if (hdr->flags & VIRTIO_NET_HDR_F_UDP_TUNNEL_CSUM) {
-		if (!tnl_csum_negotiated)
-			return -EINVAL;
+	inner_proto = inner_isv6 ? htons(ETH_P_IPV6) : htons(ETH_P_IP);
 
+	/* NEEDS_CSUM is set, so this is CHECKSUM_PARTIAL.  A packet whose
+	 * inner metadata does not match cannot be segmented, and completing
+	 * the inner checksum alone would leave the outer one to the seed
+	 * the sender put there.
+	 */
+	if (unlikely(!virtio_net_csum_partial_ok_at_offset(skb, gso_inner_type,
+							   inner_nh,
+							   inner_proto)))
+		return -EINVAL;
+
+	skb_set_inner_protocol(skb, inner_proto);
+	if (hdr->flags & VIRTIO_NET_HDR_F_UDP_TUNNEL_CSUM) {
 		skb_shinfo(skb)->gso_type |= SKB_GSO_UDP_TUNNEL_CSUM;
 	} else {
 		skb_shinfo(skb)->gso_type |= SKB_GSO_UDP_TUNNEL;
diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index 930e85e4bf73..9fbfbcba19ae 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -2778,6 +2778,71 @@ static int tpacket_parse_header(struct packet_sock *po, void *frame,
 	return tp_len;
 }
 
+/* Does a port of a bond or team not build an Ethernet header? */
+static int packet_lower_no_eth(struct net_device *lower,
+			       struct netdev_nested_priv *priv)
+{
+	return !dev_has_eth_header(lower);
+}
+
+/* The device says how its frames start.  dev->type alone does not:
+ * TUNSETLINK can make an IFF_TUN device ARPHRD_ETHER while its frames
+ * still start with the L3 header, and such a device has no link layer
+ * header to create.  It can also make an IFF_TAP device something
+ * else, while the device still builds and parses Ethernet headers.
+ *
+ * A link layer header that is not Ethernet is the sender's to fill in
+ * and the device's to read: ipgre takes the protocol of the outer IP
+ * header from it, and for a short frame the network header is left on
+ * it.  What such a frame becomes cannot be told here, so its checksum
+ * metadata is not validated.
+ */
+static int packet_vnet_hdr_to_skb(struct sk_buff *skb,
+				  const struct virtio_net_hdr *vnet_hdr,
+				  int hard_header_len)
+{
+	const struct net_device *dev = skb->dev;
+	/* RTNL is not held, and team changes these on a live device
+	 * (team_setup_by_port()): read each once.
+	 */
+	const struct header_ops *ops = READ_ONCE(dev->header_ops);
+	unsigned short type = READ_ONCE(dev->type);
+	bool has_ll = ops && ops->create;
+	/* @hard_header_len is the value the caller laid the frame out
+	 * with, read once: the device's can have changed since, with its
+	 * type.  An Ethernet header needs room for one.
+	 */
+	bool has_eth = has_ll && hard_header_len >= ETH_HLEN &&
+		       (type == ARPHRD_ETHER || type == ARPHRD_LOOPBACK ||
+			ops->parse_protocol == eth_header_parse_protocol);
+	bool can_validate;
+
+	/* A bond or team has the Ethernet header_ops, type and
+	 * hard_header_len of an Ethernet device whatever its ports are,
+	 * and hands them the frame as it is.  Over an IFF_TUN device that
+	 * TUNSETLINK made ARPHRD_ETHER the frame is L3 from offset 0: the
+	 * device is Ethernet only if every port builds an Ethernet header.
+	 * The callers hold the RCU read lock, and bond and team wait for
+	 * them before such a port transmits.
+	 */
+	if (has_eth && netif_is_lag_master(dev) &&
+	    netdev_walk_all_lower_dev_rcu((struct net_device *)dev,
+					  packet_lower_no_eth, NULL))
+		has_eth = false;
+
+	/* Without header_ops the frame is L3 from offset 0 only if the
+	 * device has no link layer header at all.  ppp and teql have a
+	 * hard_header_len and do not strip it, and for a frame shorter
+	 * than that packet_snd() leaves the network header at offset 0
+	 * all the same: go by the length, not by where the network
+	 * header is.
+	 */
+	can_validate = has_eth || (!has_ll && !hard_header_len);
+
+	return virtio_net_hdr_to_skb_checked(skb, vnet_hdr, can_validate,
+					     has_eth, vio_le());
+}
+
 static int tpacket_snd(struct packet_sock *po, struct msghdr *msg)
 {
 	struct sk_buff *skb = NULL;
@@ -2940,8 +3005,24 @@ static int tpacket_snd(struct packet_sock *po, struct msghdr *msg)
 			}
 		}
 
+		/* Allocated before validation: from there until the frame
+		 * is queued the RCU read lock is held (see packet_snd()).
+		 */
+		uarg = kmalloc_obj(*uarg);
+		if (unlikely(!uarg)) {
+			if (likely(len_sum > 0))
+				err = len_sum;
+			else
+				err = -ENOMEM;
+			goto out_status;
+		}
+
+		rcu_read_lock();
 		if (has_vnet_hdr) {
-			if (virtio_net_hdr_to_skb(skb, &vnet_hdr, vio_le()) < 0) {
+			if (packet_vnet_hdr_to_skb(skb, &vnet_hdr,
+						   hard_header_len) < 0) {
+				rcu_read_unlock();
+				kfree(uarg);
 				tp_len = -EINVAL;
 				goto tpacket_error;
 			}
@@ -2951,15 +3032,6 @@ static int tpacket_snd(struct packet_sock *po, struct msghdr *msg)
 
 		if (has_vnet_hdr)
 			virtio_net_hdr_set_proto(skb, &vnet_hdr);
-
-		uarg = kmalloc_obj(*uarg);
-		if (unlikely(!uarg)) {
-			if (likely(len_sum > 0))
-				err = len_sum;
-			else
-				err = -ENOMEM;
-			goto out_status;
-		}
 		uarg->po = po;
 		uarg->ph = ph;
 		uarg->ubuf.ops = &tpacket_ubuf_ops;
@@ -2975,6 +3047,7 @@ static int tpacket_snd(struct packet_sock *po, struct msghdr *msg)
 
 		status = TP_STATUS_SEND_REQUEST;
 		err = packet_xmit(po, skb);
+		rcu_read_unlock();
 		if (unlikely(err != 0)) {
 			if (err > 0)
 				err = net_xmit_errno(err);
@@ -3162,10 +3235,16 @@ static int packet_snd(struct socket *sock, struct msghdr *msg, size_t len)
 	if (unlikely(extra_len == 4))
 		skb->no_fcs = 1;
 
+	/* Validation decides from the device type: keep it until the
+	 * frame is queued (see team_dev_type_check_change()).
+	 */
+	rcu_read_lock();
 	if (vnet_hdr_sz) {
-		err = virtio_net_hdr_to_skb(skb, &vnet_hdr, vio_le());
-		if (err < 0)
+		err = packet_vnet_hdr_to_skb(skb, &vnet_hdr, hard_header_len);
+		if (err < 0) {
+			rcu_read_unlock();
 			goto out_free;
+		}
 		len += vnet_hdr_sz;
 	}
 
@@ -3175,6 +3254,7 @@ static int packet_snd(struct socket *sock, struct msghdr *msg, size_t len)
 		virtio_net_hdr_set_proto(skb, &vnet_hdr);
 
 	err = packet_xmit(po, skb);
+	rcu_read_unlock();
 
 	if (unlikely(err != 0)) {
 		if (err > 0)
-- 
2.54.0 (Apple Git-157)

