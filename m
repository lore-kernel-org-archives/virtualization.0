Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797815617;
	b=hNPtTxx8Dvi1ieDcdUHLtwKd1ytVqvCjs0SSBZtJJDf0KSpBLJL/QbDWeBjxjg/h2j7n
	 K2klmiFT4Tt8z+tGqqvigraAcd43KoiU/JhbHip/edAh+2gbIJPmigJkyah57oPT8Ffa5
	 hayJeU+90BC/o3VUUPMdJK9vaMY4kVxmUmAfji1g65LGTTKZBsE/pvBN+5/FsLaWN6KPu
	 582mRfbyXbXdJYeT7K/5HlPn7Es9qr6GBLsgZADkmiccW33Hc29QGXFtB9d4/9VQ8pY4B
	 kk5CnymuqqBhplGaQ8HARwShLaBUZI+ueRMD5dN6HUbBeTANCj/YLRfzvsqKOxj7dCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815617;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oCB8yniGcTw+FgL4Oz5b1UC/6TmcNDqQXUmShvzJwnU=;
	b=btQEbrLljtzZlUMrTFtcjS8r2aPqv5ZSHzfVM2y1HP1MnIYVQ3WJKmGjaBqHLiQ6V++1
	 cZPinuN2DcW71p3OKDOmeoprDVHxptMoXpb20V07pEPM3lefozUc60kSMuqcZqJzOBTv/
	 hAIcln69GXVqVQifzoRXusPg3PPY0tpdMHtDpW7uqeRGzXX6pU3C9+HLSEk55QRC+hlz4
	 GjocVOSquDNswVD+5cQluB7ndX/QmVTb6s/KzA4whNB0iVsCbF/qoWoUSEM+/toPIAYDP
	 +u0XVPLD3QlUmYUg/g5qoC/CDgLKXeGiGltEmd5HwGvAL7nHqDg/DJuxpB9Sx/8YG1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyQBMJ+o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99EEC606A339;
	Mon, 21 Dec 2026 01:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyQBMJ+o
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797815617;
	b=Edg4GRidklfLAa6d4MBa18BucJB0UcpYGIHkIpiJs52C3F9FeOcpHMNgpn/HM+pBl/Gy
	 OSFXQvsPsqRIYnJIP4HeVIuiK9fiiwo5abbLcP8LWXI92VUfQIk0hkiyNZ71Iqo3vCo3e
	 vB70jMwpve+eJkQsiYXKUrO9gSh9nzYtCD7tQM5veitL8gQ7tjpGSCFRFoI+97AHI+2HF
	 q47AyLKZkveOaygKLsnpxhmBSHSuJXQBq9UreJbVVdGuBygFFkCUJymm/gC75XNMteKKU
	 Hb8GFp2M/0CeQSbZUBtvFO8kcsYh+LnCDk/2FE/EKk/FceqbmVA2nuQZJokyLFZ2B2w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797815617;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oCB8yniGcTw+FgL4Oz5b1UC/6TmcNDqQXUmShvzJwnU=;
	b=Exk95ujossrIn3HMOhY7uiDo0L3jzntOakknzWSZP8B57ONlEsQWoaCTvr06ji6liCNo
	 Lvt+bhX9H7AzSREHbf6UMuEdwoc8TYt3/QJZgYhxxfMEtTIYYHSePOORxYCI1OoCaQyBC
	 9m5MmwfDyQYaHjL8luJYAocs6kLHhM8ufsrdxj0Pxf91rH8kJFEtz6QrcWochTFs8ty+h
	 +SKlo7RzIKe7y29qjMoaTAsjgGFW9aGHoxFZ/UoiPeJyUiKRCBZ0CNZ+8t7YFXPCG0/Dv
	 QQOF0t3UVdWccNV7WAKTQYzZcj091hZsphNR6g+IeMciR2C7aZZhN2hkLRj61CkTkVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 809B41F000DC;
	Mon, 21 Dec 2026 01:13:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797815617;
	bh=oCB8yniGcTw+FgL4Oz5b1UC/6TmcNDqQXUmShvzJwnU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lyQBMJ+ocuyj/XiBz+MCs88jsMLYCQskGIBK96eRR0fo8KVm8J4KiBIzyuLpZgo6e
	 ZSdOP1hJKvhuG7e03jJm12CX2hT6b13ldlYEu9SSJSLtWjCVzck0F3enZFdn9YpJq3
	 VZ8nXK3Kc+3oWeuiLz6GLKz+A/mg3w+XaYEE/6KbihDvqdUuEuQ/OmFvQLfwytHctt
	 AzY0A+WAxI/VRjSzZT797Ug0pTzNXrTU2lS5o91RR1Pl/LE1dCglcMW2u5qlsdT1bs
	 gF5PNUquPMvSA+PXPTqnmkXtr99SkztrV5hEhzD5G+7L/DBbFlGE73eBs95+lJj8AL
	 Dsw5ET9JFAm4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 10F7855EB1;
	Mon, 21 Dec 2026 01:13:35 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 10:13:30 +0900
Subject: [PATCH v36 09/16] ALSA: virtio: recover PCM state after a failed
 start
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
Message-Id: <20261221-fix-virtio-snd-recovery-final-v36-9-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
 perex@perex.cz, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, 
 xuanzhuo@linux.alibaba.com, anton.yakovlev@opensynergy.com, 
 linux-doc@vger.kernel.org, linux-sound@vger.kernel.org, 
 virtualization@lists.linux.dev, Joonho Lee <mynameisjune111@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797815610; l=8578;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=I/kH/lnIAaaoc5OFyUxWP/3SB+SwB32dIhsbe/h89gY=;
 b=EqKE0vrr7r0COsRtKuNS04hBa1yWPGMBjmJl1jQluwzFMY4Eaa16t3K5ApNwWQB6VfEAfQTvM
 rJSrV/j1fBjARUj2eHg3Yobp0U2TQsGUOwienB+1MFayQy6shw44PVN
X-Developer-Key: i=mynameisjune111@gmail.com; a=ed25519;
 pk=wqkZdvfcC8g8fDi6f0Y58LlaXIo+ubf6Y/9Lr9yhshc=
X-Endpoint-Received: by B4 Relay for mynameisjune111@gmail.com/default with
 auth_id=1508
X-Original-From: Joonho Lee <mynameisjune111@gmail.com>
Reply-To: mynameisjune111@gmail.com
Content-Transfer-Encoding: 7bit

From: Joonho Lee <mynameisjune111@gmail.com>

Close transfer admission after a failed START. Request stop
synchronization before the next prepare so a retry cannot reuse pending
transfers.

OpenAI Codex assisted with the implementation and commit message.

Fixes: da76e9f3e43a ("ALSA: virtio: PCM substream operators")
Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 sound/virtio/virtio_pcm.h     |   6 ++-
 sound/virtio/virtio_pcm_ops.c | 111 ++++++++++++++++++++++++++++++++----------
 2 files changed, 88 insertions(+), 29 deletions(-)

diff --git a/sound/virtio/virtio_pcm.h b/sound/virtio/virtio_pcm.h
index a45d1ef6b3b01269abe77d40499c6067f356c07c..be0004a3b26c379dbd67e3975bd7c41161436a50 100644
--- a/sound/virtio/virtio_pcm.h
+++ b/sound/virtio/virtio_pcm.h
@@ -26,13 +26,13 @@ struct virtio_pcm_msg;
  * @hw: Kernel ALSA substream hardware descriptor.
  * @elapsed_period: Kernel work to handle the elapsed period state.
  * @lock: Spinlock that protects fields shared by interrupt handlers and
- *        substream operators.
+ *        substream operators, including @stopped.
  * @buffer_bytes: Current buffer size in bytes.
  * @hw_ptr: Substream hardware pointer value in bytes [0 ... buffer_bytes).
  * @xfer_enabled: Data transfer state (0 - off, 1 - on).
  * @xfer_xrun: Data underflow/overflow state (0 - no xrun, 1 - xrun).
  * @stopped: True if the substream is stopped and must be released on the device
- *           side.
+ *           side; protected by @lock.
  * @prepared: Device PREPARE succeeded; protected by @lock.
  * @preparing: ACK gate during driver prepare and teardown; protected by @lock.
  * @suspended: True if the substream is suspended and must be reconfigured on
@@ -60,6 +60,8 @@ struct virtio_pcm_substream {
 	bool stopped;
 	bool prepared;
 	bool preparing;
+	/* Successful PREPARE still needs RELEASE; protected by lock. */
+	bool release_required;
 	bool suspended;
 	struct virtio_pcm_msg **msgs;
 	unsigned int nmsgs;
diff --git a/sound/virtio/virtio_pcm_ops.c b/sound/virtio/virtio_pcm_ops.c
index 6144c6b775f73d999681fd5e860519af2ae882c3..68c8c68ce252fbda01f91b5b05b6f3d269be7277 100644
--- a/sound/virtio/virtio_pcm_ops.c
+++ b/sound/virtio/virtio_pcm_ops.c
@@ -116,6 +116,17 @@ static void virtsnd_pcm_close_ack(struct snd_pcm_substream *substream,
 	}
 }
 
+static void virtsnd_pcm_start_failed(struct virtio_pcm_substream *vss)
+{
+	scoped_guard(spinlock_irqsave, &vss->lock) {
+		vss->xfer_enabled = false;
+		vss->stopped = true;
+		vss->xfer_xrun = true;
+	}
+	snd_pcm_request_sync_stop(vss->substream);
+	schedule_work(&vss->elapsed_period);
+}
+
 /* Keep completed RX data valid while RELEASE drains the device queue. */
 static void virtsnd_pcm_block_ack(struct snd_pcm_substream *substream)
 {
@@ -148,7 +159,7 @@ static int virtsnd_pcm_open(struct snd_pcm_substream *substream)
 				      SNDRV_PCM_HW_PARAM_PERIODS);
 
 	scoped_guard(spinlock_irqsave, &vss->lock)
-		vss->stopped = !!vss->msg_count;
+		vss->stopped |= !!vss->msg_count;
 	vss->suspended = false;
 
 	/*
@@ -250,15 +261,28 @@ static int virtsnd_pcm_hw_params(struct snd_pcm_substream *substream,
 {
 	struct virtio_pcm_substream *vss = snd_pcm_substream_chip(substream);
 	struct virtio_device *vdev = vss->snd->vdev;
+	unsigned int msg_count;
+	bool stopped;
 	int rc;
 
 	virtsnd_pcm_close_ack(substream, false);
 
-	if (virtsnd_pcm_msg_pending_num(vss)) {
+	scoped_guard(spinlock_irqsave, &vss->lock) {
+		msg_count = vss->msg_count;
+		stopped = vss->stopped;
+	}
+	if (msg_count) {
 		dev_err(&vdev->dev, "SID %u: invalid I/O queue state\n",
 			vss->sid);
 		return -EBADFD;
 	}
+	if (stopped) {
+		dev_err(&vdev->dev, "SID %u: stream release failed\n",
+			vss->sid);
+		scoped_guard(pcm_stream_lock_irqsave, substream)
+			snd_pcm_request_sync_stop(substream);
+		return -EBADFD;
+	}
 
 	rc = virtsnd_pcm_dev_set_params(vss, params_buffer_bytes(hw_params),
 					params_period_bytes(hw_params),
@@ -310,8 +334,19 @@ static int virtsnd_pcm_prepare_device(struct snd_pcm_substream *substream)
 	struct virtio_pcm_substream *vss = snd_pcm_substream_chip(substream);
 	struct virtio_device *vdev = vss->snd->vdev;
 	struct virtio_snd_msg *msg;
+	bool stopped;
 	int rc;
 
+	scoped_guard(spinlock_irqsave, &vss->lock)
+		stopped = vss->stopped;
+	if (stopped) {
+		dev_err(&vdev->dev, "SID %u: stream release failed\n",
+			vss->sid);
+		scoped_guard(pcm_stream_lock_irqsave, substream)
+			snd_pcm_request_sync_stop(substream);
+		return -EBADFD;
+	}
+
 	if (!vss->suspended) {
 		if (virtsnd_pcm_msg_pending_num(vss)) {
 			dev_err(&vdev->dev, "SID %u: invalid I/O queue state\n",
@@ -353,6 +388,7 @@ static int virtsnd_pcm_prepare_device(struct snd_pcm_substream *substream)
 
 	scoped_guard(spinlock_irqsave, &vss->lock) {
 		vss->xfer_xrun = false;
+		vss->release_required = true;
 	}
 	return 0;
 }
@@ -397,33 +433,40 @@ static int virtsnd_pcm_trigger(struct snd_pcm_substream *substream, int command)
 			guard(spinlock)(&vss->lock);
 			if (vss->preparing || !vss->prepared)
 				return -EBADFD;
+			if (vss->stopped) {
+				snd_pcm_request_sync_stop(substream);
+				return -EBADFD;
+			}
 			if (vss->direction == SNDRV_PCM_STREAM_CAPTURE)
 				rc = virtsnd_pcm_msg_send(vss, 0, vss->buffer_bytes);
-			if (rc)
-				return rc;
-			vss->xfer_enabled = true;
+			if (!rc)
+				vss->xfer_enabled = true;
+		}
+		if (rc) {
+			virtsnd_pcm_start_failed(vss);
+			return rc;
 		}
 
 		msg = virtsnd_pcm_ctl_msg_alloc(vss, VIRTIO_SND_R_PCM_START,
 						GFP_KERNEL);
 		if (!msg) {
-			guard(spinlock_irqsave)(&vss->lock);
-			vss->xfer_enabled = false;
-
+			virtsnd_pcm_start_failed(vss);
 			return -ENOMEM;
 		}
 
-		return virtsnd_ctl_msg_send_sync(snd, msg);
+		rc = virtsnd_ctl_msg_send_sync(snd, msg);
+		if (rc)
+			virtsnd_pcm_start_failed(vss);
+
+		return rc;
 	case SNDRV_PCM_TRIGGER_SUSPEND:
-		scoped_guard(spinlock_irqsave, &vss->lock)
-			vss->suspended = true;
+		vss->suspended = true;
 		fallthrough;
 	case SNDRV_PCM_TRIGGER_STOP:
-		scoped_guard(spinlock_irqsave, &vss->lock)
-			vss->stopped = true;
-		fallthrough;
 	case SNDRV_PCM_TRIGGER_PAUSE_PUSH:
 		scoped_guard(spinlock_irqsave, &vss->lock) {
+			if (command != SNDRV_PCM_TRIGGER_PAUSE_PUSH)
+				vss->stopped = true;
 			vss->xfer_enabled = false;
 		}
 
@@ -454,26 +497,38 @@ static int virtsnd_pcm_sync_stop(struct snd_pcm_substream *substream)
 	struct virtio_snd *snd = vss->snd;
 	struct virtio_snd_msg *msg;
 	unsigned int js = msecs_to_jiffies(virtsnd_msg_timeout_ms);
-	bool stopped;
+	bool need_release;
 	int rc;
 
 	virtsnd_pcm_block_ack(substream);
 
+	scoped_guard(spinlock_irqsave, &vss->lock) {
+		vss->xfer_enabled = false;
+		need_release = vss->release_required;
+		if (need_release)
+			vss->stopped = true;
+	}
 	cancel_work_sync(&vss->elapsed_period);
 
-	scoped_guard(spinlock_irqsave, &vss->lock)
-		stopped = vss->stopped;
-	if (!stopped)
-		return 0;
+	if (need_release) {
+		msg = virtsnd_pcm_ctl_msg_alloc(vss, VIRTIO_SND_R_PCM_RELEASE,
+						GFP_KERNEL);
+		if (!msg) {
+			scoped_guard(pcm_stream_lock_irqsave, substream)
+				snd_pcm_request_sync_stop(substream);
+			return -ENOMEM;
+		}
 
-	msg = virtsnd_pcm_ctl_msg_alloc(vss, VIRTIO_SND_R_PCM_RELEASE,
-					GFP_KERNEL);
-	if (!msg)
-		return -ENOMEM;
+		rc = virtsnd_ctl_msg_send_sync(snd, msg);
+		if (rc) {
+			scoped_guard(pcm_stream_lock_irqsave, substream)
+				snd_pcm_request_sync_stop(substream);
+			return rc;
+		}
 
-	rc = virtsnd_ctl_msg_send_sync(snd, msg);
-	if (rc)
-		return rc;
+		scoped_guard(spinlock_irqsave, &vss->lock)
+			vss->release_required = false;
+	}
 
 	/*
 	 * The spec states that upon receipt of the RELEASE command "the device
@@ -487,6 +542,8 @@ static int virtsnd_pcm_sync_stop(struct snd_pcm_substream *substream)
 	if (rc <= 0) {
 		dev_warn(&snd->vdev->dev, "SID %u: failed to flush I/O queue\n",
 			 vss->sid);
+		scoped_guard(pcm_stream_lock_irqsave, substream)
+			snd_pcm_request_sync_stop(substream);
 
 		return !rc ? -ETIMEDOUT : rc;
 	}
@@ -575,7 +632,7 @@ static void virtsnd_pcm_transfer_failed(struct virtio_pcm_substream *vss)
 	vss->xfer_enabled = false;
 	vss->stopped = true;
 	vss->xfer_xrun = true;
-	vss->substream->runtime->stop_operating = true;
+	snd_pcm_request_sync_stop(vss->substream);
 }
 
 /* The caller holds the PCM lock, also used by DROP and state transitions. */

-- 
Git-157)


