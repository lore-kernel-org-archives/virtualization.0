Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301924;
	b=mDuuD+YLF2o/B34rpP/lLgtzsL0ecusGZ27zufaUF3xeYwgaWQhQYCZfCw/YeIvGkMWK
	 hsTKN9lAT6EFR1Svs2MhjlGTpXcA8kHcEYz2JIFZEcGB1ue18huTbfJiGx35JTBqzxwtC
	 BzgnLTXM/kzu2JStHM7CPKg09eMV3fV2lrbLpn1Uculss0RWSeeiLuZptyx4VTXDq/xyi
	 d9Qkp3pDOADs0G7838FLgKLtZ+cW3BMd8f0f4mhWOslvXq8yY32GY9Kh1uxV3nO4Zt2wM
	 X1Jk/PsH0JVSjDZ9HFzdDSZNOemSc9vKgux+5yz4EYv3MXG/UN8+HgIdq45i/lmM3Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301924;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pKk1XVgmk9vIW0iTsEm53dtzUw8709IuvTBFyyMPX8U=;
	b=PXOLWMpe7Jxs+4m1Yc85Y8VvR9YWzshRgCzzxx3/3LutKcZRWGUx+u6I6M8gSN7ZSfY2
	 vjCc35Os+nGqGKt/pS2bvyOx/MnG8VkUrda3f9LfqHoA4xi0aN6tdmMh/1yKDxKHp+teH
	 Hd8pdIAxcMJv/yGpANXfsWrd7R8vJCbzZs41zf0zgyHFOV0Khzy7VaC+zsO/AK1y+/yBZ
	 qoA9r4ukNvwk+pIlwnviQrmAAIOrVYoeguLhPKYC13FJMvUlEJwSZvKiHyP7QZTM5iwPh
	 hWeFuw3ScV3a7sgoXjHNtnv5WuHWM6AWkCbnXjjxZMwNm7iuedpMzfIixDA18YkVPmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fvggTUFO;
	arc=none smtp.remote-ip=91.218.175.37
Received: from mta0.migadu.com (out-37.mta0.migadu.com [91.218.175.37])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF7D606A32C
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 12:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FF7D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fvggTUFO
X-Envelope-To: virtualization@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=B+cPR/2sVbD37kbRk83OR1MXOX5BdhhaSzQ5eN041lI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796301921; v=1; x=1796906721;
 b=fvggTUFOcvJfHRxKlv+T1zreu+wd7YU0QtNy1TCm2p/TnDklbrCkY/3a9g1R6yiArS810oWw
 YxJMMF73F7Pxm81OFs77pq/JWFO/UwmUsHikXROfIkz9nrz3iBWGMtZWwxIVHPZWiFWOcb3SxJd
 mEwQ6E2lLNBOLRJa2vDDbW1Q=
X-Envelope-To: virtualization@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 0a6a2adc80783ff9;
	Thu, 03 Dec 2026 12:45:20 +0000
X-Mizu-Trace-ID: 0a6a2adc80783ff9
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Mike Christie <michael.christie@oracle.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-mm@kvack.org,
	cuitao@kylinos.cn,
	cui.tao@linux.dev
Subject: [PATCH v4] vhost: account the per-device kernel allocations to memcg
Date: Thu,  3 Dec 2026 20:45:04 +0800
Message-ID: <20261203124505.2613641-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203120106.2607381-1-cui.tao@linux.dev>
References: <20261203120106.2607381-1-cui.tao@linux.dev>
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

From: Tao Cui <cuitao@kylinos.cn>

Everything except the worker struct is allocated with plain GFP:
the per-vq iovec and log arrays at VHOST_SET_OWNER, the memory table
at VHOST_SET_MEM_TABLE whose size follows the user supplied region
count, the pending message nodes, the vhost_net/vhost_vsock device
structs with their fallback to vmalloc, the vhost-scsi device struct
and its vq arrays at open, the per-vq tag bitmap and command pools
sized by max_cmds and inline_sg_cnt, the target array at
VHOST_SCSI_SET_ENDPOINT, the vhost-vdpa device struct and vq array,
the per-asid allocations, the mapping file, and the GET_CONFIG buffer
sized by config.len.  The worker has been accounted since the
vhost_task conversion.

A container that can open /dev/vhost-net, /dev/vhost-vsock,
/dev/vhost-scsi or /dev/vhost-vdpa, which device plugins hand out
with passthrough, holds roughly 150KB of resident kernel memory per
device after SET_OWNER, and a vhost-scsi device holds a few hundred
KB more once its per-vq command pools are built.  Charge the rest the
same way the worker already is.  Per-command allocations in the
request path, the per-entry IOTLB map nodes, and vhost_iotlb_alloc(),
which drivers/vdpa also calls, stay uncharged.

Acked-by: Michael S. Tsirkin <mst@redhat.com>
Acked-by: Bobby Eshleman <bobbyeshleman@meta.com>
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---
Changes in v4:
- rebased on vhost.git

Changes in v3:
- extend the accounting to the vhost-scsi and vhost-vdpa backends,
  whose allocations follow the same per-device pattern, per Stefano's
  review on v2
- rebased on next-20261202; the net/vsock/vhost.c hunks are identical
  to v2, carrying Michael's and Bobby's acks from the earlier versions
Link to v2: https://lore.kernel.org/r/20261120054517.526275-1-cui.tao@linux.dev

Changes in v2:
- rebased on next-20261118, where the vq->nheads allocation now uses
  kmalloc_objs(); the flag addition follows the new form.  No
  functional change.  Carries Michael's Acked-by from v1.
Link to v1: https://lore.kernel.org/r/20261106131829.3228926-4-cui.tao@linux.dev
---
 drivers/vhost/net.c   | 14 ++++++++------
 drivers/vhost/scsi.c  | 23 +++++++++++++----------
 drivers/vhost/vdpa.c  | 14 ++++++++------
 drivers/vhost/vhost.c | 16 ++++++++++------
 drivers/vhost/vsock.c |  5 +++--
 5 files changed, 42 insertions(+), 30 deletions(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 4b325e771645..79e3cb641891 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -249,7 +249,7 @@ vhost_net_ubuf_alloc(struct vhost_virtqueue *vq, bool zcopy)
 	/* No zero copy backend? Nothing to count. */
 	if (!zcopy)
 		return NULL;
-	ubufs = kmalloc_obj(*ubufs);
+	ubufs = kmalloc_obj(*ubufs, GFP_KERNEL_ACCOUNT);
 	if (!ubufs)
 		return ERR_PTR(-ENOMEM);
 	atomic_set(&ubufs->refcount, 1);
@@ -302,7 +302,8 @@ static int vhost_net_set_ubuf_info(struct vhost_net *n)
 		if (!zcopy)
 			continue;
 		n->vqs[i].ubuf_info =
-			kmalloc_objs(*n->vqs[i].ubuf_info, UIO_MAXIOV);
+			kmalloc_objs(*n->vqs[i].ubuf_info, UIO_MAXIOV,
+				     GFP_KERNEL_ACCOUNT);
 		if  (!n->vqs[i].ubuf_info)
 			goto err;
 	}
@@ -1344,17 +1345,18 @@ static int vhost_net_open(struct inode *inode, struct file *f)
 	struct xdp_buff *xdp;
 	int i;
 
-	n = kvmalloc_obj(*n, GFP_KERNEL | __GFP_RETRY_MAYFAIL);
+	n = kvmalloc_obj(*n, GFP_KERNEL | __GFP_RETRY_MAYFAIL |
+			 __GFP_ACCOUNT);
 	if (!n)
 		return -ENOMEM;
-	vqs = kmalloc_objs(*vqs, VHOST_NET_VQ_MAX);
+	vqs = kmalloc_objs(*vqs, VHOST_NET_VQ_MAX, GFP_KERNEL_ACCOUNT);
 	if (!vqs) {
 		kvfree(n);
 		return -ENOMEM;
 	}
 
 	queue = kmalloc_array(VHOST_NET_BATCH, sizeof(void *),
-			      GFP_KERNEL);
+			      GFP_KERNEL_ACCOUNT);
 	if (!queue) {
 		kfree(vqs);
 		kvfree(n);
@@ -1362,7 +1364,7 @@ static int vhost_net_open(struct inode *inode, struct file *f)
 	}
 	n->vqs[VHOST_NET_VQ_RX].rxq.queue = queue;
 
-	xdp = kmalloc_objs(*xdp, VHOST_NET_BATCH);
+	xdp = kmalloc_objs(*xdp, VHOST_NET_BATCH, GFP_KERNEL_ACCOUNT);
 	if (!xdp) {
 		kfree(vqs);
 		kvfree(n);
diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a7a7..ca1bbb95f4a5 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -2020,18 +2020,19 @@ static int vhost_scsi_setup_vq_cmds(struct vhost_virtqueue *vq, int max_cmds)
 	if (svq->scsi_cmds)
 		return 0;
 
-	if (sbitmap_init_node(&svq->scsi_tags, max_cmds, -1, GFP_KERNEL,
+	if (sbitmap_init_node(&svq->scsi_tags, max_cmds, -1, GFP_KERNEL_ACCOUNT,
 			      NUMA_NO_NODE, false, true))
 		return -ENOMEM;
 	svq->max_cmds = max_cmds;
 
-	svq->scsi_cmds = kzalloc_objs(*tv_cmd, max_cmds);
+	svq->scsi_cmds = kzalloc_objs(*tv_cmd, max_cmds, GFP_KERNEL_ACCOUNT);
 	if (!svq->scsi_cmds) {
 		sbitmap_free(&svq->scsi_tags);
 		return -ENOMEM;
 	}
 
-	svq->upages = kzalloc_objs(struct page *, VHOST_SCSI_PREALLOC_UPAGES);
+	svq->upages = kzalloc_objs(struct page *, VHOST_SCSI_PREALLOC_UPAGES,
+				   GFP_KERNEL_ACCOUNT);
 	if (!svq->upages)
 		goto out;
 
@@ -2040,7 +2041,8 @@ static int vhost_scsi_setup_vq_cmds(struct vhost_virtqueue *vq, int max_cmds)
 
 		if (vs->inline_sg_cnt) {
 			tv_cmd->sgl = kzalloc_objs(struct scatterlist,
-						   vs->inline_sg_cnt);
+						   vs->inline_sg_cnt,
+						   GFP_KERNEL_ACCOUNT);
 			if (!tv_cmd->sgl) {
 				pr_err("Unable to allocate tv_cmd->sgl\n");
 				goto out;
@@ -2050,7 +2052,8 @@ static int vhost_scsi_setup_vq_cmds(struct vhost_virtqueue *vq, int max_cmds)
 		if (vhost_has_feature(vq, VIRTIO_SCSI_F_T10_PI) &&
 		    vs->inline_sg_cnt) {
 			tv_cmd->prot_sgl = kzalloc_objs(struct scatterlist,
-							vs->inline_sg_cnt);
+							vs->inline_sg_cnt,
+							GFP_KERNEL_ACCOUNT);
 			if (!tv_cmd->prot_sgl) {
 				pr_err("Unable to allocate tv_cmd->prot_sgl\n");
 				goto out;
@@ -2101,7 +2104,7 @@ vhost_scsi_set_endpoint(struct vhost_scsi *vs,
 	}
 
 	len = sizeof(vs_tpg[0]) * VHOST_SCSI_MAX_TARGET;
-	vs_tpg = kzalloc(len, GFP_KERNEL);
+	vs_tpg = kzalloc(len, GFP_KERNEL_ACCOUNT);
 	if (!vs_tpg) {
 		ret = -ENOMEM;
 		goto out;
@@ -2380,7 +2383,7 @@ static int vhost_scsi_open(struct inode *inode, struct file *f)
 	struct vhost_virtqueue **vqs;
 	int r = -ENOMEM, i, nvqs;
 
-	vs = kvzalloc_obj(*vs);
+	vs = kvzalloc_obj(*vs, GFP_KERNEL_ACCOUNT);
 	if (!vs)
 		goto err_vs;
 	vs->inline_sg_cnt = vhost_scsi_inline_sg_cnt;
@@ -2389,15 +2392,15 @@ static int vhost_scsi_open(struct inode *inode, struct file *f)
 	nvqs += VHOST_SCSI_VQ_IO;
 
 	vs->old_inflight = kmalloc_objs(*vs->old_inflight, nvqs,
-					GFP_KERNEL | __GFP_ZERO);
+					GFP_KERNEL_ACCOUNT | __GFP_ZERO);
 	if (!vs->old_inflight)
 		goto err_inflight;
 
-	vs->vqs = kvzalloc_objs(*vs->vqs, nvqs);
+	vs->vqs = kvzalloc_objs(*vs->vqs, nvqs, GFP_KERNEL_ACCOUNT);
 	if (!vs->vqs)
 		goto err_vqs;
 
-	vqs = kmalloc_objs(*vqs, nvqs);
+	vqs = kmalloc_objs(*vqs, nvqs, GFP_KERNEL_ACCOUNT);
 	if (!vqs)
 		goto err_local_vqs;
 
diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
index ac67e7eef7b1..9f2f98f8374f 100644
--- a/drivers/vhost/vdpa.c
+++ b/drivers/vhost/vdpa.c
@@ -120,7 +120,7 @@ static struct vhost_vdpa_as *vhost_vdpa_alloc_as(struct vhost_vdpa *v, u32 asid)
 	if (max_iotlb_entries <= 0)
 		return NULL;
 
-	as = kmalloc_obj(*as);
+	as = kmalloc_obj(*as, GFP_KERNEL_ACCOUNT);
 	if (!as)
 		return NULL;
 
@@ -385,7 +385,7 @@ static long vhost_vdpa_get_config(struct vhost_vdpa *v,
 		return -EFAULT;
 	if (vhost_vdpa_config_validate(v, &config))
 		return -EINVAL;
-	buf = kvzalloc(config.len, GFP_KERNEL);
+	buf = kvzalloc(config.len, GFP_KERNEL_ACCOUNT);
 	if (!buf)
 		return -ENOMEM;
 
@@ -1162,7 +1162,7 @@ static int vhost_vdpa_va_map(struct vhost_vdpa *v,
 			!(vma->vm_flags & (VM_IO | VM_PFNMAP))))
 			goto next;
 
-		map_file = kzalloc_obj(*map_file);
+		map_file = kzalloc_obj(*map_file, GFP_KERNEL_ACCOUNT);
 		if (!map_file) {
 			ret = -ENOMEM;
 			break;
@@ -1524,7 +1524,7 @@ static int vhost_vdpa_open(struct inode *inode, struct file *filep)
 	if (r)
 		goto err;
 
-	vqs = kmalloc_objs(*vqs, nvqs);
+	vqs = kmalloc_objs(*vqs, nvqs, GFP_KERNEL_ACCOUNT);
 	if (!vqs) {
 		r = -ENOMEM;
 		goto err;
@@ -1691,7 +1691,8 @@ static int vhost_vdpa_probe(struct vdpa_device *vdpa)
 	    (vdpa->ngroups > 1 || vdpa->nas > 1))
 		return -EOPNOTSUPP;
 
-	v = kzalloc_obj(*v, GFP_KERNEL | __GFP_RETRY_MAYFAIL);
+	v = kzalloc_obj(*v, GFP_KERNEL | __GFP_RETRY_MAYFAIL |
+			__GFP_ACCOUNT);
 	if (!v)
 		return -ENOMEM;
 
@@ -1713,7 +1714,8 @@ static int vhost_vdpa_probe(struct vdpa_device *vdpa)
 	v->dev.release = vhost_vdpa_release_dev;
 	v->dev.parent = &vdpa->dev;
 	v->dev.devt = MKDEV(MAJOR(vhost_vdpa_major), minor);
-	v->vqs = kmalloc_objs(struct vhost_virtqueue, v->nvqs);
+	v->vqs = kmalloc_objs(struct vhost_virtqueue, v->nvqs,
+			      GFP_KERNEL_ACCOUNT);
 	if (!v->vqs) {
 		r = -ENOMEM;
 		goto err;
diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index a00151932e4e..662db163d4a9 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -526,11 +526,14 @@ static long vhost_dev_alloc_iovecs(struct vhost_dev *dev)
 
 	for (i = 0; i < dev->nvqs; ++i) {
 		vq = dev->vqs[i];
-		vq->indirect = kmalloc_objs(*vq->indirect, UIO_MAXIOV);
-		vq->log = kmalloc_objs(*vq->log, dev->iov_limit);
-		vq->heads = kmalloc_objs(*vq->heads, dev->iov_limit);
+		vq->indirect = kmalloc_objs(*vq->indirect, UIO_MAXIOV,
+					    GFP_KERNEL_ACCOUNT);
+		vq->log = kmalloc_objs(*vq->log, dev->iov_limit,
+				       GFP_KERNEL_ACCOUNT);
+		vq->heads = kmalloc_objs(*vq->heads, dev->iov_limit,
+					 GFP_KERNEL_ACCOUNT);
 		vq->nheads = kmalloc_array(dev->iov_limit, sizeof(*vq->nheads),
-					   GFP_KERNEL);
+					   GFP_KERNEL_ACCOUNT);
 		if (!vq->indirect || !vq->log || !vq->heads || !vq->nheads)
 			goto err_nomem;
 	}
@@ -2053,7 +2056,8 @@ static long vhost_set_memory(struct vhost_dev *d, struct vhost_memory __user *m)
 		return -E2BIG;
 	if (max_iotlb_entries <= 0)
 		return -EINVAL;
-	newmem = kvzalloc_flex(*newmem, regions, mem.nregions);
+	newmem = kvzalloc_flex(*newmem, regions, mem.nregions,
+			       GFP_KERNEL_ACCOUNT);
 	if (!newmem)
 		return -ENOMEM;
 
@@ -3424,7 +3428,7 @@ EXPORT_SYMBOL_GPL(vhost_disable_notify);
 struct vhost_msg_node *vhost_new_msg(struct vhost_virtqueue *vq, int type)
 {
 	/* Make sure all padding within the structure is initialized. */
-	struct vhost_msg_node *node = kzalloc_obj(*node);
+	struct vhost_msg_node *node = kzalloc_obj(*node, GFP_KERNEL_ACCOUNT);
 	if (!node)
 		return NULL;
 
diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
index 0cb87971d749..600daeb05e7b 100644
--- a/drivers/vhost/vsock.c
+++ b/drivers/vhost/vsock.c
@@ -721,11 +721,12 @@ static int vhost_vsock_dev_open(struct inode *inode, struct file *file)
 	/* This struct is large and allocation could fail, fall back to vmalloc
 	 * if there is no other way.
 	 */
-	vsock = kvmalloc_obj(*vsock, GFP_KERNEL | __GFP_RETRY_MAYFAIL);
+	vsock = kvmalloc_obj(*vsock, GFP_KERNEL | __GFP_RETRY_MAYFAIL |
+			     __GFP_ACCOUNT);
 	if (!vsock)
 		return -ENOMEM;
 
-	vqs = kmalloc_objs(*vqs, ARRAY_SIZE(vsock->vqs));
+	vqs = kmalloc_objs(*vqs, ARRAY_SIZE(vsock->vqs), GFP_KERNEL_ACCOUNT);
 	if (!vqs) {
 		ret = -ENOMEM;
 		goto out;
