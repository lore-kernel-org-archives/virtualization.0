Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851689;
	b=InykMT8m2w7pUJxImr4cDRdEHFJroVfE+mcxdmwgcHpNYkJv57JsUPNzp0dZY7kF26Fz
	 kpp6KKKM487pfPEdAdarotqb1kgjbAd3wHjGYbVLBG5IycTh3IJ1vZlCei5cHe9WaAPQO
	 46UjR3tfotYzFcbmCnxzCJ/NXsDKk3YbkiDkeeQb/XuwR0dtDMbqH8Rj/HOIq1/oiKJbd
	 kMz1jNNxhgU1gFc7Ng8GV7G7BzRg69bvlr5gXh8FVD58r3sjktbPvnFs+xoBsnGut6oNi
	 iSkcNosfOM9GZB3f8yXS25bufJsDh+UUe9lFpmEDm/KYUJ40b1AqKN5MRvOMhCnsZng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851689;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3megvBqZF/WK6NEqMZXo+jQsI1yPKUWsdi097YSBGX0=;
	b=ZtDwH9QEAMT/FOu/KO8W4HblLrt0MUHozDm/vRVjrjUZgLvsDXkqnyLpdPoLXRAXewtd
	 /IHYQof+ETtHTvYDbTnGySMfBjD+9KINbxculoWnc2rVq7EwEjI3DAFQHPiVYft6ValPE
	 J8fPsiPQriqdTizj8mHxJ1TXyKwuy1xkjzPZp3wspaMuZJeBaOHCLUANlyAa5FlO3kUx2
	 J+f3E+HfGwJUygDlkBOf8vzkHfySSe1lEAyHU72ZgLUYWmaSLmJFelBOg7t9M/CCTc2bA
	 kgXb9XUeNyo/OSyiSyQiuTLJhRhPRa8kHQI9p0FsKHlWYPSz7N46C1nld6R5hFWWN+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=IPtNrmrq;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 379A6606A332
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 11:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 379A6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=IPtNrmrq
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 94671C9336; Mon, 21 Dec 2026 20:14:40 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797851680;
	bh=VXa/SsmD0yPM9soEgq8B1ootjWxQSDrYPpVJVPYJBKU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=IPtNrmrqs4Dea0CnPJ19ig8LQhkwGK2ZvsMuWxUL1LO+OXvjuuQce9Wx7rLn3shjL
	 RLo6e4fsdJFyAuuUo/rpJ04JWZAX8sC407ukRgWLOJhjomUb0kCgXaRF1UWtThxsbq
	 HvgWPkXddz9IX2rRxvqxN3H1+NbysNrV45FR7PcremV/g1IhcFlXUK5V/wyxP77F+u
	 B9GGwqbbQYOO85ewNmtCekhMJ1oZKwGzSBIZYoVPnAtuf0nb+P8cUeVMVKFJ7stcaN
	 P5KyI0ku5uyZ6e0Izy/Rz7vUCIGvGzVINusm+pFu5iEEQTx7puVeuGnBPe2qquIYZA
	 OyK8XhC2dOODA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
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
Subject: Re: [PATCH RFC net v13 00/10] more virtio-net csum hardening
Date: Mon, 21 Dec 2026 20:14:20 +0900
Message-ID: <20261221.rfcv13-reply-mst.zakinko@snowrabbit.org>
In-Reply-To: <20261209124715-mutt-send-email-mst@kernel.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
	<20261209124715-mutt-send-email-mst@kernel.org>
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

On Wed, Dec 09, 2026 at 12:48:07PM -0500, Michael S. Tsirkin wrote:
> > The second open issue, completing the checksum at input under nf/BPF
> > programs that rely on CHECKSUM_PARTIAL, is still open, hence the RFC.
>
> So we can alleviate this a bit by detecting that someone is
> looking at the packet and only doing all of these tricks then?

Thank you, I tried it to see what it takes and what it gives.

Most of what can look at a packet between the tap and the wire already
has a static key: ingress_needed_key, egress_needed_key and
tcx_needed_key for the tc and tcx hooks, tcf_sw_enabled_key for
classifiers that run in software, generic_xdp_needed_key. Netfilter
has one key per family and hook, nf_hooks_needed[][], so I added a
counter that nf_static_key_inc() and nf_static_key_dec() move along
with those, for any family and hook. Open vSwitch has no key either,
so a datapath moves the same counter when it is created and destroyed.
One helper in net/core/dev.c says whether any of these is on. As all
of them do, it answers for the whole host and not for a namespace or a
device, and I think it has to: a packet from a tap can be forwarded
into any namespace and out of any device.

The sysctl of patch 7 was the natural place for it. I gave it a third
value: 0 never validates, 1 always, as now, and 2 only while the helper
says someone can look. It is consulted where the sysctl already is,
once per CHECKSUM_PARTIAL packet. The default is still 1.

With 2 and nothing attached, a packet whose csum_start matches no
transport header goes through as it does without the series, and a GSO
packet with csum_start 4 bytes off is accepted. After "nft add chain
inet t c { type filter hook forward priority 0; }" the first has its
checksum completed and the second gets EINVAL; after the table is
deleted both go through again. A clsact qdisc on some other device,
an nft chain in another network namespace, and an Open vSwitch datapath
switch it on in the same way.

What I measured does not make a strong case for it, though.

The check itself is cheap. Writing the same IPv4/TCP frame with
NEEDS_CSUM into a tap, in an arm64 VM, the median over 31 rounds is 271
ns per frame with 1, 266 ns with 0 and 267 ns with 2 and nothing
attached; with the nft chain it is 266, 263 and 269. A frame without
NEEDS_CSUM, which is not checked with any of the three, takes 273 ns
with nothing attached. So the check is some 4 ns, about 2% of a write,
and the measurement does not resolve much less than that.

And it does not help the program named in the open issue, because that
program is itself someone looking. I bridged two taps and put a tc
pedit on the egress of the second that sets one payload byte and has no
csum action. A TCP packet written with NEEDS_CSUM leaves with a correct
checksum on the base and with the series. So does a VXLAN packet on
4789 with a partial inner checksum, since patch 10. The same packet on
8472, or behind GUE, is not followed: with v13 its checksum is
completed at ingress, the byte is edited afterwards, and it leaves with
a wrong TCP checksum. Value 2 does not change that, as the clsact
qdisc the pedit sits on is what turns the validation on. Without the
pedit, value 2 does leave that packet alone.

So it would restore the old behaviour, and the old cost, on hosts that
have no netfilter, tc or XDP anywhere, and nowhere else.

It also leaves things uncovered, and the list is open-ended, which is
what worries me most: a hook attached while a packet is queued behind
ingress sees that packet unvalidated; a native XDP program on the
device, LWT BPF programs and xfrm policies have no key; and anything
that takes packets through an rx_handler would have to register
itself.

For the pedit case itself v14 has something else, a patch of its own.
The checksum is still completed at ingress, and an skb extension notes
where it was stored, what was stored and what the field held before.
Where the packet leaves the stack the sum is taken again from the
note, and the checksum is stored anew if something wrote to the packet
in between. With that the 8472 and GUE packets above leave with a
right TCP checksum, and with the patch below on top, with value 2 as
well. It has costs of its own, which are in the v14 cover letter: what
a hook saw can differ from what leaves once something behind the hook
edits the packet, it takes the last skb extension id, and it does not
reach an edit behind a veth pair or a packet delivered to the host
itself.

I have not put the third value into v14. It is below as a patch on top
of v14, so that it can be looked at. If it is what you had in mind, I
can add it to the next round.

Showta

-- >8 --
Subject: [PATCH] net: virtio_net_hdr_validate=2, validate only while packets
 are observed

A sketch of what Michael suggested on v13: do the validation, and the
software checksum that follows a mismatch, only while something that
can look at a packet between ingress and egress is attached.

The stack has static keys for most of these already: the ingress,
egress and tcx hooks, classifiers that run in software, generic XDP.
net_skb_observed() is true while any of them is on, or while a counter
is that netfilter bumps for every hook it registers, of any family, and
openvswitch for every datapath.  All of this is for the whole host: a
packet that enters through a tap can be forwarded into any network
namespace and out of any device.

The sysctl gets a third value for it.  With 2 the answer is taken once
per CHECKSUM_PARTIAL packet, where the sysctl is consulted already.
The default stays 1.

Not covered: a hook attached while a packet is queued behind ingress, a
native XDP program, LWT BPF programs, xfrm policies, packet sockets.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 Documentation/admin-guide/sysctl/net.rst |  4 +++
 include/linux/netdevice.h                | 11 ++++++
 include/linux/virtio_net.h               | 18 +++++++---
 net/core/dev.c                           | 44 +++++++++++++++++++++++-
 net/core/sysctl_net_core.c               | 12 ++++---
 net/netfilter/core.c                     |  2 ++
 net/openvswitch/datapath.c               |  2 ++
 7 files changed, 84 insertions(+), 9 deletions(-)

diff --git a/Documentation/admin-guide/sysctl/net.rst b/Documentation/admin-guide/sysctl/net.rst
index 22faaebfcf09..5e99f6550630 100644
--- a/Documentation/admin-guide/sysctl/net.rst
+++ b/Documentation/admin-guide/sysctl/net.rst
@@ -258,6 +258,10 @@ When disabled, the header is trusted not to corrupt the packet, and the
 checksum is offloaded to hardware (or not verified if it never reaches
 hardware). This is only safe if no protocol is processing the packets.
 
+With 2, the packet is validated only while something that can look at
+packets is attached anywhere on the host: a netfilter hook, a tc or tcx
+classifier, generic XDP or an openvswitch datapath.
+
 The setting is per network namespace, but only writable by the host
 root: it is read-only in a network namespace owned by a user namespace
 other than the initial one, so root there cannot disable the validation.
diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 171ea992ad63..16368fa70548 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -3595,6 +3595,17 @@ static inline bool dev_validate_header(const struct net_device *dev,
 	return false;
 }
 
+/* Is anything attached that can look at a packet between the point
+ * where it enters the stack and the point where it leaves: a netfilter
+ * hook, a tc or tcx classifier, generic XDP, or a datapath that
+ * registered itself with net_skb_observer_inc()?  The answer is for the
+ * whole host, not for one network namespace or device, as a packet
+ * can go on to any of them.
+ */
+bool net_skb_observed(void);
+void net_skb_observer_inc(void);
+void net_skb_observer_dec(void);
+
 static inline bool dev_has_header(const struct net_device *dev)
 {
 	return dev->header_ops && dev->header_ops->create;
diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
index 18bbff300354..d968d801f12a 100644
--- a/include/linux/virtio_net.h
+++ b/include/linux/virtio_net.h
@@ -95,15 +95,23 @@ static inline struct iphdr *virtio_net_ip4_parse(struct sk_buff *skb,
 	return (struct iphdr *)(skb->data + nhoff);
 }
 
+/* Values of net.core.virtio_net_hdr_validate. */
+enum {
+	VIRTIO_NET_HDR_VALIDATE_OFF,
+	VIRTIO_NET_HDR_VALIDATE_ON,
+	/* Only while something that can look at packets is attached. */
+	VIRTIO_NET_HDR_VALIDATE_AUTO,
+};
+
 /* Defined in net/core/dev.c, enabled while any network namespace
- * has net.core.virtio_net_hdr_validate set to 0.
+ * has net.core.virtio_net_hdr_validate set to something other than 1.
  */
 DECLARE_STATIC_KEY_FALSE(virtio_net_hdr_validate_disabled_key);
 
 static inline bool virtio_net_hdr_validate_disabled(struct sk_buff *skb)
 {
 	const struct net *net;
-	bool disabled;
+	u8 mode;
 
 	if (!static_branch_unlikely(&virtio_net_hdr_validate_disabled_key))
 		return false;
@@ -113,10 +121,12 @@ static inline bool virtio_net_hdr_validate_disabled(struct sk_buff *skb)
 	 */
 	rcu_read_lock();
 	net = dev_net_rcu(skb->dev);
-	disabled = !READ_ONCE(net->core.sysctl_virtio_net_hdr_validate);
+	mode = READ_ONCE(net->core.sysctl_virtio_net_hdr_validate);
 	rcu_read_unlock();
 
-	return disabled;
+	if (mode == VIRTIO_NET_HDR_VALIDATE_AUTO)
+		return !net_skb_observed();
+	return mode == VIRTIO_NET_HDR_VALIDATE_OFF;
 }
 
 /* nsh_gso_segment() gives up once the GSO recursion count passes
diff --git a/net/core/dev.c b/net/core/dev.c
index ff2ac808ba75..e0ffea3549db 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -2432,7 +2432,7 @@ DEFINE_STATIC_KEY_FALSE(netstamp_needed_key);
 EXPORT_SYMBOL(netstamp_needed_key);
 
 /* Enabled while any network namespace has net.core.virtio_net_hdr_validate
- * set to 0.
+ * set to something other than 1.
  */
 DEFINE_STATIC_KEY_FALSE(virtio_net_hdr_validate_disabled_key);
 EXPORT_SYMBOL(virtio_net_hdr_validate_disabled_key);
@@ -6019,6 +6019,48 @@ void generic_xdp_tx(struct sk_buff *skb, const struct bpf_prog *xdp_prog)
 
 static DEFINE_STATIC_KEY_FALSE(generic_xdp_needed_key);
 
+/* Observers that have no static key of their own here: netfilter
+ * hooks of any family, the openvswitch datapath.
+ */
+static DEFINE_STATIC_KEY_FALSE(net_skb_observers_key);
+
+void net_skb_observer_inc(void)
+{
+	static_branch_inc(&net_skb_observers_key);
+}
+EXPORT_SYMBOL_GPL(net_skb_observer_inc);
+
+void net_skb_observer_dec(void)
+{
+	static_branch_dec(&net_skb_observers_key);
+}
+EXPORT_SYMBOL_GPL(net_skb_observer_dec);
+
+bool net_skb_observed(void)
+{
+#ifdef CONFIG_NET_INGRESS
+	if (static_branch_unlikely(&ingress_needed_key))
+		return true;
+#endif
+#ifdef CONFIG_NET_EGRESS
+	if (static_branch_unlikely(&egress_needed_key))
+		return true;
+#endif
+#ifdef CONFIG_NET_XGRESS
+	if (static_branch_unlikely(&tcx_needed_key))
+		return true;
+#endif
+#ifdef CONFIG_NET_CLS_ACT
+	/* Classifiers on a qdisc that is not clsact or ingress. */
+	if (static_branch_unlikely(&tcf_sw_enabled_key))
+		return true;
+#endif
+	if (static_branch_unlikely(&generic_xdp_needed_key))
+		return true;
+	return static_branch_unlikely(&net_skb_observers_key);
+}
+EXPORT_SYMBOL_GPL(net_skb_observed);
+
 int do_xdp_generic(const struct bpf_prog *xdp_prog, struct sk_buff **pskb)
 {
 	struct bpf_net_context __bpf_net_ctx, *bpf_net_ctx;
diff --git a/net/core/sysctl_net_core.c b/net/core/sysctl_net_core.c
index fc4e0e9e865d..74537ac9f871 100644
--- a/net/core/sysctl_net_core.c
+++ b/net/core/sysctl_net_core.c
@@ -706,6 +706,7 @@ static int virtio_net_hdr_validate_sysctl(const struct ctl_table *table,
 					  size_t *lenp, loff_t *ppos)
 {
 	u8 *value = table->data;
+	bool was_on, is_on;
 	u8 old, new;
 	int ret;
 
@@ -720,8 +721,10 @@ static int virtio_net_hdr_validate_sysctl(const struct ctl_table *table,
 	old = READ_ONCE(*value);
 	ret = proc_dou8vec_minmax(table, write, buffer, lenp, ppos);
 	new = READ_ONCE(*value);
-	if (write && !ret && old != new) {
-		if (new)
+	was_on = old == VIRTIO_NET_HDR_VALIDATE_ON;
+	is_on = new == VIRTIO_NET_HDR_VALIDATE_ON;
+	if (write && !ret && was_on != is_on) {
+		if (is_on)
 			static_branch_dec(&virtio_net_hdr_validate_disabled_key);
 		else
 			static_branch_inc(&virtio_net_hdr_validate_disabled_key);
@@ -798,7 +801,7 @@ static const struct ctl_table netns_core_table[] = {
 		.mode		= 0644,
 		.proc_handler	= virtio_net_hdr_validate_sysctl,
 		.extra1		= SYSCTL_ZERO,
-		.extra2		= SYSCTL_ONE
+		.extra2		= SYSCTL_TWO
 	},
 	/* sysctl_core_net_init() will set the values after this
 	 * to readonly in network namespaces
@@ -914,7 +917,8 @@ static __net_exit void sysctl_core_net_exit(struct net *net)
 	tbl = net->core.sysctl_hdr->ctl_table_arg;
 	unregister_net_sysctl_table(net->core.sysctl_hdr);
 	BUG_ON(tbl == netns_core_table);
-	if (!net->core.sysctl_virtio_net_hdr_validate)
+	if (net->core.sysctl_virtio_net_hdr_validate !=
+	    VIRTIO_NET_HDR_VALIDATE_ON)
 		static_branch_dec(&virtio_net_hdr_validate_disabled_key);
 #if IS_ENABLED(CONFIG_RPS)
 	kfree(net->core.rps_default_mask);
diff --git a/net/netfilter/core.c b/net/netfilter/core.c
index 44c856c1e621..cd327dd0f9f0 100644
--- a/net/netfilter/core.c
+++ b/net/netfilter/core.c
@@ -358,6 +358,7 @@ static inline bool __maybe_unused nf_egress_hook(const struct nf_hook_ops *reg,
 
 static void nf_static_key_inc(const struct nf_hook_ops *reg, int pf)
 {
+	net_skb_observer_inc();
 #ifdef CONFIG_JUMP_LABEL
 	int hooknum;
 
@@ -373,6 +374,7 @@ static void nf_static_key_inc(const struct nf_hook_ops *reg, int pf)
 
 static void nf_static_key_dec(const struct nf_hook_ops *reg, int pf)
 {
+	net_skb_observer_dec();
 #ifdef CONFIG_JUMP_LABEL
 	int hooknum;
 
diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
index b2a0b09fd4a5..c71e9b0807e8 100644
--- a/net/openvswitch/datapath.c
+++ b/net/openvswitch/datapath.c
@@ -1926,6 +1926,7 @@ static int ovs_dp_cmd_new(struct sk_buff *skb, struct genl_info *info)
 
 	ovs_net = net_generic(ovs_dp_get_net(dp), ovs_net_id);
 	list_add_tail_rcu(&dp->list_node, &ovs_net->dps);
+	net_skb_observer_inc();
 
 	ovs_unlock();
 
@@ -1974,6 +1975,7 @@ static void __dp_destroy(struct datapath *dp)
 	}
 
 	list_del_rcu(&dp->list_node);
+	net_skb_observer_dec();
 
 	/* OVSP_LOCAL is datapath internal port. We need to make sure that
 	 * all ports in datapath are destroyed first before freeing datapath.
