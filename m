Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811556;
	b=QpJ/V6fTt0ydsrfMnGuaN3dH+ODLjggQGvu4iJkVS69BNZRYokY7wC0VjS+JbiWnb/Jl
	 ZOeOQPjEfDHBtBfM2eMFpH9wG+x5jLo3aEgH/zHCk/QTg6Ocjbmjkziu72DgZroayBpPJ
	 Ovt701O5D/YjmVsYLcfdpWHNxgzD+//ocdhr9fBiOXI3R4NLiHgdjPzpywXbqwGCEBaYI
	 Dpd726GJ2VmW/aYRfhlChbm0O3J+Hk/aePdt24/JbZ5dVLS83ZmpCQRe24clIKHK721gn
	 1lhIBkorsNZnCYcTs/LG8X42sE0OHxo7MN9zx1/HgL3pLTKUA1GO0ejkeWp1vxHoC4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811556;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XgFSofCrq8yrzNcC/9k8Ye1rD2zflo82Ql/FwN8P9OI=;
	b=ooKEdoBHN9wgf00qKOG8X/QkEdto/09/VlRoF2OU2z4sFgrBdUMO78/dG6TJ/HlXNs0w
	 XU7NFIkYMWfAheqjHLaGXPiVYhZbynqqZmJlrfNsfXjUxWAdAw8LIHmhUejiQGWOMRyDG
	 C+z9rwjOBJij6I29Uw86/mWFff5uytC3cYYkyYfVs7tepEvC7Dqc6GElSpFn+8JANhzih
	 jVEgaVcVGNAGyfliHvtxvDqIwFxSOhRNo2xy+/UnvgFmIkmdnDd44rTZ6lMN8PKKv/3Vs
	 CJsEffGJ1YsBIuqk/GN2iLCY6B7wsqis2itxs6LOpPsI2O+E1l4Myx9jGL/GTWd3D+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40764606A33E
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 10:19:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40764606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id BA6AEC9372; Wed,  9 Dec 2026 19:19:14 +0900 (JST)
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
	Jiri Pirko <jiri@resnulli.us>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH RFC net v13 10/10] virtio_net: accept the inner checksum of
 plain encapsulated packets
Date: Wed, 09 Dec 2026 19:12:35 +0900
Message-ID: <20261209.rfcv13.71530.10.zakinko@snowrabbit.org>
In-Reply-To: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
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

A guest whose virtio_net has NETIF_F_HW_CSUM but no UDP tunnel offload
still sends IPIP, GRE and VXLAN or GENEVE packets with the inner TCP or
UDP checksum partial: no tunnel GSO type, and csum_start at the inner
transport header.  virtio_net_csum_partial_ok() only matched csum_start
against the outer transport header, so these well-formed packets were
taken as a mismatch and had their checksum completed at ingress, which
costs a full checksum per packet for an overlay network in the guest.

For packets that are not GSO, look one encapsulation deep when the
outer header does not match.  The inner network header is worked out
from the IPIP, GRE or UDP tunnel header in the packet, the last only
for the IANA ports of VXLAN and GENEVE, so csum_start is still matched
against a header the packet really has.  The UDP tunnel parsing moves
out of virtio_net_tnl_inner_nh_ok() to be shared.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 include/linux/virtio_net.h | 200 ++++++++++++++++++++++++++-----------
 1 file changed, 143 insertions(+), 57 deletions(-)

diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
index c7ba78499d85..b5c0cc05c87c 100644
--- a/include/linux/virtio_net.h
+++ b/include/linux/virtio_net.h
@@ -2,6 +2,7 @@
 #ifndef _LINUX_VIRTIO_NET_H
 #define _LINUX_VIRTIO_NET_H
 
+#include <linux/if_tunnel.h>
 #include <linux/if_vlan.h>
 #include <linux/ip.h>
 #include <linux/ipv6.h>
@@ -309,11 +310,132 @@ virtio_net_csum_partial_ok_at_offset(struct sk_buff *skb, u8 hdr_gso_type,
 	}
 }
 
+/* Skip an inner Ethernet header and its VLAN tags at *@off. */
+static inline bool virtio_net_skip_teb(struct sk_buff *skb, unsigned int *off,
+				       __be16 *proto)
+{
+	int depth;
+
+	if (!pskb_may_pull(skb, *off + ETH_HLEN))
+		return false;
+	*proto = ((const struct ethhdr *)(skb->data + *off))->h_proto;
+	*off += ETH_HLEN;
+	for (depth = 0; eth_type_vlan(*proto); depth++) {
+		const struct vlan_hdr *vh;
+
+		if (depth == VLAN_MAX_DEPTH ||
+		    !pskb_may_pull(skb, *off + VLAN_HLEN))
+			return false;
+		vh = (const void *)(skb->data + *off);
+		*proto = vh->h_vlan_encapsulated_proto;
+		*off += VLAN_HLEN;
+	}
+	return true;
+}
+
+/* Where does the tunnel header behind the UDP header at @th put the
+ * inner network header?  Only the IANA ports of VXLAN and GENEVE are
+ * known.  Returns 1 with *@off and *@proto set, 0 for another port,
+ * -EINVAL if the tunnel header is truncated or malformed.
+ */
+static inline int virtio_net_udp_tnl_inner(struct sk_buff *skb,
+					   unsigned int th, unsigned int *off,
+					   __be16 *proto)
+{
+	const struct udphdr *uh;
+
+	*off = th + sizeof(*uh);
+	if (!pskb_may_pull(skb, *off))
+		return -EINVAL;
+	uh = (const void *)(skb->data + th);
+
+	switch (ntohs(uh->dest)) {
+	case IANA_VXLAN_UDP_PORT: {
+		const struct vxlanhdr *vxh;
+
+		if (!pskb_may_pull(skb, *off + sizeof(*vxh)))
+			return -EINVAL;
+		vxh = (const void *)(skb->data + *off);
+		/* RFC 7348 5: the I flag is set for a valid VNI. */
+		if (!(vxh->vx_flags & VXLAN_HF_VNI))
+			return -EINVAL;
+		*off += sizeof(*vxh);
+		*proto = htons(ETH_P_TEB);
+		break;
+	}
+	case GENEVE_UDP_PORT: {
+		const struct genevehdr *gnvh;
+
+		if (!pskb_may_pull(skb, *off + sizeof(*gnvh)))
+			return -EINVAL;
+		gnvh = (const void *)(skb->data + *off);
+		/* RFC 8926 3.4: version 0; opt_len counts 4-byte words. */
+		if (gnvh->ver != 0)
+			return -EINVAL;
+		*off += sizeof(*gnvh) + gnvh->opt_len * 4;
+		*proto = gnvh->proto_type;
+		break;
+	}
+	default:
+		return 0;
+	}
+
+	if (*proto == htons(ETH_P_TEB) && !virtio_net_skip_teb(skb, off, proto))
+		return -EINVAL;
+	return 1;
+}
+
+/* Where is the inner network header of an IPIP, IPv6-in-IP, GRE, or
+ * VXLAN or GENEVE (IANA port) packet whose transport header is at
+ * @th?  Each is worked out from the headers in the packet, not from
+ * anything the sender claims.
+ */
+static inline bool virtio_net_encap_inner(struct sk_buff *skb,
+					  unsigned int th, int ip_proto,
+					  unsigned int *off, __be16 *proto)
+{
+	const __be16 *greh;
+	__be16 flags;
+
+	switch (ip_proto) {
+	case IPPROTO_IPIP:
+		*off = th;
+		*proto = htons(ETH_P_IP);
+		return true;
+	case IPPROTO_IPV6:
+		*off = th;
+		*proto = htons(ETH_P_IPV6);
+		return true;
+	case IPPROTO_GRE:
+		if (!pskb_may_pull(skb, th + 4))
+			return false;
+		greh = (const void *)(skb->data + th);
+		flags = greh[0];
+		/* As gre_parse_header(): no routing, version 0
+		 * (RFC 2784 2.1); checksum, key and sequence number
+		 * (RFC 2890) are 4 bytes each.
+		 */
+		if (flags & (GRE_VERSION | GRE_ROUTING))
+			return false;
+		*proto = greh[1];
+		*off = th + 4 + (flags & GRE_CSUM ? 4 : 0) +
+		       (flags & GRE_KEY ? 4 : 0) + (flags & GRE_SEQ ? 4 : 0);
+		if (*proto == htons(ETH_P_TEB))
+			return virtio_net_skip_teb(skb, off, proto);
+		return true;
+	case IPPROTO_UDP:
+		return virtio_net_udp_tnl_inner(skb, th, off, proto) > 0;
+	default:
+		return false;
+	}
+}
+
 static inline bool
 virtio_net_csum_partial_ok(struct sk_buff *skb, bool has_eth,
 			   u8 hdr_gso_type)
 {
-	int nhoff;
+	unsigned int thoff, inner;
+	int nhoff, ip_proto;
 	__be16 proto;
 
 	if (!virtio_net_l3_start(skb, has_eth, &nhoff, &proto))
@@ -327,7 +449,22 @@ virtio_net_csum_partial_ok(struct sk_buff *skb, bool has_eth,
 	    !virtio_net_nsh_l3_start(skb, &nhoff, &proto))
 		return false;
 
-	return virtio_net_csum_partial_ok_at_offset(skb, hdr_gso_type, nhoff,
+	if (virtio_net_csum_partial_ok_at_offset(skb, hdr_gso_type, nhoff,
+						 proto))
+		return true;
+
+	/* A guest without tunnel offload, but with NETIF_F_HW_CSUM, leaves
+	 * the inner checksum of IPIP, GRE or UDP tunnel packets partial:
+	 * csum_start is at the inner transport header, behind the outer
+	 * one.  That is not a mismatch, so look one encapsulation deep.
+	 * Not for GSO, where segmentation would need the tunnel GSO type.
+	 */
+	if ((hdr_gso_type & ~VIRTIO_NET_HDR_GSO_ECN) != VIRTIO_NET_HDR_GSO_NONE ||
+	    !virtio_net_l4_start(skb, nhoff, proto, &thoff, &ip_proto) ||
+	    !virtio_net_encap_inner(skb, thoff, ip_proto, &inner, &proto))
+		return false;
+
+	return virtio_net_csum_partial_ok_at_offset(skb, hdr_gso_type, inner,
 						   proto);
 }
 
@@ -749,64 +886,13 @@ static inline bool
 virtio_net_tnl_inner_nh_ok(struct sk_buff *skb, unsigned int outer_th,
 			   unsigned int inner_nh, __be16 inner_proto)
 {
-	const struct udphdr *uh;
 	unsigned int off;
 	__be16 proto;
-	int depth;
-
-	off = outer_th + sizeof(*uh);
-	if (!pskb_may_pull(skb, off))
-		return false;
-	uh = (const void *)(skb->data + outer_th);
-
-	switch (ntohs(uh->dest)) {
-	case IANA_VXLAN_UDP_PORT: {
-		const struct vxlanhdr *vxh;
-
-		if (!pskb_may_pull(skb, off + sizeof(*vxh)))
-			return false;
-		vxh = (const void *)(skb->data + off);
-		/* RFC 7348 5: the I flag is set for a valid VNI. */
-		if (!(vxh->vx_flags & VXLAN_HF_VNI))
-			return false;
-		off += sizeof(*vxh);
-		proto = htons(ETH_P_TEB);
-		break;
-	}
-	case GENEVE_UDP_PORT: {
-		const struct genevehdr *gnvh;
-
-		if (!pskb_may_pull(skb, off + sizeof(*gnvh)))
-			return false;
-		gnvh = (const void *)(skb->data + off);
-		/* RFC 8926 3.4: version 0; opt_len counts 4-byte words. */
-		if (gnvh->ver != 0)
-			return false;
-		off += sizeof(*gnvh) + gnvh->opt_len * 4;
-		proto = gnvh->proto_type;
-		break;
-	}
-	default:
-		return true;
-	}
-
-	if (proto == htons(ETH_P_TEB)) {
-		if (!pskb_may_pull(skb, off + ETH_HLEN))
-			return false;
-		proto = ((const struct ethhdr *)(skb->data + off))->h_proto;
-		off += ETH_HLEN;
-		for (depth = 0; eth_type_vlan(proto); depth++) {
-			const struct vlan_hdr *vh;
-
-			if (depth == VLAN_MAX_DEPTH ||
-			    !pskb_may_pull(skb, off + VLAN_HLEN))
-				return false;
-			vh = (const void *)(skb->data + off);
-			proto = vh->h_vlan_encapsulated_proto;
-			off += VLAN_HLEN;
-		}
-	}
+	int ret;
 
+	ret = virtio_net_udp_tnl_inner(skb, outer_th, &off, &proto);
+	if (ret <= 0)
+		return !ret;
 	return off == inner_nh && proto == inner_proto;
 }
 
-- 
2.54.0 (Apple Git-157)

