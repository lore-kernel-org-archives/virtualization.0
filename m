Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033652;
	b=XfS592wJBHE5AOSdnS3WfwSQndMjOTZC/JboXnQM8O6liFdShHovLwjmCiDuRUcxw+jM
	 xrsFDGv75cDgkPvUhe7bkVRKxpWDI/5rrDr9YPsBDRtULxOZaEr/7dmuF9gdBi0uEiTNH
	 +eacC8mIuAbFz/daHI/HK9W1G/zN/PJWMwra9A6327RGN64rbFj7VzlyTLDtvTZO3iDpw
	 ZXHEWa8APgPNpN7LlPtDSB+W/DgQh0oh4WSmCOpF3OsgZ4kwmHUJ5tJ+6yVxhH3XK44j/
	 U07/Fz9fMZYpNFhgFwhAlcCA1/jkcaZqLeeag3f/LBJnaMFewDOM1pjOrf/rsmKALnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033652;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tApQcpUZSs8ewh5e08Pe0ujWqpW04hO2/FdF3c8njFE=;
	b=1etSKYu/sMWmvCZxwAYeeOIe6qu1NH/76a5Y6rroPKYv0ZpeqBCQuIZK5dKr1Guym5hQ
	 ipsxy23EWqLsBnEOIlOXi9E+FuFB58+gCxXoOM7kFeFGAdrTiPWiCvUxF1DBVshps1OUt
	 zQdLCR76L/j+xd10cgOrQq3XGQbRgtJb+eyLU9iKuaUqCkbgx7qhfK823JNXyMYQ307oI
	 LXZ2sLa5S/tDAHmm8OOJb6GbRcqPefHdlIBePqB9XYR0BS7d7iPJc9PJ1+8UqbjXXf4E0
	 E8KlIQ2WxXab2vLvgG3iV4WefzvNY1d2g/b4D2lPLjPvjVzn17WyWIahc+mIdy3vFPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgtlDmkR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E1FF606A31F;
	Wed, 23 Dec 2026 13:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgtlDmkR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E3A71F000D9;
	Wed, 23 Dec 2026 13:47:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798033652;
	bh=tApQcpUZSs8ewh5e08Pe0ujWqpW04hO2/FdF3c8njFE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MgtlDmkR+yd3tIq3LsT7iwvlV9WN+l+9YwcFMQDUfjw9GZXvOG7cys3YNBef8lRYz
	 SjAuBTXeYA+wZhon8XMeGP344M+bmj43LcPMjAWwR0A/SEPmfyJm3iUBY0/Zue4nCm
	 KhqYVhOrXE8YxNOLaPV77VUvZSvLrgZQ7eC06nPPJ0gSkMdzSHlXN7FsSWgkBOQWwo
	 lkCTwWqVqOk4+IgABTM/eKyPAwwZs0EesGV8VhylktHbAf6dZHD+LMJukm7ski1qoX
	 Juq6UKdyGSy4ax8lGkCjNTDEFxUArAYb6Mory/YueseaXDpTO0nnf7op+RCBhv1r4X
	 ykYk5dWyzGM0A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Anton Yakovlev <anton.yakovlev@opensynergy.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Ting-Han Hou <ue081723@gmail.com>,
	Eric Curtin <ericcurtin17@gmail.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	virtualization@lists.linux.dev,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 3/3] ALSA: virtio: Synchronise message allocation and freeing with ack callbacks
Date: Wed, 23 Dec 2026 13:46:33 +0000
Message-ID: <20261223134658.1910378-4-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223134658.1910378-1-lee@kernel.org>
References: <20261223134658.1910378-1-lee@kernel.org>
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

virtsnd_pcm_msg_alloc() assigns vss->msgs and vss->nmsgs before
populating the array and without holding vss->lock, while
virtsnd_pcm_msg_free() frees the messages without taking vss->lock.
Meanwhile, virtsnd_pcm_pb_ack() and virtsnd_pcm_cp_ack() can run
concurrently via SNDRV_PCM_IOCTL_SYNC_PTR in SNDRV_PCM_STATE_PREPARED
and dereference vss->msgs or race with virtsnd_pcm_prepare() resetting
vss->pcm_indirect.

Build the message array locally in virtsnd_pcm_msg_alloc() and publish
it under vss->lock, detach vss->msgs under vss->lock in
virtsnd_pcm_msg_free() before freeing outside the lock, guard
vss->pcm_indirect resets under vss->lock in virtsnd_pcm_prepare(), and
verify vss->msgs is populated under vss->lock in the ack callbacks.

Fixes: fe981e67568c ("ALSA: virtio: use ack callback")
Closes: https://sashiko.dev/#/bug/linux-4d475d4d-e42c-4b26-a48f-49331b77dc43
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Move vss->msg_count = 0 and virtsnd_pcm_msg_reset(vss) inside
   vss->lock and assert vss->lock in virtsnd_pcm_msg_reset()
 - Rebase onto latest linux-next

 sound/virtio/virtio_pcm_msg.c | 47 +++++++++++++++++++++++------------
 sound/virtio/virtio_pcm_ops.c | 27 +++++++++++++++-----
 2 files changed, 52 insertions(+), 22 deletions(-)

diff --git a/sound/virtio/virtio_pcm_msg.c b/sound/virtio/virtio_pcm_msg.c
index 72103f606716..c99b05362e39 100644
--- a/sound/virtio/virtio_pcm_msg.c
+++ b/sound/virtio/virtio_pcm_msg.c
@@ -133,22 +133,24 @@ int virtsnd_pcm_msg_alloc(struct virtio_pcm_substream *vss,
 			  unsigned int periods, unsigned int period_bytes)
 {
 	struct snd_pcm_runtime *runtime = vss->substream->runtime;
-	unsigned int i;
+	struct virtio_pcm_msg **msgs;
 
-	vss->msgs = kzalloc_objs(*vss->msgs, periods);
-	if (!vss->msgs)
+	msgs = kzalloc_objs(*msgs, periods);
+	if (!msgs)
 		return -ENOMEM;
 
-	vss->nmsgs = periods;
-
-	for (i = 0; i < periods; ++i) {
+	for (unsigned int i = 0; i < periods; ++i) {
 		u8 *data = runtime->dma_area + period_bytes * i;
 		int sg_num = virtsnd_pcm_sg_num(data, period_bytes);
 		struct virtio_pcm_msg *msg;
 
 		msg = kzalloc_flex(*msg, sgs, sg_num + 2);
-		if (!msg)
+		if (!msg) {
+			for (unsigned int j = 0; j < i; ++j)
+				kfree(msgs[j]);
+			kfree(msgs);
 			return -ENOMEM;
+		}
 
 		msg->substream = vss;
 		sg_init_one(&msg->sgs[PCM_MSG_SG_XFER], &msg->xfer,
@@ -158,7 +160,12 @@ int virtsnd_pcm_msg_alloc(struct virtio_pcm_substream *vss,
 		virtsnd_pcm_sg_from(&msg->sgs[PCM_MSG_SG_DATA], sg_num, data,
 				    period_bytes);
 
-		vss->msgs[i] = msg;
+		msgs[i] = msg;
+	}
+
+	scoped_guard(spinlock_irqsave, &vss->lock) {
+		vss->msgs = msgs;
+		vss->nmsgs = periods;
 	}
 
 	return 0;
@@ -172,14 +179,22 @@ int virtsnd_pcm_msg_alloc(struct virtio_pcm_substream *vss,
  */
 void virtsnd_pcm_msg_free(struct virtio_pcm_substream *vss)
 {
-	unsigned int i;
+	struct virtio_pcm_msg **msgs;
+	unsigned int nmsgs;
 
-	for (i = 0; vss->msgs && i < vss->nmsgs; ++i)
-		kfree(vss->msgs[i]);
-	kfree(vss->msgs);
+	scoped_guard(spinlock_irqsave, &vss->lock) {
+		msgs = vss->msgs;
+		nmsgs = vss->nmsgs;
+		vss->msgs = NULL;
+		vss->nmsgs = 0;
+		memset(&vss->pcm_indirect, 0, sizeof(vss->pcm_indirect));
+	}
 
-	vss->msgs = NULL;
-	vss->nmsgs = 0;
+	if (msgs) {
+		for (unsigned int i = 0; i < nmsgs; ++i)
+			kfree(msgs[i]);
+		kfree(msgs);
+	}
 }
 
 /**
@@ -190,13 +205,13 @@ void virtsnd_pcm_msg_free(struct virtio_pcm_substream *vss)
  * substream was stopped are never sent to the device, so their length must be
  * cleared before the substream is started again.
  *
- * Context: Any context. Takes and releases the VirtIO substream spinlock.
+ * Context: Any context. Caller must hold the VirtIO substream spinlock.
  */
 void virtsnd_pcm_msg_reset(struct virtio_pcm_substream *vss)
 {
 	unsigned int i;
 
-	guard(spinlock_irqsave)(&vss->lock);
+	lockdep_assert_held(&vss->lock);
 	for (i = 0; vss->msgs && i < vss->nmsgs; ++i)
 		vss->msgs[i]->length = 0;
 }
diff --git a/sound/virtio/virtio_pcm_ops.c b/sound/virtio/virtio_pcm_ops.c
index 976cd5b0408c..00cc463167bf 100644
--- a/sound/virtio/virtio_pcm_ops.c
+++ b/sound/virtio/virtio_pcm_ops.c
@@ -298,13 +298,15 @@ static int virtsnd_pcm_prepare(struct snd_pcm_substream *substream)
 
 	vss->xfer_xrun = false;
 	vss->suspended = false;
-	vss->msg_count = 0;
-	virtsnd_pcm_msg_reset(vss);
+	scoped_guard(spinlock_irqsave, &vss->lock) {
+		vss->msg_count = 0;
+		virtsnd_pcm_msg_reset(vss);
 
-	memset(&vss->pcm_indirect, 0, sizeof(vss->pcm_indirect));
-	vss->pcm_indirect.sw_buffer_size =
-		vss->pcm_indirect.hw_buffer_size =
-		snd_pcm_lib_buffer_bytes(substream);
+		memset(&vss->pcm_indirect, 0, sizeof(vss->pcm_indirect));
+		vss->pcm_indirect.sw_buffer_size =
+			vss->pcm_indirect.hw_buffer_size =
+			snd_pcm_lib_buffer_bytes(substream);
+	}
 
 	msg = virtsnd_pcm_ctl_msg_alloc(vss, VIRTIO_SND_R_PCM_PREPARE,
 					GFP_KERNEL);
@@ -500,6 +502,13 @@ static int virtsnd_pcm_pb_ack(struct snd_pcm_substream *substream)
 	guard(spinlock_irqsave)(&queue->lock);
 	guard(spinlock)(&vss->lock);
 
+	if (!vss->msgs ||
+	    (substream->runtime->state != SNDRV_PCM_STATE_PREPARED &&
+	     substream->runtime->state != SNDRV_PCM_STATE_RUNNING &&
+	     substream->runtime->state != SNDRV_PCM_STATE_PAUSED &&
+	     substream->runtime->state != SNDRV_PCM_STATE_DRAINING))
+		return 0;
+
 	return snd_pcm_indirect_playback_transfer(substream, &vss->pcm_indirect,
 						  virtsnd_pcm_trans_copy);
 }
@@ -512,6 +521,12 @@ static int virtsnd_pcm_cp_ack(struct snd_pcm_substream *substream)
 	guard(spinlock_irqsave)(&queue->lock);
 	guard(spinlock)(&vss->lock);
 
+	if (!vss->msgs ||
+	    (substream->runtime->state != SNDRV_PCM_STATE_PREPARED &&
+	     substream->runtime->state != SNDRV_PCM_STATE_RUNNING &&
+	     substream->runtime->state != SNDRV_PCM_STATE_PAUSED))
+		return 0;
+
 	return snd_pcm_indirect_capture_transfer(substream, &vss->pcm_indirect,
 						 virtsnd_pcm_trans_copy);
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

