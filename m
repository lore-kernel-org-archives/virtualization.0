Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267539;
	b=OUrq5+JwCFo/1UTimLnuJoQmGOiqFM0qYzifIrkRMPnjKKAvRhFX5N2pIEJjAV5SSlDu
	 fXMzvku4c1Tzjef5P0QlGmHFBUKhCiNcILOHWHB40RCPvMp6IMtZGjPaTtWe2eaOkmQjs
	 9DffChiAH2VfbrWeeQfEQM4AzRUaHI4IOGebEGXyp+9R7ByhY31OCQKvFevIlIwCfs+lK
	 JcGJXhk1hnvAlf8NK22IfqQYmj2EqThFj2xsmeMPV7yCskwD/lL6YnehcG1kAz8Tbtc01
	 FWiL8XVW3jYqAsKgjHVIvdrYKVJVFO54PyyPb8KOKQ7llMnG0cShAQBh/8pMGkqdvng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267539;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PUY/D2o28uaOH+ROYru2YAvvNhkf+nj+x4PVcEVhMhg=;
	b=sxbnou5veAktV5kLYucArYWZShmUrDtMvxfOYlj75mgu4UdlAccxGXpYRkyF/no0fMfs
	 gy0hBU53TGDm4HCnEBsk1djuumfyQ2II/wbPFPf4m4X+HkAf0UtL7oy4ig1owbM5MJ71v
	 6/o0vkYcXViEYkm8kDJgOcUGpZ6ZD6WFE1Yng16uqi+7SuWnIeTYmhtsBlTYxPBWvi4u2
	 bfT3FyMmk6B2ZItNif4dRzTMJ1fHwjDrbN6grUq0AIkQZJyJGmMRkeDXGMJhvTmTbHowA
	 b5PAQGoV3wTjv0nM4HBNUV02CQlw1yk10w2fWdWhpCD7GCfRKTmSLUkZTd12eI13TLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=wCT1UxPd;
	arc=none smtp.remote-ip=51.250.60.165
Received: from forward105d.mail.yandex.net (forward105d.mail.yandex.net [51.250.60.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 004C9606A329
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 16:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 004C9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=wCT1UxPd
Received: from mail-nwsmtp-smtp-production-main-84 (mail-nwsmtp-smtp-production-main-84.yp-c.yandex.net)
	by forward105d.mail.yandex.net (postfix) with ESMTPS id 8D91A100077;
	Mon, 14 Dec 2026 19:58:46 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-84 with ESMTPSA id iwa3nc6Xo4Y0-KzUc8ui0;
	Mon, 14 Dec 2026 19:58:46 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797267526; bh=PUY/D2o28uaOH+ROYru2YAvvNhkf+nj+x4PVcEVhMhg=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=wCT1UxPdWC1UauVXvg1zELTVuMXSEbp26hW9ipoGwzJ/o5TB7h2peHrpPGM0Aau6M
	 +o2pJgYIcOT7U5JxjaJc5u+9z4ltgiB4MT+QBaJowX16FDJt4y9ePFYX+ci71jQch0
	 ICqgE/qlx6Twul8dBdBfRkn40Vbu0F58Pq246ThY=
Authentication-Results: mail-nwsmtp-smtp-production-main-84; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: virtualization@lists.linux.dev,
	Dmitry Antipov <dmantipov@yandex.ru>
Subject: [PATCH] vdpa: miscellaneous spelling fixes
Date: Mon, 14 Dec 2026 19:57:59 +0300
Message-ID: <20261214165759.1734488-1-dmantipov@yandex.ru>
X-Mailer: git-send-email 2.56.1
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

Correct spelling here and there as suggested by codespell.

Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
 drivers/vdpa/alibaba/eni_vdpa.c      | 2 +-
 drivers/vdpa/ifcvf/ifcvf_base.h      | 2 +-
 drivers/vdpa/ifcvf/ifcvf_main.c      | 2 +-
 drivers/vdpa/mlx5/core/mr.c          | 2 +-
 drivers/vdpa/mlx5/net/mlx5_vnet.c    | 4 ++--
 drivers/vdpa/solidrun/snet_main.c    | 4 ++--
 drivers/vdpa/vdpa.c                  | 8 ++++----
 drivers/vdpa/vdpa_sim/vdpa_sim_blk.c | 2 +-
 drivers/vdpa/vdpa_sim/vdpa_sim_net.c | 4 ++--
 9 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/drivers/vdpa/alibaba/eni_vdpa.c b/drivers/vdpa/alibaba/eni_vdpa.c
index 9910d283d727..a399e85f88c4 100644
--- a/drivers/vdpa/alibaba/eni_vdpa.c
+++ b/drivers/vdpa/alibaba/eni_vdpa.c
@@ -276,7 +276,7 @@ static int eni_vdpa_set_vq_state(struct vdpa_device *vdpa, u16 qid,
 	struct virtio_pci_legacy_device *ldev = vdpa_to_ldev(vdpa);
 	const struct vdpa_vq_state_split *split = &state->split;
 
-	/* ENI is build upon virtio-pci specfication which not support
+	/* ENI is build upon virtio-pci specification which not support
 	 * to set state of virtqueue. But if the state is equal to the
 	 * device initial state by chance, we can let it go.
 	 */
diff --git a/drivers/vdpa/ifcvf/ifcvf_base.h b/drivers/vdpa/ifcvf/ifcvf_base.h
index aa36de361c10..a0e0afba397f 100644
--- a/drivers/vdpa/ifcvf/ifcvf_base.h
+++ b/drivers/vdpa/ifcvf/ifcvf_base.h
@@ -67,7 +67,7 @@ struct ifcvf_hw {
 	u8 msix_vector_status;
 	/* virtio-net or virtio-blk device config size */
 	u32 config_size;
-	/* Notificaiton bar address */
+	/* Notification bar address */
 	void __iomem *notify_base;
 	phys_addr_t notify_base_pa;
 	u32 notify_off_multiplier;
diff --git a/drivers/vdpa/ifcvf/ifcvf_main.c b/drivers/vdpa/ifcvf/ifcvf_main.c
index 2af1cec95884..5e978614b231 100644
--- a/drivers/vdpa/ifcvf/ifcvf_main.c
+++ b/drivers/vdpa/ifcvf/ifcvf_main.c
@@ -286,7 +286,7 @@ static int ifcvf_request_config_irq(struct ifcvf_hw *vf)
 		/* vector 0 for vqs and 1 for config interrupt */
 		config_vector = 1;
 	else if (vf->msix_vector_status == MSIX_VECTOR_DEV_SHARED)
-		/* re-use the vqs vector */
+		/* reuse the vqs vector */
 		return 0;
 	else
 		return -EINVAL;
diff --git a/drivers/vdpa/mlx5/core/mr.c b/drivers/vdpa/mlx5/core/mr.c
index b0c5ff23d022..0c40f12c3451 100644
--- a/drivers/vdpa/mlx5/core/mr.c
+++ b/drivers/vdpa/mlx5/core/mr.c
@@ -492,7 +492,7 @@ static int add_direct_chain(struct mlx5_vdpa_dev *mvdev,
 /* The iotlb pointer contains a list of maps. Go over the maps, possibly
  * merging mergeable maps, and create direct memory keys that provide the
  * device access to memory. The direct mkeys are then referred to by the
- * indirect memory key that provides access to the enitre address space given
+ * indirect memory key that provides access to the entire address space given
  * by iotlb.
  */
 static int create_user_mr(struct mlx5_vdpa_dev *mvdev,
diff --git a/drivers/vdpa/mlx5/net/mlx5_vnet.c b/drivers/vdpa/mlx5/net/mlx5_vnet.c
index 6830a80e8543..5e387c95d289 100644
--- a/drivers/vdpa/mlx5/net/mlx5_vnet.c
+++ b/drivers/vdpa/mlx5/net/mlx5_vnet.c
@@ -522,7 +522,7 @@ static void mlx5_vdpa_handle_completions(struct mlx5_vdpa_virtqueue *mvq, int nu
 	event_cb = &ndev->event_cbs[mvq->index];
 	mlx5_cq_set_ci(&mvq->cq.mcq);
 
-	/* make sure CQ cosumer update is visible to the hardware before updating
+	/* make sure CQ consumer update is visible to the hardware before updating
 	 * RX doorbell record.
 	 */
 	dma_wmb();
@@ -2789,7 +2789,7 @@ static void update_cvq_info(struct mlx5_vdpa_dev *mvdev)
 			/* MQ supported. CVQ index is right above the last data virtqueue's */
 			mvdev->max_idx = mvdev->max_vqs;
 		} else {
-			/* Only CVQ supportted. data virtqueues occupy indices 0 and 1.
+			/* Only CVQ supported. data virtqueues occupy indices 0 and 1.
 			 * CVQ gets index 2
 			 */
 			mvdev->max_idx = 2;
diff --git a/drivers/vdpa/solidrun/snet_main.c b/drivers/vdpa/solidrun/snet_main.c
index 3e2cea1e45f3..64786280f18e 100644
--- a/drivers/vdpa/solidrun/snet_main.c
+++ b/drivers/vdpa/solidrun/snet_main.c
@@ -61,7 +61,7 @@ static void snet_free_irqs(struct snet *snet)
 	struct pci_dev *pdev;
 	u32 i;
 
-	/* Which Device allcoated the IRQs? */
+	/* Which Device allocated the IRQs? */
 	if (PSNET_FLAG_ON(psnet, SNET_CFG_FLAG_IRQ_PF))
 		pdev = snet->pdev->physfn;
 	else
@@ -87,7 +87,7 @@ static int snet_set_vq_address(struct vdpa_device *vdev, u16 idx, u64 desc_area,
 			       u64 driver_area, u64 device_area)
 {
 	struct snet *snet = vdpa_to_snet(vdev);
-	/* save received parameters in vqueue sturct */
+	/* save received parameters in vqueue struct */
 	snet->vqs[idx]->desc_area = desc_area;
 	snet->vqs[idx]->driver_area = driver_area;
 	snet->vqs[idx]->device_area = device_area;
diff --git a/drivers/vdpa/vdpa.c b/drivers/vdpa/vdpa.c
index 6455f837dd26..7b9c6e9f3f30 100644
--- a/drivers/vdpa/vdpa.c
+++ b/drivers/vdpa/vdpa.c
@@ -98,8 +98,8 @@ static void vdpa_release_dev(struct device *d)
 }
 
 /**
- * __vdpa_alloc_device - allocate and initilaize a vDPA device
- * This allows driver to some prepartion after device is
+ * __vdpa_alloc_device - allocate and initialize a vDPA device
+ * This allows driver to some preparation after device is
  * initialized but before registered.
  * @parent: the parent device
  * @config: the bus operations that is supported by this device
@@ -241,7 +241,7 @@ EXPORT_SYMBOL_GPL(vdpa_register_device);
  * _vdpa_unregister_device - unregister a vDPA device
  * Caller must invoke this routine as part of management device dev_del()
  * callback.
- * @vdev: the vdpa device to be unregisted from vDPA bus
+ * @vdev: the vdpa device to be unregistered from vDPA bus
  */
 void _vdpa_unregister_device(struct vdpa_device *vdev)
 {
@@ -253,7 +253,7 @@ EXPORT_SYMBOL_GPL(_vdpa_unregister_device);
 
 /**
  * vdpa_unregister_device - unregister a vDPA device
- * @vdev: the vdpa device to be unregisted from vDPA bus
+ * @vdev: the vdpa device to be unregistered from vDPA bus
  */
 void vdpa_unregister_device(struct vdpa_device *vdev)
 {
diff --git a/drivers/vdpa/vdpa_sim/vdpa_sim_blk.c b/drivers/vdpa/vdpa_sim/vdpa_sim_blk.c
index 4d3e36fb59d5..f6e50acdc043 100644
--- a/drivers/vdpa/vdpa_sim/vdpa_sim_blk.c
+++ b/drivers/vdpa/vdpa_sim/vdpa_sim_blk.c
@@ -346,7 +346,7 @@ static void vdpasim_blk_work(struct vdpasim *vdpasim)
 		while (vdpasim_blk_handle_req(vdpasim, vq)) {
 			bool notify;
 
-			/* Make sure used is visible before rasing the interrupt. */
+			/* Make sure used is visible before raising the interrupt. */
 			smp_wmb();
 
 			local_bh_disable();
diff --git a/drivers/vdpa/vdpa_sim/vdpa_sim_net.c b/drivers/vdpa/vdpa_sim/vdpa_sim_net.c
index 543a58abcdb8..5991798762b1 100644
--- a/drivers/vdpa/vdpa_sim/vdpa_sim_net.c
+++ b/drivers/vdpa/vdpa_sim/vdpa_sim_net.c
@@ -76,7 +76,7 @@ static void vdpasim_net_complete(struct vdpasim_virtqueue *vq, size_t len)
 
 	vringh_complete_iotlb(&vq->vring, vq->head, len);
 
-	/* Make sure used is visible before rasing the interrupt. */
+	/* Make sure used is visible before raising the interrupt. */
 	smp_wmb();
 
 	local_bh_disable();
@@ -184,7 +184,7 @@ static void vdpasim_handle_cvq(struct vdpasim *vdpasim)
 		vringh_kiov_cleanup(&cvq->in_iov);
 		vringh_kiov_cleanup(&cvq->out_iov);
 
-		/* Make sure used is visible before rasing the interrupt. */
+		/* Make sure used is visible before raising the interrupt. */
 		smp_wmb();
 
 		local_bh_disable();
-- 
2.56.1

