Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994591;
	b=sNKuJYtHv3K7kMWRYWeqaS3apfkwxvSOwE3OAt2ZugPOVSLVE1mm6ObsBN/YydEC7cxG
	 H+R6M+RNwkcubI1Cx9ndcgs29hqjH0Na6AC/jzXYyawzqlo0C5btrIVjoG2Ve0Rj6vw3K
	 q2jNI4BEX/HeTZQPlLBFF6ZJT175ne2uVK96v/sxN/l2kWTOV59I0yqwTbsLJKcVo1PWj
	 JVwG845TI4qbpCblnQlEekaGH+xS6MLjR6n2e4IsMj3TQ98pssmGQFpg3zKAgLr4oGOLz
	 prAAMZo4ItXOMVuX/kfOnDyrSybG36IlEx7Dancsk8kzDuwljnZ6DVo7tBXWsE7eivQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994591;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Y0pIVxXLjUU3rNtyo10ZSN3HIFhH85kc/nrUMkGFbXw=;
	b=DhRC05SaUw2frD/NUzqBm/y1nAZigC+ES2SmCpSkJrbPpbqgbCQk5jDAu+Qi79EgIzuE
	 G32H3mighZ2qo1FJt7jJEdhTtRQWclBY5kkaVCMNxgliRtQfhGqIP6UDTqmbwiVCWrVFp
	 aIoiGYCd5W7wLuxVrctBRqCPJuBQ8QzGWhsaJSm1RNWqTRlfedrfUchpbGsI+ddW3+vNz
	 cJCkHtkoQwP/GotRXbB39JM6NWot32Asm2bkxKRN1iT17VEjO4NN3EZC6a/Rf4VHMMnNW
	 FL2wMgXdnQ7RBq6XAWDQSaHlL2PeW7m+o3S94PrXv4bemNaZ6FGj5hLku+t7KW6g0gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFEeb36e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 921E6606A31D;
	Fri, 11 Dec 2026 13:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFEeb36e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 841201F0092B;
	Fri, 11 Dec 2026 13:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994591;
	bh=Y0pIVxXLjUU3rNtyo10ZSN3HIFhH85kc/nrUMkGFbXw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RFEeb36eoBPuGCrNpnp5ZGF6QCAStrZIYIsASRIBpQcU1K+s7aavMEUDzStWBisOf
	 dNs3HBOH6QIDzc4fLFQiWKS5tn5c/cncOToPaslIWjQJR1S6D8e6dO4VXwM78PbWPJ
	 BisdmrR1ksmKxE+aGQcIT4CttdSZjUHPcVEcQZSpcx6XwG7U18POMdQSZdQrlps3eU
	 38Nc5s1roGvqvRtcXftSB9FXUCOlpzXRavFQPhqK0rJdIG1PhktVSWkCjGe/1df4Iq
	 D36jfPSt4V9quet1ffYa0oku0//hlaIsA2m1SOzE4DgFQ/373WsZvdai73eiUeC5zc
	 Nvp0r9Y8/mlJg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Anton Yakovlev <anton.yakovlev@opensynergy.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	virtualization@lists.linux.dev,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 08/11] ALSA: virtio: Synchronise message allocation and freeing with ack callbacks
Date: Fri, 11 Dec 2026 13:07:17 +0000
Message-ID: <20261211130835.3757133-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211130835.3757133-1-lee@kernel.org>
References: <20261211130835.3757133-1-lee@kernel.org>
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

virtsnd_pcm_msg_alloc() publishes vss->msgs before populating its
entries and virtsnd_pcm_msg_free() frees vss->msgs without holding
vss->lock while leaving stale offsets in vss->pcm_indirect.  At the
same time, virtsnd_pcm_pb_ack() and virtsnd_pcm_cp_ack() invoke
snd_pcm_indirect_*_transfer() even when vss->msgs is NULL or the
substream is not in an active state.

Populate the message array locally before publishing vss->msgs under
vss->lock in virtsnd_pcm_msg_alloc(), detach vss->msgs and clear
vss->pcm_indirect under vss->lock before freeing in
virtsnd_pcm_msg_free(), and return early in virtsnd_pcm_pb_ack() and
virtsnd_pcm_cp_ack() when !vss->msgs or the runtime state is inactive.

Fixes: fe981e67568c ("ALSA: virtio: use ack callback")
Closes: https://sashiko.dev/#/bug/linux-4d475d4d-e42c-4b26-a48f-49331b77dc43
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 sound/virtio/virtio_pcm_msg.c | 43 +++++++++++++++++++++++++----------
 sound/virtio/virtio_pcm_ops.c | 13 +++++++++++
 2 files changed, 44 insertions(+), 12 deletions(-)

diff --git a/sound/virtio/virtio_pcm_msg.c b/sound/virtio/virtio_pcm_msg.c
index 0d19a3eada2d..8355d3b870ef 100644
--- a/sound/virtio/virtio_pcm_msg.c
+++ b/sound/virtio/virtio_pcm_msg.c
@@ -133,14 +133,13 @@ int virtsnd_pcm_msg_alloc(struct virtio_pcm_substream *vss,
 			  unsigned int periods, unsigned int period_bytes)
 {
 	struct snd_pcm_runtime *runtime = vss->substream->runtime;
+	struct virtio_pcm_msg **msgs;
 	unsigned int i;
 
-	vss->msgs = kzalloc_objs(*vss->msgs, periods);
-	if (!vss->msgs)
+	msgs = kzalloc_objs(*msgs, periods);
+	if (!msgs)
 		return -ENOMEM;
 
-	vss->nmsgs = periods;
-
 	for (i = 0; i < periods; ++i) {
 		u8 *data = runtime->dma_area + period_bytes * i;
 		int sg_num = virtsnd_pcm_sg_num(data, period_bytes);
@@ -148,7 +147,7 @@ int virtsnd_pcm_msg_alloc(struct virtio_pcm_substream *vss,
 
 		msg = kzalloc_flex(*msg, sgs, sg_num + 2);
 		if (!msg)
-			return -ENOMEM;
+			goto err;
 
 		msg->substream = vss;
 		sg_init_one(&msg->sgs[PCM_MSG_SG_XFER], &msg->xfer,
@@ -158,10 +157,22 @@ int virtsnd_pcm_msg_alloc(struct virtio_pcm_substream *vss,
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
+
+err:
+	for (unsigned int j = 0; j < i; ++j)
+		kfree(msgs[j]);
+	kfree(msgs);
+
+	return -ENOMEM;
 }
 
 /**
@@ -172,14 +183,22 @@ int virtsnd_pcm_msg_alloc(struct virtio_pcm_substream *vss,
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
diff --git a/sound/virtio/virtio_pcm_ops.c b/sound/virtio/virtio_pcm_ops.c
index 5454a50e4ce3..a44ca44d0eab 100644
--- a/sound/virtio/virtio_pcm_ops.c
+++ b/sound/virtio/virtio_pcm_ops.c
@@ -502,6 +502,13 @@ static int virtsnd_pcm_pb_ack(struct snd_pcm_substream *substream)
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
@@ -514,6 +521,12 @@ static int virtsnd_pcm_cp_ack(struct snd_pcm_substream *substream)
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
2.56.1.987.g2ec0ab4260-goog

