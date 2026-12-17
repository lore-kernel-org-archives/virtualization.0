Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526460;
	b=sQflYzw+mVAnWPojpQzKdVDV2ulla4wXz3K/kBzTZwnnc0beDKT3jDmv+rhb6tH1x6CU
	 7XzBpn+NbkPEeKgtnVMTZDoFluneNRAIF8WTTvJlAzCwRrUjxeZkDbCCZ2aMLgLIopAFp
	 5O5sS0DbrK8t7vh8j9QgUyHM3Z/YZbfkiEuXOrPC5e/Y2cVcWeozyJerYHZ7wEnvyNZ/y
	 85dSN6ajrhfZjxp/CJbrAqD8D+5Bq6Nyln6j0TvkgH/TvknyVaeGeJUWDQFyV7aqVEIHh
	 s6X+ftJ8eWbbzHOnjXtr4qmYlImH8jeOOVHNUzVh78S3MotNR9zpIwJaBjPp3hjqGsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526460;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sNVZhDlmjHMAfUrQH43JswpDsJVXTIVTJiSGYGbYVV8=;
	b=p35lVZvOHkFT6oR5BlSihDSjX6qPyOZOS16tvwF0aWw7vK9QiQ9yh6hN08VTBrGxrthn
	 +Zb7U4FjY/Y+EW+vsa0e8E6o9bl3pi8itMBeEjvbQhrHcZ94vOW5IapXhYgHAGXwYsldZ
	 P7NUCR3JBqtv8KXHoHLPppEjodkjkPUGin+4b1EUyfW7tqmpCSddr448D/9tPTOCroVkF
	 GEbPXNesCMlGyeimcEGSMYKNqRAZdcbHYu6sopj4XfA3YJ8cfcib1HgRyE+BfZN91t9S6
	 HFcTxTu9ly+o+tH3qKUOoSVzqqME5gBHvxaGzCWGI9fHfbLNWe4iyJ0jW5em8Eqs/uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C00F60A261E
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C00F60A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 00E05C939F; Fri, 18 Dec 2026 01:54:15 +0900 (JST)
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
Subject: [PATCH RFC net v14 14/15] net: complete an unverified virtio checksum again when the packet leaves
Date: Fri, 18 Dec 2026 01:54:14 +0900
Message-ID: <20261217165415.20980-15-zakinko@snowrabbit.org>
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

A checksum request that cannot be matched to a TCP or UDP header is
completed at ingress, so that whatever looks at the packet sees the
bytes that leave.  A program on the path that writes to the packet and
leaves the checksum to CHECKSUM_PARTIAL, a tc pedit action without a
csum action for one, then sends out a stale checksum where it sent a
right one before: the inner checksum behind GUE, MPLS over UDP or any
other header that is not followed.

Note in an skb extension where the checksum was stored, what was
stored and what the field held before.  Where the packet leaves the
stack, in validate_xmit_skb(), for the reader of a tap and in generic
XDP_TX, the sum is taken again from the note and stored if it differs.

The note is taken only for a request that starts behind the network
header, which is all the stack itself writes to when it forwards.  It
is dropped when the frame has another length at egress, when the packet
is GSO or CHECKSUM_PARTIAL by then, and when the field no longer holds
what was stored.  skb_scrub_packet() drops it with the other
extensions.

What a hook saw is still what leaves unless something behind the hook
writes to the bytes the request sums.  Then the two bytes the request
names change with the sum, as they did before the series, and for a
request that names something else than a checksum a sender who knows
what will be written can tell what they change to.  For that one case
this takes back what completing at ingress gave: the hook and the wire
see different bytes at csum_offset.

SKB_EXT_CSUM_REDO is the eighth extension.  With all the others
configured that is the last bit of skb->active_extensions.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 drivers/net/Kconfig        |   3 +
 drivers/net/tap.c          |   6 ++
 include/linux/netdevice.h  |  22 +++++++
 include/linux/skbuff.h     |  31 ++++++++++
 include/linux/virtio_net.h |  40 ++++++++++++-
 net/Kconfig                |   4 ++
 net/core/dev.c             | 120 +++++++++++++++++++++++++++++++++++++
 net/core/skbuff.c          |   5 ++
 net/packet/Kconfig         |   1 +
 9 files changed, 229 insertions(+), 3 deletions(-)

diff --git a/drivers/net/Kconfig b/drivers/net/Kconfig
index ff79c466712d..1a7fab1e75f3 100644
--- a/drivers/net/Kconfig
+++ b/drivers/net/Kconfig
@@ -392,6 +392,7 @@ config TUN
 	tristate "Universal TUN/TAP device driver support"
 	depends on INET
 	select CRC32
+	select NET_CSUM_REDO
 	help
 	  TUN/TAP provides packet reception and transmission for user space
 	  programs.  It can be viewed as a simple Point-to-Point or Ethernet
@@ -414,6 +415,7 @@ config TUN
 
 config TAP
 	tristate
+	select NET_CSUM_REDO
 	help
 	  This option is selected by any driver implementing tap user space
 	  interface for a virtual interface to re-use core tap functionality.
@@ -446,6 +448,7 @@ config VIRTIO_NET
 	select NET_FAILOVER
 	select DIMLIB
 	select PAGE_POOL
+	select NET_CSUM_REDO
 	help
 	  This is the virtual network driver for virtio.  It can be used with
 	  QEMU based VMMs (like KVM or Xen).  Say Y or M.
diff --git a/drivers/net/tap.c b/drivers/net/tap.c
index e37d09a17a78..b3f5a3f91838 100644
--- a/drivers/net/tap.c
+++ b/drivers/net/tap.c
@@ -271,6 +271,12 @@ rx_handler_result_t tap_handle_frame(struct sk_buff **pskb)
 
 	skb_push(skb, ETH_HLEN);
 
+	/* The reader is where this packet leaves the stack. */
+	if (unlikely(skb_checksum_redo(skb))) {
+		drop_reason = SKB_DROP_REASON_SKB_CSUM;
+		goto drop;
+	}
+
 	/* Apply the forward feature mask so that we perform segmentation
 	 * according to users wishes.  This only works if VNET_HDR is
 	 * enabled.
diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 0ef84dbbd825..08aa735c7a6a 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -5381,6 +5381,28 @@ void netdev_lower_state_changed(struct net_device *lower_dev,
 void netdev_rss_key_fill(void *buffer, size_t len);
 
 int skb_checksum_help(struct sk_buff *skb);
+#ifdef CONFIG_NET_CSUM_REDO
+int skb_checksum_help_redo(struct sk_buff *skb);
+int __skb_checksum_redo(struct sk_buff *skb);
+
+/* Called where a packet leaves the stack for a device or a reader. */
+static inline int skb_checksum_redo(struct sk_buff *skb)
+{
+	if (likely(!skb_ext_exist(skb, SKB_EXT_CSUM_REDO)))
+		return 0;
+	return __skb_checksum_redo(skb);
+}
+#else
+static inline int skb_checksum_help_redo(struct sk_buff *skb)
+{
+	return skb_checksum_help(skb);
+}
+
+static inline int skb_checksum_redo(struct sk_buff *skb)
+{
+	return 0;
+}
+#endif
 int skb_crc32c_csum_help(struct sk_buff *skb);
 int skb_csum_hwoffload_help(struct sk_buff *skb,
 			    const netdev_features_t features);
diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index cf6a8e64b403..fadacb4db407 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -5061,6 +5061,9 @@ enum skb_ext_id {
 #endif
 #if IS_ENABLED(CONFIG_CAN)
 	SKB_EXT_CAN,
+#endif
+#ifdef CONFIG_NET_CSUM_REDO
+	SKB_EXT_CSUM_REDO,
 #endif
 	SKB_EXT_NUM, /* must be last */
 };
@@ -5082,6 +5085,24 @@ struct skb_ext {
 	char data[] __aligned(8);
 };
 
+/**
+ *	struct skb_csum_redo - a checksum completed at ingress, to redo at egress
+ *	@len: length of the frame when the checksum was completed
+ *	@start: where the sum starts, from the start of the frame
+ *	@offset: where the checksum is stored, from @start
+ *	@seed: what the checksum field held before
+ *	@check: the checksum that was stored
+ *
+ *	See skb_checksum_help_redo().
+ */
+struct skb_csum_redo {
+	u32 len;
+	u16 start;
+	u16 offset;
+	__sum16 seed;
+	__sum16 check;
+};
+
 struct skb_ext *__skb_ext_alloc(gfp_t flags);
 void *__skb_ext_set(struct sk_buff *skb, enum skb_ext_id id,
 		    struct skb_ext *ext);
@@ -5163,6 +5184,16 @@ static inline void skb_ext_copy(struct sk_buff *dst, const struct sk_buff *s) {}
 static inline bool skb_has_extensions(struct sk_buff *skb) { return false; }
 #endif /* CONFIG_SKB_EXTENSIONS */
 
+/* The frame no longer ends where it did: a checksum that
+ * skb_checksum_help_redo() completed is not redone.
+ */
+static inline void skb_csum_redo_forget(struct sk_buff *skb)
+{
+#ifdef CONFIG_NET_CSUM_REDO
+	skb_ext_del(skb, SKB_EXT_CSUM_REDO);
+#endif
+}
+
 static inline void nf_reset_ct(struct sk_buff *skb)
 {
 #if defined(CONFIG_NF_CONNTRACK) || defined(CONFIG_NF_CONNTRACK_MODULE)
diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
index 9b899f668af6..18bbff300354 100644
--- a/include/linux/virtio_net.h
+++ b/include/linux/virtio_net.h
@@ -629,16 +629,47 @@ virtio_net_csum_partial_ok(struct sk_buff *skb, bool has_eth,
 	return false;
 }
 
+/* Does the checksum request start behind the network header?  Then
+ * nothing on the way of a forwarded packet writes to the bytes it sums
+ * but what the administrator put there: the stack itself changes the
+ * TTL or hop limit, the ECN bits and the IPv4 header checksum, all in
+ * front of the transport header.
+ */
+static inline bool virtio_net_csum_behind_l3(struct sk_buff *skb, bool has_eth)
+{
+	unsigned int thoff;
+	int nhoff, ip_proto;
+	__be16 proto;
+
+	if (!virtio_net_l3_start(skb, has_eth, &nhoff, &proto))
+		return false;
+	if (proto == htons(ETH_P_NSH) &&
+	    !virtio_net_nsh_l3_start(skb, &nhoff, &proto))
+		return false;
+	if (!virtio_net_l4_start(skb, nhoff, proto, &thoff, &ip_proto))
+		return false;
+
+	return skb_checksum_start_offset(skb) >= thoff;
+}
+
 /*
  * Handle a packet whose checksum metadata does not match the packet:
  * GSO packets are dropped, as segmentation needs one checksum per
  * segment; others are completed in software.
+ *
+ * @redo: the request may be a true one for a header that is not
+ * followed, and sums nothing the stack writes to: note it, so that the
+ * checksum is completed again when the packet leaves, see
+ * skb_checksum_help_redo().
  */
-static inline int __virtio_net_resolve_csum_partial_mismatch(struct sk_buff *skb)
+static inline int
+__virtio_net_resolve_csum_partial_mismatch(struct sk_buff *skb, bool redo)
 {
 	if (skb_is_gso(skb))
 		return -EINVAL;
 
+	if (redo)
+		return skb_checksum_help_redo(skb) ?: 1;
 	return skb_checksum_help(skb) ?: 1;
 }
 
@@ -809,6 +840,7 @@ virtio_net_hdr_to_skb_checked(struct sk_buff *skb,
 	int ret = __virtio_net_hdr_to_skb(skb, hdr, little_endian,
 					  hdr->gso_type);
 	__be16 old_protocol;
+	bool redo;
 
 	if (ret < 0)
 		return ret;
@@ -832,12 +864,13 @@ virtio_net_hdr_to_skb_checked(struct sk_buff *skb,
 	 * is the previous frame's.
 	 */
 	skb_unset_transport_header(skb);
+	redo = can_validate && virtio_net_csum_behind_l3(skb, has_eth);
 	/* virtio_net_l3_start() may have filled in skb->protocol from a
 	 * frame that then failed: leave the protocol as the caller had it.
 	 */
 	skb->protocol = old_protocol;
 
-	return __virtio_net_resolve_csum_partial_mismatch(skb);
+	return __virtio_net_resolve_csum_partial_mismatch(skb, redo);
 }
 
 static inline int virtio_net_hdr_to_skb(struct sk_buff *skb,
@@ -1349,7 +1382,8 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
 		 */
 		skb_unset_transport_header(skb);
 
-		ret = __virtio_net_resolve_csum_partial_mismatch(skb);
+		/* Not redone: the outer checksum below is summed over it. */
+		ret = __virtio_net_resolve_csum_partial_mismatch(skb, false);
 		if (ret > 0 && hdr->flags & VIRTIO_NET_HDR_F_UDP_TUNNEL_CSUM) {
 			int err = virtio_net_tnl_set_outer_csum(skb, outer_isv6,
 								outer_nh,
diff --git a/net/Kconfig b/net/Kconfig
index 76ab44aa439a..e63723dc3d45 100644
--- a/net/Kconfig
+++ b/net/Kconfig
@@ -66,6 +66,10 @@ config SKB_DECRYPTED
 config SKB_EXTENSIONS
 	bool
 
+config NET_CSUM_REDO
+	bool
+	select SKB_EXTENSIONS
+
 config NET_DEVMEM
 	def_bool y
 	depends on DMA_SHARED_BUFFER
diff --git a/net/core/dev.c b/net/core/dev.c
index cbf013c35497..8b3ef9d58b31 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -3727,6 +3727,118 @@ int skb_checksum_help(struct sk_buff *skb)
 }
 EXPORT_SYMBOL(skb_checksum_help);
 
+#ifdef CONFIG_NET_CSUM_REDO
+/**
+ * skb_checksum_help_redo - complete a checksum that may have to be redone
+ * @skb: the packet, CHECKSUM_PARTIAL with csum_start and csum_offset from
+ *	a sender that is not trusted
+ *
+ * For a checksum request that could not be matched to a checksum field.
+ * The checksum is completed now, as skb_checksum_help() does, so that
+ * whatever looks at the packet from here on sees the bytes that leave.
+ * What was done is noted in an skb extension, and skb_checksum_redo()
+ * completes the checksum again where the packet leaves the stack.  That
+ * changes nothing unless the packet was written to in between by
+ * something that left the checksum alone, as a program does that relies
+ * on CHECKSUM_PARTIAL: a tc pedit action without a csum action for one.
+ *
+ * The caller has made sure that the sum starts behind the network
+ * header.  The stack writes to that header itself when it forwards.
+ *
+ * The note is lost when the extensions are (skb_scrub_packet()), and
+ * dropped when the frame has another length at egress, or a checksum
+ * field that holds something else than was stored here: it was updated
+ * by something that knows it for a checksum.
+ */
+int skb_checksum_help_redo(struct sk_buff *skb)
+{
+	struct skb_csum_redo *redo;
+	unsigned int start, off;
+	__sum16 seed;
+	int ret;
+
+	if (skb->ip_summed != CHECKSUM_PARTIAL || skb_is_gso(skb))
+		return skb_checksum_help(skb);
+
+	start = skb_checksum_start_offset(skb);
+	off = start + skb->csum_offset;
+	if (off + sizeof(__sum16) > skb_headlen(skb))
+		return skb_checksum_help(skb);
+	seed = *(__sum16 *)(skb->data + off);
+
+	ret = skb_checksum_help(skb);
+	if (ret)
+		return ret;
+
+	/* Without the note the checksum is not redone, nothing else. */
+	redo = skb_ext_add(skb, SKB_EXT_CSUM_REDO);
+	if (redo) {
+		redo->len = skb->len;
+		redo->start = start;
+		redo->offset = skb->csum_offset;
+		redo->seed = seed;
+		redo->check = *(__sum16 *)(skb->data + off);
+	}
+	return 0;
+}
+EXPORT_SYMBOL(skb_checksum_help_redo);
+
+int __skb_checksum_redo(struct sk_buff *skb)
+{
+	const struct skb_csum_redo *note;
+	struct skb_csum_redo redo, *upd;
+	unsigned int off;
+	__sum16 check;
+	__wsum csum;
+	int ret;
+
+	note = skb_ext_find(skb, SKB_EXT_CSUM_REDO);
+	if (!note)
+		return 0;
+	redo = *note;
+	off = redo.start + redo.offset;
+
+	/* Something else has taken charge of the checksum, or of the
+	 * frame.
+	 */
+	if (skb->ip_summed == CHECKSUM_PARTIAL || skb_is_gso(skb) ||
+	    skb->len != redo.len || !skb_frags_readable(skb) ||
+	    !pskb_may_pull(skb, off + sizeof(__sum16)) ||
+	    *(__sum16 *)(skb->data + off) != redo.check)
+		goto forget;
+
+	/* As in skb_checksum_help(). */
+	if (skb_has_shared_frag(skb) && __skb_linearize(skb))
+		goto forget;
+
+	/* The sum as it was taken at ingress, with the seed where the
+	 * checksum is now.
+	 */
+	csum = skb_checksum(skb, redo.start, skb->len - redo.start, 0);
+	csum = csum_block_sub(csum, csum_unfold(redo.check), redo.offset);
+	csum = csum_block_add(csum, csum_unfold(redo.seed), redo.offset);
+	check = csum_fold(csum) ?: CSUM_MANGLED_0;
+	if (check == redo.check)
+		return 0;
+
+	ret = skb_ensure_writable(skb, off + sizeof(__sum16));
+	if (ret)
+		return ret;
+	*(__sum16 *)(skb->data + off) = check;
+
+	/* A device stacked below this one may redo it once more. */
+	upd = skb_ext_add(skb, SKB_EXT_CSUM_REDO);
+	if (upd)
+		upd->check = check;
+	return 0;
+
+forget:
+	skb_ext_del(skb, SKB_EXT_CSUM_REDO);
+	return 0;
+}
+EXPORT_SYMBOL(__skb_checksum_redo);
+#endif
+
 #ifdef CONFIG_NET_CRC32C
 int skb_crc32c_csum_help(struct sk_buff *skb)
 {
@@ -4216,6 +4328,9 @@ static struct sk_buff *validate_xmit_skb(struct sk_buff *skb, struct net_device
 	if (unlikely(!skb))
 		goto out_null;
 
+	if (unlikely(skb_checksum_redo(skb)))
+		goto out_kfree_skb;
+
 	/* Only fraglist GSO, whose segments already carry valid checksums,
 	 * can be handed to a device as CHECKSUM_UNNECESSARY. Any other GSO
 	 * skb has no csum_start for the device to segment from. NONE means
@@ -5881,6 +5996,10 @@ void generic_xdp_tx(struct sk_buff *skb, const struct bpf_prog *xdp_prog)
 	bool free_skb = true;
 	int cpu, rc;
 
+	/* Not through validate_xmit_skb(). */
+	if (unlikely(skb_checksum_redo(skb)))
+		goto drop;
+
 	txq = netdev_core_pick_tx(dev, skb, NULL);
 	cpu = smp_processor_id();
 	HARD_TX_LOCK(dev, txq, cpu);
@@ -5890,6 +6009,7 @@ void generic_xdp_tx(struct sk_buff *skb, const struct bpf_prog *xdp_prog)
 			free_skb = false;
 	}
 	HARD_TX_UNLOCK(dev, txq);
+drop:
 	if (free_skb) {
 		trace_xdp_exception(dev, xdp_prog, XDP_TX);
 		dev_core_stats_tx_dropped_inc(dev);
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a1..e4cc10205944 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -2856,6 +2856,8 @@ static int pskb_trim_rcsum_complete(struct sk_buff *skb, unsigned int len)
  */
 int pskb_trim_rcsum_slow(struct sk_buff *skb, unsigned int len)
 {
+	skb_csum_redo_forget(skb);
+
 	if (skb->ip_summed == CHECKSUM_COMPLETE) {
 		int err;
 
@@ -5300,6 +5302,9 @@ static const u8 skb_ext_type_len[] = {
 #if IS_ENABLED(CONFIG_CAN)
 	[SKB_EXT_CAN] = SKB_EXT_CHUNKSIZEOF(struct can_skb_ext),
 #endif
+#ifdef CONFIG_NET_CSUM_REDO
+	[SKB_EXT_CSUM_REDO] = SKB_EXT_CHUNKSIZEOF(struct skb_csum_redo),
+#endif
 };
 
 static __always_inline __no_profile unsigned int skb_ext_total_length(void)
diff --git a/net/packet/Kconfig b/net/packet/Kconfig
index 2997382d597c..89a0853f5ebd 100644
--- a/net/packet/Kconfig
+++ b/net/packet/Kconfig
@@ -5,6 +5,7 @@
 
 config PACKET
 	tristate "Packet socket"
+	select NET_CSUM_REDO
 	help
 	  The Packet protocol is used by applications which communicate
 	  directly with network devices without an intermediate network
-- 
2.54.0 (Apple Git-157)

