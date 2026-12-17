Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526458;
	b=xWERxLUNDYscMJJsbJO04OlbIppkiGS3xa08JmOtgRfW2BWsPTRqXBY+rAOgnu3/tseW
	 IRiyiXZYC9MvJ/NCWBdYmuY0H6Ft92+gSPNKEDZ8zhMUHFoUlqxbJ3pFVdgyjvEnsvUNW
	 Mw1bO4mWX7wH1zBrd3UUbk1y9dbARnc3u7gcyf9n3VHRMg1p20MRU5L6BKYt+P6CYNv6k
	 fYwIG1TgSlFiOj0kUxTnQwojfSCzdadeSoqU1YEu77na/lffWEhaBj8BQgCVEdEawY62w
	 UT8eGUIZEv6gfhObErytwqAf9KTZLukj/g39RCRVq+/0EJmLECW3rnnFh9HfU2w6V5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526458;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LqzlTcyHKO0htQRJc/y4hTiwxMAc9T6XZMgH9gQFLsg=;
	b=2EIL3s/2toxKa5F6/KlXBecCcQRsEbzWXdrqKkaLb1Is1TwjMJBB8ZgdXlUYGztRqYZ/
	 n+LpN0tZ4tftSG19zhZtpZZYzhwnkxG9ZG/80O5MoSIQwNaDJiiwKMMyJ7ysHc/2+GxbC
	 fclOE7VhG9sBDBe0h7n0cmQRXh7Qr1Gn7ZxrFaOxls7Gf5Ph2nGF/NKdXG9sN7SH757hd
	 k2bcP8l/twHgTC2rGXVje3BemInvsYsBpmbkbcqQISkvhkusIu0GVHtOY6Cwa0VUJhgCC
	 YUT2d/0i77g6cW1I4CexO88JORLaZinp5lQoV/futdUEtpHBeLmSqz7vyLQc9rXbNyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97871606A32E
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97871606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 4CB7FC9335; Fri, 18 Dec 2026 01:54:15 +0900 (JST)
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
Subject: [PATCH RFC net v14 02/15] net: account for ingress-resolved virtio net hdr state
Date: Fri, 18 Dec 2026 01:54:02 +0900
Message-ID: <20261217165415.20980-3-zakinko@snowrabbit.org>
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

A later patch will add ingress resolution of uncommon virtio net
hdr checksum metadata (software checksum completion at ingress) which
adds performance overhead to the packet processing.

We should make it visible, so a hypothetical workload relying on
uncommon metadata can be distinguished from none at all. This way issues
in the parsing will be reported and not quietly pay the host-CPU
checksum overhead instead of offload.

Flip every call to virtio_net_hdr_to_skb to test for negative errno
only.  The um vector raw transport even ignored the return value
altogether: rejected packets went on into the stack with their
metadata unvalidated, so check it there as well.

Have tun count these events per device as rx_csum_sw, exposed via
ethtool -S.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
[showta: rebased on the has_eth argument of virtio_net_hdr_tnl_to_skb();
 rx_csum_sw is a u64_stats_t per CPU: as a plain per-CPU long its load
 in tun_get_ethtool_stats() raced with the receive path under KCSAN, and
 it wrapped at 2^32 on a 32-bit kernel.  The counter is newer than
 Willem's review of this patch, so his tag is not carried over; the
 per-CPU pointer there is named pcpu_stats so that it does not shadow
 the unused stats argument]
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 arch/um/drivers/vector_transports.c |  4 +-
 drivers/net/tap.c                   |  4 +-
 drivers/net/tun.c                   | 89 +++++++++++++++++++++++++++--
 drivers/net/virtio_net.c            |  2 +-
 net/packet/af_packet.c              |  4 +-
 5 files changed, 93 insertions(+), 10 deletions(-)

diff --git a/arch/um/drivers/vector_transports.c b/arch/um/drivers/vector_transports.c
index 786f6badc52d..6cab3485d82c 100644
--- a/arch/um/drivers/vector_transports.c
+++ b/arch/um/drivers/vector_transports.c
@@ -207,7 +207,9 @@ static int raw_verify_header(
 		);
 	}
 	skb_set_network_header(skb, ETH_HLEN);
-	virtio_net_hdr_to_skb(skb, vheader, virtio_legacy_is_little_endian());
+	if (virtio_net_hdr_to_skb(skb, vheader,
+			virtio_legacy_is_little_endian()) < 0)
+		return -1;
 	return 0;
 }
 
diff --git a/drivers/net/tap.c b/drivers/net/tap.c
index 81dd616909d5..e37d09a17a78 100644
--- a/drivers/net/tap.c
+++ b/drivers/net/tap.c
@@ -654,7 +654,7 @@ static ssize_t tap_get_user(struct tap_queue *q, void *msg_control,
 
 	if (vnet_hdr_len) {
 		err = tun_vnet_hdr_to_skb(q->flags, skb, &vnet_hdr);
-		if (err) {
+		if (err < 0) {
 			rcu_read_unlock();
 			drop_reason = SKB_DROP_REASON_DEV_HDR;
 			goto err_kfree;
@@ -1094,7 +1094,7 @@ static int tap_get_user_xdp(struct tap_queue *q, struct xdp_buff *xdp)
 
 	if (vnet_hdr_len) {
 		err = tun_vnet_hdr_to_skb(q->flags, skb, gso);
-		if (err) {
+		if (err < 0) {
 			rcu_read_unlock();
 			goto err_kfree;
 		}
diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index ae05b1e58aba..ea7461f85470 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -180,6 +180,12 @@ struct tun_prog {
  * device, socket filter, sndbuf and vnet header size were restore when the
  * file were attached to a persist device.
  */
+/* What ethtool -S reports and dev->tstats has no field for. */
+struct tun_pcpu_stats {
+	u64_stats_t rx_csum_sw;
+	struct u64_stats_sync syncp;
+};
+
 struct tun_struct {
 	struct tun_file __rcu	*tfiles[MAX_TAP_QUEUES];
 	unsigned int            numqueues;
@@ -211,6 +217,8 @@ struct tun_struct {
 	u32 flow_count;
 	u32 rx_batched;
 	atomic_long_t rx_frame_errors;
+	/* Per CPU: bumped on the receive path of every queue. */
+	struct tun_pcpu_stats __percpu *pcpu_stats;
 	struct bpf_prog __rcu *xdp_prog;
 	struct tun_prog __rcu *steering_prog;
 	struct tun_prog __rcu *filter_prog;
@@ -978,6 +986,12 @@ static int tun_net_init(struct net_device *dev)
 	if (err < 0)
 		return err;
 
+	tun->pcpu_stats = netdev_alloc_pcpu_stats(struct tun_pcpu_stats);
+	if (!tun->pcpu_stats) {
+		security_tun_dev_free_security(tun->security);
+		return -ENOMEM;
+	}
+
 	tun_flow_init(tun);
 
 	dev->pcpu_stat_type = NETDEV_PCPU_STAT_TSTATS;
@@ -999,6 +1013,7 @@ static int tun_net_init(struct net_device *dev)
 			 ifr->ifr_flags & IFF_NAPI_FRAGS, false);
 	if (err < 0) {
 		tun_flow_uninit(tun);
+		free_percpu(tun->pcpu_stats);
 		security_tun_dev_free_security(tun->security);
 		return err;
 	}
@@ -1801,6 +1816,22 @@ static struct sk_buff *tun_build_skb(struct tun_struct *tun,
 	return NULL;
 }
 
+/* Called from process context only, like dev_sw_netstats_rx_add() in
+ * tun_get_user(): disabling preemption is enough to keep the writers
+ * of one CPU apart.
+ */
+static void tun_rx_csum_sw_inc(struct tun_struct *tun)
+{
+	struct tun_pcpu_stats *stats;
+
+	preempt_disable();
+	stats = this_cpu_ptr(tun->pcpu_stats);
+	u64_stats_update_begin(&stats->syncp);
+	u64_stats_inc(&stats->rx_csum_sw);
+	u64_stats_update_end(&stats->syncp);
+	preempt_enable();
+}
+
 /* Get packet from user space buffer */
 static ssize_t tun_get_user(struct tun_struct *tun, struct tun_file *tfile,
 			    void *msg_control, struct iov_iter *from,
@@ -1969,11 +2000,15 @@ static ssize_t tun_get_user(struct tun_struct *tun, struct tun_file *tfile,
 		break;
 	}
 
-	if (tun_vnet_hdr_tnl_to_skb(tun->flags, features, skb, &hdr,
-				    (tun->flags & TUN_TYPE_MASK) == IFF_TAP)) {
+	err = tun_vnet_hdr_tnl_to_skb(tun->flags, features, skb, &hdr,
+				      (tun->flags & TUN_TYPE_MASK) == IFF_TAP);
+	if (err < 0) {
 		atomic_long_inc(&tun->rx_frame_errors);
 		err = -EINVAL;
 		goto free_skb;
+	} else if (err > 0) {
+		tun_rx_csum_sw_inc(tun);
+		err = 0;
 	}
 
 	if ((tun->flags & TUN_TYPE_MASK) == IFF_TAP)
@@ -2446,6 +2481,7 @@ static void tun_free_netdev(struct net_device *dev)
 	BUG_ON(!(list_empty(&tun->disabled)));
 
 	tun_flow_uninit(tun);
+	free_percpu(tun->pcpu_stats);
 	security_tun_dev_free_security(tun->security);
 	__tun_set_ebpf(tun, &tun->steering_prog, NULL);
 	__tun_set_ebpf(tun, &tun->filter_prog, NULL);
@@ -2663,12 +2699,15 @@ static int tun_xdp_one(struct tun_struct *tun,
 	/* Frames always start with an Ethernet header here, as the
 	 * eth_type_trans() call below expects.
 	 */
-	if (tun_vnet_hdr_tnl_to_skb(tun->flags, features, skb, tnl_hdr,
-				    true)) {
+	ret = tun_vnet_hdr_tnl_to_skb(tun->flags, features, skb, tnl_hdr, true);
+	if (ret < 0) {
 		atomic_long_inc(&tun->rx_frame_errors);
 		kfree_skb(skb);
 		ret = -EINVAL;
 		goto out;
+	} else if (ret > 0) {
+		tun_rx_csum_sw_inc(tun);
+		ret = 0;
 	}
 
 	skb->protocol = eth_type_trans(skb, tun->dev);
@@ -3821,7 +3860,49 @@ static void tun_get_channels(struct net_device *dev,
 	channels->max_combined = tun->flags & IFF_MULTI_QUEUE ? MAX_TAP_QUEUES : 1;
 }
 
+#define TUN_STATS_LEN	1
+static const char tun_ethtool_strings[TUN_STATS_LEN][ETH_GSTRING_LEN] = {
+	"rx_csum_sw",
+};
+
+static int tun_get_sset_count(struct net_device *dev, int sset)
+{
+	return sset == ETH_SS_STATS ? TUN_STATS_LEN : -EOPNOTSUPP;
+}
+
+static void tun_get_strings(struct net_device *dev, u32 stringset, u8 *data)
+{
+	if (stringset == ETH_SS_STATS)
+		memcpy(data, tun_ethtool_strings,
+		       sizeof(tun_ethtool_strings));
+}
+
+static void tun_get_ethtool_stats(struct net_device *dev,
+				  struct ethtool_stats *stats, u64 *data)
+{
+	struct tun_struct *tun = netdev_priv(dev);
+	u64 sum = 0;
+	int cpu;
+
+	for_each_possible_cpu(cpu) {
+		const struct tun_pcpu_stats *pcpu_stats;
+		unsigned int start;
+		u64 val;
+
+		pcpu_stats = per_cpu_ptr(tun->pcpu_stats, cpu);
+		do {
+			start = u64_stats_fetch_begin(&pcpu_stats->syncp);
+			val = u64_stats_read(&pcpu_stats->rx_csum_sw);
+		} while (u64_stats_fetch_retry(&pcpu_stats->syncp, start));
+		sum += val;
+	}
+	data[0] = sum;
+}
+
 static const struct ethtool_ops tun_ethtool_ops = {
+	.get_sset_count		= tun_get_sset_count,
+	.get_strings		= tun_get_strings,
+	.get_ethtool_stats	= tun_get_ethtool_stats,
 	.supported_coalesce_params = ETHTOOL_COALESCE_RX_MAX_FRAMES,
 	.get_drvinfo	= tun_get_drvinfo,
 	.get_msglevel	= tun_get_msglevel,
diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 1cd64f9e12e7..fb9359ef48ab 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -2548,7 +2548,7 @@ static void virtnet_receive_done(struct virtnet_info *vi, struct receive_queue *
 	skb_set_network_header(skb, ETH_HLEN);
 	if (virtio_net_hdr_tnl_to_skb(skb, &hdr->tnl_hdr, true, vi->rx_tnl,
 				      vi->rx_tnl_csum,
-				      virtio_is_little_endian(vi->vdev))) {
+				      virtio_is_little_endian(vi->vdev)) < 0) {
 		net_warn_ratelimited("%s: bad gso: type: %x, size: %u, flags %x tunnel %d tnl csum %d\n",
 				     dev->name, hdr->hdr.gso_type,
 				     hdr->hdr.gso_size, hdr->hdr.flags,
diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index e0ebd0627509..930e85e4bf73 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -2941,7 +2941,7 @@ static int tpacket_snd(struct packet_sock *po, struct msghdr *msg)
 		}
 
 		if (has_vnet_hdr) {
-			if (virtio_net_hdr_to_skb(skb, &vnet_hdr, vio_le())) {
+			if (virtio_net_hdr_to_skb(skb, &vnet_hdr, vio_le()) < 0) {
 				tp_len = -EINVAL;
 				goto tpacket_error;
 			}
@@ -3164,7 +3164,7 @@ static int packet_snd(struct socket *sock, struct msghdr *msg, size_t len)
 
 	if (vnet_hdr_sz) {
 		err = virtio_net_hdr_to_skb(skb, &vnet_hdr, vio_le());
-		if (err)
+		if (err < 0)
 			goto out_free;
 		len += vnet_hdr_sz;
 	}
-- 
2.54.0 (Apple Git-157)

