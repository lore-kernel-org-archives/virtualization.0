Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811554;
	b=TpMXOvoYgX/VKn9ZOXUuNboRUa8hJZ1OaezEpSj6RNilwebTeV2DQTKsXL5zunWsQ7Ij
	 USVN0KLTOy/VTrNTJA7jv1waV3LlF0D9kMNgjUJwGvSpf1KCh47fUszbVyeqnBTptbEJ7
	 /i+W1uO8eak6+eBtrz45O7CSihA48WV4ZEN6l7o2dZsVqJqnZWAZHmrUxX0tJdJaKbXJA
	 UE/rv9eUdfsMjW35RTWsK4W0AkW8ucGgldPkMfOetcrIolLykXtLTpmb3R0okB2wCTTrB
	 XnN9fQH3GjP+m+b58UKLmaYZQQkh8POAbfRP7w12F6Y9VuQ8ciImZMiKDdiujkQHOzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811554;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/6joBBOOgTzTvFrN+zHkgtG9ub97xsU1OhwgZVl1XiM=;
	b=fOJOpKRIHacsY/gJC5qqBgI4jRTjFDQqESa4sjaIkFRaYGIhKJ7A6QCptORCq/4sctTT
	 rhAkoakvlvyEQhe1FP0t3lb8LE0xGNJ3c8Rz/7w8RAt/go3hqnenStYaaY+4ldXNEc3Bg
	 0kkhrhaaNcvAQtWnufKSF2NFOWOe2PxuCMQBsS3hf8/LIT8p18k9Tj63thk3pPvIwqoGC
	 +brcxHamB1Lcacit1QLFB2W+/73RznIWhawxkiN39MqygsKydy18HeVapOipEq6YaaGTv
	 dCdGZ8NhHWCDsFN8zL9esRdGBUxCol3fuUcMruPGKJB2qMST/GlOYY5GmsBnBBh30uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2AD9E606A330
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 10:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AD9E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id A342EC936F; Wed,  9 Dec 2026 19:19:12 +0900 (JST)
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
Subject: [PATCH RFC net v13 09/10] virtio_net: check inner_nh_offset against
 VXLAN and GENEVE headers
Date: Wed, 09 Dec 2026 19:12:35 +0900
Message-ID: <20261209.rfcv13.71530.9.zakinko@snowrabbit.org>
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

For a UDP tunnel GSO packet the inner network header is where the
sender says it is.  The inner packet can carry bytes that parse as a
valid IP header at that offset while the real inner header, and so
the real inner transport header, lies elsewhere; the checksum
validation then matches csum_start against a header the device will
not use.

On the IANA ports of VXLAN and GENEVE the offset follows from the
tunnel header in the packet, so check inner_nh_offset against it.
Other ports cannot be told apart and are left as they are.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 include/linux/virtio_net.h | 83 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 80 insertions(+), 3 deletions(-)

diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
index 972f5f773f8b..c7ba78499d85 100644
--- a/include/linux/virtio_net.h
+++ b/include/linux/virtio_net.h
@@ -15,7 +15,9 @@
 #include <net/nsh.h>
 #include <net/tcp.h>
 #include <net/tun_proto.h>
+#include <net/geneve.h>
 #include <net/udp.h>
+#include <net/vxlan.h>
 #include <uapi/linux/tcp.h>
 #include <uapi/linux/virtio_net.h>
 
@@ -735,6 +737,79 @@ virtio_net_ip6_final_dst(struct sk_buff *skb, unsigned int nhoff,
 			     dst, sizeof(*dst));
 }
 
+/* Is the inner network header where the tunnel header puts it?
+ * inner_nh_offset is a sender claim; an inner packet can carry
+ * something that parses as a valid L3 header at the claimed offset
+ * while the real one, and so the real transport header, is elsewhere.
+ * For the IANA ports of VXLAN and GENEVE the real offset follows from
+ * the tunnel header, so check the claim against it.  Other ports
+ * cannot be told apart here, and are left as they are.
+ */
+static inline bool
+virtio_net_tnl_inner_nh_ok(struct sk_buff *skb, unsigned int outer_th,
+			   unsigned int inner_nh, __be16 inner_proto)
+{
+	const struct udphdr *uh;
+	unsigned int off;
+	__be16 proto;
+	int depth;
+
+	off = outer_th + sizeof(*uh);
+	if (!pskb_may_pull(skb, off))
+		return false;
+	uh = (const void *)(skb->data + outer_th);
+
+	switch (ntohs(uh->dest)) {
+	case IANA_VXLAN_UDP_PORT: {
+		const struct vxlanhdr *vxh;
+
+		if (!pskb_may_pull(skb, off + sizeof(*vxh)))
+			return false;
+		vxh = (const void *)(skb->data + off);
+		/* RFC 7348 5: the I flag is set for a valid VNI. */
+		if (!(vxh->vx_flags & VXLAN_HF_VNI))
+			return false;
+		off += sizeof(*vxh);
+		proto = htons(ETH_P_TEB);
+		break;
+	}
+	case GENEVE_UDP_PORT: {
+		const struct genevehdr *gnvh;
+
+		if (!pskb_may_pull(skb, off + sizeof(*gnvh)))
+			return false;
+		gnvh = (const void *)(skb->data + off);
+		/* RFC 8926 3.4: version 0; opt_len counts 4-byte words. */
+		if (gnvh->ver != 0)
+			return false;
+		off += sizeof(*gnvh) + gnvh->opt_len * 4;
+		proto = gnvh->proto_type;
+		break;
+	}
+	default:
+		return true;
+	}
+
+	if (proto == htons(ETH_P_TEB)) {
+		if (!pskb_may_pull(skb, off + ETH_HLEN))
+			return false;
+		proto = ((const struct ethhdr *)(skb->data + off))->h_proto;
+		off += ETH_HLEN;
+		for (depth = 0; eth_type_vlan(proto); depth++) {
+			const struct vlan_hdr *vh;
+
+			if (depth == VLAN_MAX_DEPTH ||
+			    !pskb_may_pull(skb, off + VLAN_HLEN))
+				return false;
+			vh = (const void *)(skb->data + off);
+			proto = vh->h_vlan_encapsulated_proto;
+			off += VLAN_HLEN;
+		}
+	}
+
+	return off == inner_nh && proto == inner_proto;
+}
+
 /* Fill in the outer UDP checksum of a tunnel packet that is not GSO.
  * While the inner checksum is still CHECKSUM_PARTIAL this is local
  * checksum offload, as udp_set_csum() does for udp_tunnel_xmit_skb(),
@@ -908,9 +983,11 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
 
 	/* NEEDS_CSUM is set, so this is CHECKSUM_PARTIAL. */
 	if (unlikely(!virtio_net_hdr_validate_disabled(skb) &&
-		     !virtio_net_csum_partial_ok_at_offset(skb, gso_inner_type,
-							   inner_nh,
-							   inner_proto))) {
+		     (!virtio_net_tnl_inner_nh_ok(skb, outer_th, inner_nh,
+						 inner_proto) ||
+		      !virtio_net_csum_partial_ok_at_offset(skb, gso_inner_type,
+							    inner_nh,
+							    inner_proto)))) {
 		/* __virtio_net_hdr_to_skb set the transport header to
 		 * csum_start: unset it, as virtio_net_hdr_to_skb_checked()
 		 * does.
-- 
2.54.0 (Apple Git-157)

