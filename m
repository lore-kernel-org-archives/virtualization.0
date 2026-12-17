Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526459;
	b=wAJ/mjPyq5BhJ7oDA2RoAo41LMowUjNKT+2raTkfradm0jS7vJvtlbVVDlICXlhYAqvw
	 5sULSD9YTtsomPV7P0j18lf2Z7ju5YAqLebfI54RUL3r6wLpwksa2JvRo7LTOWjnsMMld
	 eszLs2r9gFydNXLB3LZyOFqkgBENpz4kbx/D6D7p5rV+94KFl2WAUv+8POFZ6+MoBgOup
	 OeN4Xkt2mCtCjVhYgyPidoLcDAI/mYQwZzI8lp5aepcUOUVIOEt6CGTW/73nwHF+qSB3M
	 CPT3EXWUbYfgZ46bpPckEl0R3aRhW1YT3ronuvrKWdI94k5dX9qtKbHV05caxmstdnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526459;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9cuoAEDhygEGQXkTSmgTtBJoZt1k+/ZGVpjYZZ3Yo68=;
	b=ELecF7GJITXQRwnRElRAmEyd8fa6Prdu3eIFHvM9oO4U0TTIX9cg330VrQT2SHm0EeL3
	 Qc/PbP4yH+REXXdXPZ4YbrFIfoaGNzCQmwvXSmY08yv892rw/0FG6E28xLaaJ2SvmvuZ1
	 3kAGBQd+DOF6YRYmpAm2e2g4hUw2yKSgBYB9xm68QOywjkNIi0b2jTjxJwAwVM8y5O6MI
	 EUhVDURJMN8A0YTFjeOaKkszgZ+qQ8qN1464/bbTCeaQpYpVnWSQu844G5fN8ede426WK
	 Dex9pCA7NtwMWVOHkO/l/mqHwpGBz5eAWnHFqLxQBiuTqsM2szcBD+pneK/JQi9w6NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 960A1606A6BE
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 960A1606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id B04E0C935C; Fri, 18 Dec 2026 01:54:15 +0900 (JST)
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
Subject: [PATCH RFC net v14 10/15] net: add a sysctl to opt out of virtio net hdr checksum validation
Date: Fri, 18 Dec 2026 01:54:10 +0900
Message-ID: <20261217165415.20980-11-zakinko@snowrabbit.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: "Michael S. Tsirkin" <mst@redhat.com>

The ingress validation as implemented earlier in this
series is stricter than what it replaced: GSO
packets whose checksum metadata matches no transport header are
dropped, and non-GSO ones get their checksum completed in place.
Such packets used to pass with the metadata unvalidated,
and with no overhead.

I judge that this should not affect any deployments, but there is still
some risk that it does.  In case a deployment depends on them anyway,
provide a per-netns switch to get the old behavior back:

echo 0 > /proc/sys/net/core/virtio_net_hdr_validate

The default is validating.

Cc: Björn Töpel <bjorn@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
[showta: rebased; virtio_net_tnl_offsets_ok() is not subject to the
 knob, the tree checks the outer headers unconditionally; the netns is
 read under RCU, as not every caller is in an RCU section; the knob
 also covers the frames af_packet does not validate]
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 Documentation/admin-guide/sysctl/net.rst | 19 ++++++++
 include/linux/virtio_net.h               | 33 ++++++++++++-
 include/net/netns/core.h                 |  1 +
 net/core/dev.c                           |  7 +++
 net/core/net_namespace.c                 |  1 +
 net/core/sysctl_net_core.c               | 60 ++++++++++++++++++++++++
 6 files changed, 120 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/sysctl/net.rst b/Documentation/admin-guide/sysctl/net.rst
index fe43e8595958..22faaebfcf09 100644
--- a/Documentation/admin-guide/sysctl/net.rst
+++ b/Documentation/admin-guide/sysctl/net.rst
@@ -246,6 +246,25 @@ processes are dropped unless socket option SOF_TIMESTAMPING_OPT_TSONLY is set.
 Default: 1 (on)
 
 
+virtio_net_hdr_validate
+-----------------------
+
+When processing packets with a virtio net header (through tun, tap, a
+packet socket or a virtio network device) that request checksum offload
+(VIRTIO_NET_HDR_F_NEEDS_CSUM), validate the packet: complete the checksum
+in software, or drop the packet where the header does not match it.
+
+When disabled, the header is trusted not to corrupt the packet, and the
+checksum is offloaded to hardware (or not verified if it never reaches
+hardware). This is only safe if no protocol is processing the packets.
+
+The setting is per network namespace, but only writable by the host
+root: it is read-only in a network namespace owned by a user namespace
+other than the initial one, so root there cannot disable the validation.
+
+Default: 1 (on)
+
+
 wmem_default
 ------------
 
diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
index c77aaec34d29..f002c556004c 100644
--- a/include/linux/virtio_net.h
+++ b/include/linux/virtio_net.h
@@ -5,6 +5,7 @@
 #include <linux/if_vlan.h>
 #include <linux/ip.h>
 #include <linux/ipv6.h>
+#include <linux/jump_label.h>
 #include <linux/netdevice.h>
 #include <linux/seg6.h>
 #include <linux/udp.h>
@@ -89,6 +90,30 @@ static inline struct iphdr *virtio_net_ip4_parse(struct sk_buff *skb,
 	return (struct iphdr *)(skb->data + nhoff);
 }
 
+/* Defined in net/core/dev.c, enabled while any network namespace
+ * has net.core.virtio_net_hdr_validate set to 0.
+ */
+DECLARE_STATIC_KEY_FALSE(virtio_net_hdr_validate_disabled_key);
+
+static inline bool virtio_net_hdr_validate_disabled(struct sk_buff *skb)
+{
+	const struct net *net;
+	bool disabled;
+
+	if (!static_branch_unlikely(&virtio_net_hdr_validate_disabled_key))
+		return false;
+
+	/* Not every caller is in an RCU section, and the device can
+	 * change netns while tun_get_user() or packet_snd() run.
+	 */
+	rcu_read_lock();
+	net = dev_net_rcu(skb->dev);
+	disabled = !READ_ONCE(net->core.sysctl_virtio_net_hdr_validate);
+	rcu_read_unlock();
+
+	return disabled;
+}
+
 /* Where does the L3 header start, and what protocol is it?
  * With @has_eth, the frame starts with an Ethernet header, possibly
  * followed by VLAN tags. Otherwise the L3 header starts at the network
@@ -448,7 +473,12 @@ virtio_net_hdr_to_skb_checked(struct sk_buff *skb,
 		return ret;
 
 	old_protocol = skb->protocol;
+	/* Failsafe: a namespace opted out of the validation, trust the
+	 * checksum metadata as before.  Checked here, once per packet, and
+	 * in virtio_net_hdr_tnl_to_skb(); the helpers below do not.
+	 */
 	if (likely(skb->ip_summed != CHECKSUM_PARTIAL ||
+		   virtio_net_hdr_validate_disabled(skb) ||
 		   (can_validate &&
 		    virtio_net_csum_partial_ok(skb, has_eth, hdr->gso_type))))
 		return 0;
@@ -836,7 +866,8 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
 	inner_proto = inner_isv6 ? htons(ETH_P_IPV6) : htons(ETH_P_IP);
 
 	/* NEEDS_CSUM is set, so this is CHECKSUM_PARTIAL. */
-	if (unlikely(!virtio_net_csum_partial_ok_at_offset(skb, gso_inner_type,
+	if (unlikely(!virtio_net_hdr_validate_disabled(skb) &&
+		     !virtio_net_csum_partial_ok_at_offset(skb, gso_inner_type,
 							   inner_nh,
 							   inner_proto))) {
 		/* __virtio_net_hdr_to_skb set the transport header to
diff --git a/include/net/netns/core.h b/include/net/netns/core.h
index 9ef3d70e5e9c..02ce232fe9a9 100644
--- a/include/net/netns/core.h
+++ b/include/net/netns/core.h
@@ -18,6 +18,7 @@ struct netns_core {
 	u8	sysctl_txrehash;
 	u8	sysctl_tstamp_allow_data;
 	u8	sysctl_bypass_prot_mem;
+	u8	sysctl_virtio_net_hdr_validate;
 
 #ifdef CONFIG_PROC_FS
 	struct prot_inuse __percpu *prot_inuse;
diff --git a/net/core/dev.c b/net/core/dev.c
index d45658b90077..cbf013c35497 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -128,6 +128,7 @@
 #include <linux/if_vlan.h>
 #include <linux/ip.h>
 #include <net/ip.h>
+#include <linux/virtio_net.h>
 #include <net/mpls.h>
 #include <net/route.h>
 #include <linux/ipv6.h>
@@ -2429,6 +2430,12 @@ EXPORT_SYMBOL(tcf_sw_enabled_key);
 
 DEFINE_STATIC_KEY_FALSE(netstamp_needed_key);
 EXPORT_SYMBOL(netstamp_needed_key);
+
+/* Enabled while any network namespace has net.core.virtio_net_hdr_validate
+ * set to 0.
+ */
+DEFINE_STATIC_KEY_FALSE(virtio_net_hdr_validate_disabled_key);
+EXPORT_SYMBOL(virtio_net_hdr_validate_disabled_key);
 #ifdef CONFIG_JUMP_LABEL
 static atomic_t netstamp_needed_deferred;
 static atomic_t netstamp_wanted;
diff --git a/net/core/net_namespace.c b/net/core/net_namespace.c
index 217021eeab13..8c61892d94c6 100644
--- a/net/core/net_namespace.c
+++ b/net/core/net_namespace.c
@@ -401,6 +401,7 @@ static __net_init void preinit_net_sysctl(struct net *net)
 	net->core.sysctl_optmem_max = 128 * 1024;
 	net->core.sysctl_txrehash = SOCK_TXREHASH_ENABLED;
 	net->core.sysctl_tstamp_allow_data = 1;
+	net->core.sysctl_virtio_net_hdr_validate = 1;
 	net->core.sysctl_txq_reselection = msecs_to_jiffies(1000);
 }
 
diff --git a/net/core/sysctl_net_core.c b/net/core/sysctl_net_core.c
index 473c162736d6..fc4e0e9e865d 100644
--- a/net/core/sysctl_net_core.c
+++ b/net/core/sysctl_net_core.c
@@ -18,6 +18,8 @@
 #include <linux/slab.h>
 #include <linux/sched/isolation.h>
 #include <linux/hex.h>
+#include <linux/virtio_net.h>
+#include <linux/jump_label.h>
 
 #include <net/ip.h>
 #include <net/sock.h>
@@ -693,6 +695,43 @@ static struct ctl_table net_core_table[] = {
 	},
 };
 
+/* Protects changes to virtio_net_hdr_validate_disabled_key and each
+ * net->core.sysctl_virtio_net_hdr_validate.  The packet path reads
+ * the value without a lock.
+ */
+static DEFINE_MUTEX(virtio_net_hdr_validate_mutex);
+
+static int virtio_net_hdr_validate_sysctl(const struct ctl_table *table,
+					  int write, void *buffer,
+					  size_t *lenp, loff_t *ppos)
+{
+	u8 *value = table->data;
+	u8 old, new;
+	int ret;
+
+	/* Root in a user namespace must not be able to weaken the
+	 * validation for the network namespace it controls.
+	 */
+	if (write && !capable(CAP_NET_ADMIN))
+		return -EPERM;
+
+	mutex_lock(&virtio_net_hdr_validate_mutex);
+
+	old = READ_ONCE(*value);
+	ret = proc_dou8vec_minmax(table, write, buffer, lenp, ppos);
+	new = READ_ONCE(*value);
+	if (write && !ret && old != new) {
+		if (new)
+			static_branch_dec(&virtio_net_hdr_validate_disabled_key);
+		else
+			static_branch_inc(&virtio_net_hdr_validate_disabled_key);
+	}
+
+	mutex_unlock(&virtio_net_hdr_validate_mutex);
+
+	return ret;
+}
+
 static const struct ctl_table netns_core_table[] = {
 #if IS_ENABLED(CONFIG_RPS)
 	{
@@ -752,6 +791,15 @@ static const struct ctl_table netns_core_table[] = {
 		.extra1		= SYSCTL_ZERO,
 		.extra2		= SYSCTL_ONE
 	},
+	{
+		.procname	= "virtio_net_hdr_validate",
+		.data		= &init_net.core.sysctl_virtio_net_hdr_validate,
+		.maxlen		= sizeof(u8),
+		.mode		= 0644,
+		.proc_handler	= virtio_net_hdr_validate_sysctl,
+		.extra1		= SYSCTL_ZERO,
+		.extra2		= SYSCTL_ONE
+	},
 	/* sysctl_core_net_init() will set the values after this
 	 * to readonly in network namespaces
 	 */
@@ -816,6 +864,16 @@ static const struct ctl_table *netns_core_table_dup(struct net *net)
 		if (tbl[i].data == &sysctl_wmem_max)
 			break;
 
+		/* Only CAP_NET_ADMIN in the initial user namespace may
+		 * turn the validation off.  The write check in the handler
+		 * sees the writer, not the opener: a user namespace root
+		 * could open it and pass the fd on.  So it cannot be
+		 * opened for writing in a namespace that root owns.
+		 */
+		if (tbl[i].data == &init_net.core.sysctl_virtio_net_hdr_validate &&
+		    net->user_ns != &init_user_ns)
+			tbl[i].mode &= ~0222;
+
 		tbl[i].data += (char *)net - (char *)&init_net;
 	}
 	for (; i < table_size; ++i)
@@ -856,6 +914,8 @@ static __net_exit void sysctl_core_net_exit(struct net *net)
 	tbl = net->core.sysctl_hdr->ctl_table_arg;
 	unregister_net_sysctl_table(net->core.sysctl_hdr);
 	BUG_ON(tbl == netns_core_table);
+	if (!net->core.sysctl_virtio_net_hdr_validate)
+		static_branch_dec(&virtio_net_hdr_validate_disabled_key);
 #if IS_ENABLED(CONFIG_RPS)
 	kfree(net->core.rps_default_mask);
 #endif
-- 
2.54.0 (Apple Git-157)

