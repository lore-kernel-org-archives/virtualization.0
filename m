Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797905421;
	b=EdNkZMeUPXMvEBMKyhvR4m9He/fZRzbl6AsWnYVEsweXh625AQ3X7wkFEQ6oeeDf0qBR
	 Ac20Jm8UjqeVWqfiq9HMiv/V9hVJVufAOdVhA9qYRmWdXHYZPa3n8hky2neyIeHIr0Ymc
	 QrR1i/stIBcnp82A3hZbqvR0psP+KQtql7CZDcgiw6xChgWsbXdeIVm4njwUR+XO33Kmm
	 OQIfk32E1ewc/oyE2qJ4nJhNNc8dEMYF9Z1PPQjwYnVlYTok7JqqfwbOniw7p8bhk09Wm
	 vcwXRos3cFqLwZmnH9LBW45uOAuT+kmD9QpBQMWyqQVJJW2GNPrren3aAN5bcMv3DZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905421;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=h87ExuKLjt0dKdttzzk6KFQOabFioS06dOrZmtStxUY=;
	b=pDL2zQWa20y3O55Ij7T0o6Gyz2g5XvdMYRdrNQpZr7r592GbDaGladuDdtg/mS1S0aLG
	 Zy07XdjxDdIVLb4afGeZyzguCKrcyOhfHvpTzTVj1K1eyvlLhC5KPT/9iUwPJckNhBsNn
	 nnz8eY6EpdBTV/qiVVs/d7lQNinAA8jd+gV0YZEP9ZbQuXnwjdsrrKphCnnXkkPnkj5Ym
	 qD9dLDwUFbYovoqWpWSPdiubjWMyLISsw09BXnG3IPZEtwnZ0ZejWElMM18AagBbOr8h3
	 IfXY7r6xG6TtYgXjOjcaKSsNAm6P+rnSPuiYRXMg5UKwF1k3zR4N3i9zex5XZJi7qBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XSEjXohB;
	arc=none smtp.remote-ip=95.215.58.225
Received: from mta1.migadu.com (out-225.mta1.migadu.com [95.215.58.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1947A606A31A
	for <virtualization@lists.linux.dev>; Tue, 22 Dec 2026 02:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1947A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XSEjXohB
X-Envelope-To: virtualization@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=+YDtM9IJbv4Fhu+vuwex7A2rGOVaiUZe7NdcuNCExEk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797905418; v=1; x=1798510218;
 b=XSEjXohBMY15inUBuErVa8xUvvonOxX8vXO3FBInRE/00GtEj5jOHAMzraFrqM870g8EAqmd
 kVx7xMrB7sBmP9jDRFhuGLvqtEJwKFtsveB03p/VEr9u9M3dMlVFG8Qg+AMTigQGAU4EeHjme6b
 BLNfaW3nnwXPgKCbxpE6wqmU=
X-Envelope-To: virtualization@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id b8ba666ef7c90117;
	Tue, 22 Dec 2026 02:10:17 +0000
X-Mizu-Trace-ID: b8ba666ef7c90117
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 21 Dec 2026 21:10:10 -0500
Subject: [PATCH v2] vhost/net: drop the second grace period from
 vhost_net_release()
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-feat-vhost-net-release-gp-v2-1-b0a6a33e4d3e@linux.dev>
X-B4-Tracking: v=1; b=H4sIAALcKWsC/42NQQ6CMBBFr2Jm7ZhOUQKuvIdhUekUJiGFtLXBE
 O5u5QQu30v++xtEDsIR7qcNAmeJMvsC+nyCfjR+YBRbGLTSNWmt0LFJmMc5JvScMPDEJjIOC9K
 NGkevil1/hbJfAjtZj/azKzxKTHP4HFeZfvafaiYkNG2tWqvaprLNYxL/Xi+WM3T7vn8BSt5i0
 sIAAAA=
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Yaohan Li <shunsheng1218@gmail.com>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev, 
 netdev@vger.kernel.org, Jiaming Fan <fan.jiaming@hotmail.com>, 
 Janis Edvarts Lacis <janislacis06@gmail.com>, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

vhost_net_release() waits for an RCU grace period after putting the
sockets, so that vhost_zerocopy_complete() is done touching the
virtqueue before it is freed. vhost_net_open() initializes the device
with use_worker set and vhost_dev_cleanup() is called with sync set,
so vhost_workers_free() waits for a grace period of its own before
freeing the workers, and that one already comes after vhost_net_flush()
saw every zerocopy callback drop its ubufs reference.

Since commit 803b45f83129 ("vhost: synchronize worker freeing on
vhost-net teardown"), closing a vhost-net fd thus waits for two grace
periods back to back. An off-CPU profile of VM lifecycle syscalls on a
32-vCPU guest showed close() of /dev/vhost-net sleeping about 5 ms in
vhost_dev_cleanup() and another 8 ms in vhost_net_release(). A VMM
closes one such fd per queue pair, so tearing down a multiqueue NIC pays
this per queue.

Drop the synchronize_rcu() in vhost_net_release(). A callback that
can still be inside its RCU read-side section has already dropped
its ubufs reference, so it started before the grace period in
vhost_dev_cleanup() and has left the section when that returns. No
new callback can start, as the backends are already detached. Note
the dependency in vhost_workers_free(), so that its grace period is
not dropped or deferred without another way to wait for those
callbacks.

Closing owned vhost-net fds, with or without a tap backend, takes
(median of three rounds of twenty runs each, range of the round
medians in parentheses):

  fds  backend  before (ms)            after (ms)           change
    1  none      11.82 (11.75-11.83)     7.81 (7.78-7.83)    -33.9%
    1  tap       11.63 (11.63-11.69)     7.70 (7.68-8.60)    -33.8%
    8  tap      100.73 (99.75-100.79)   56.65 (56.51-57.91)  -43.8%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
Reviewed-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---
V1 -> V2:
- Say that vhost-net sets use_worker, which is what makes
  vhost_dev_cleanup() wait for a grace period (Yaohan Li)
- Note in vhost_workers_free() that vhost-net relies on its grace
  period (Jiaming Fan)
- Drop the Fixes tag, as this is an optimization, and cite
  803b45f83129 in the message instead (Janis Edvarts Lacis)

v1: https://lore.kernel.org/r/20261220-feat-vhost-net-release-gp-v1-1-a9609d0983d8@linux.dev
---
 drivers/vhost/net.c   | 7 +++++--
 drivers/vhost/vhost.c | 5 +++++
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 4b325e771645e..d14b944905186 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -1452,14 +1452,17 @@ static int vhost_net_release(struct inode *inode, struct file *f)
 	vhost_net_stop(n, &tx_sock, &rx_sock);
 	vhost_net_flush(n);
 	vhost_dev_stop(&n->dev);
+	/*
+	 * Rely on the grace period in here to also cover the zerocopy
+	 * callbacks that dropped the last ubufs references in
+	 * vhost_net_flush().
+	 */
 	vhost_dev_cleanup(&n->dev, true);
 	vhost_net_vq_reset(n);
 	if (tx_sock)
 		sockfd_put(tx_sock);
 	if (rx_sock)
 		sockfd_put(rx_sock);
-	/* Make sure no callbacks are outstanding */
-	synchronize_rcu();
 	/* We do an extra flush before freeing memory,
 	 * since jobs can re-queue themselves. */
 	vhost_net_flush(n);
diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 241a2e2a6e248..8b9dfae09432c 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -749,6 +749,11 @@ static void vhost_workers_free(struct vhost_dev *dev, bool sync)
 	 * then flush so any work they queued runs (clearing VHOST_WORK_QUEUED)
 	 * before the workers are freed.  Notably, that is the case for the
 	 * vsock RESET_OWNER path.
+	 *
+	 * vhost_net_release() also relies on this grace period to cover the
+	 * zerocopy callbacks that dropped their last ubufs reference in
+	 * vhost_net_flush(), so do not drop or defer it without another way
+	 * to wait for them.
 	 */
 	if (sync) {
 		synchronize_rcu();

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261220-feat-vhost-net-release-gp-1518f1b3efc4

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

