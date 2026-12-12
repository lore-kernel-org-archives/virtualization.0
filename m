Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797082956;
	b=Rv7QW9m6st+myOCR0x+IAvrJZcwFA0LH4o4ww0i0aO7LPe5cV6B6LECKmgvI1fCuEnex
	 Yp+n1FVSLdI5kmQIMJ3nNaY0xuTdoT61iRwn7v18wa0uWWg9RMSwPgRbB5MRfMYMXFJOL
	 VqLZPJHr3KaYpCxcjr4fgroXyaBZl5GDr3xPKh9bK5NKSxxed1ExhX8WY8Mb8VjuIinSC
	 BHi+VB7ALMuiG+vg+CEmaAhWYsd1yaGeaIzmXJuW/eMy8lsRAKKe/oE3OuVBvWOShwEw2
	 CglaahET9LwFwO7cKpHn+Pj45AC86lBOHRZiPsDIB7rR4miuxybSE+L8fcxO8dcX4Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082956;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lZDXWHOpqm+tH3s3tg9Wl7CnQdmMt47kqAQ243eqmVM=;
	b=0BEucoNIaa+hMgkVQ77LP8WCOrDUAXgdILRvW+Wr1vOBD8JxHlqiRTuO93l4viHcUeYe
	 QfMMstgFRxx8mofPqaAmenXFc3mzAxK2nHvQJ6nM8bs7W27mmStAdE5hDjm3sjZeTHsce
	 t1kyix73g44Jv4jpmSXgTlWv4IazUn79m6d5GBjcjUcYWeu+VfJQJdiasL7t9PM6PwKHE
	 6Q2kJ1CHUTOCREtYJyrHaicjsE6RXnGnbUr/6fP2E4d6P2HcrOOVbe/Gtdr6sJqdjIUah
	 Zwl8Fda3/W+WQgOiGRobmph3sqcL1kk2vm9rb1mhHjO3N1sN6phWEJS3a9jBikZ3EHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIgtNzDF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83884606A688;
	Sat, 12 Dec 2026 13:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIgtNzDF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797082956;
	b=pRlp8M7vaL/dxVpG39vBEiKS9VQI5V8tIjR7MoVgZOzU/o2eLJb75Z7LnQTsFUpOiyqG
	 JFIvyfhNCjRIHtvwzTilf9txoroupRc1Z7G4vaJQw/9/Hg7lcSXvMnHnD3t7lP91SUVZD
	 lx3G568U9rYYDNslV4YczSPvWq86I96FiSRiymBqVtsMmopmLDQXgmAXkaGwbntZ/+wCb
	 +pCIdccWtbOXrDgP3JQjlai68gqMH9ayFOZUpLqlcVkhF/mXiU5STDf9p4XiulKasyr6+
	 BCB+wVD3TVWpveTZfYykP/ck21sE40nrzgie6Ecdf56BrUsdQynvg9NiE3BpyfMZD4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797082956;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lZDXWHOpqm+tH3s3tg9Wl7CnQdmMt47kqAQ243eqmVM=;
	b=gMqt2c9M6MuhDojgcMqEz8GB+saHnDNQCd7dZt4LXOgmBOzJmIf4sm6jBQTajvybBj2u
	 DW/R+QT3ZZZHeKGSmVfZDMEbNg9kypECXgW5QozCjdU0M/lxTEOv11eW+zuY0NO67Ly9w
	 TRuuJvU/pbD0coG5Ky+r9q+aOIsXA8DnYWZJHJStu/kWVrosOJSi/QVuptqqO3xx5hdG4
	 J2bxhC+Ee1O9oQCix0VDLOzIgUhBTIxhbb8tCa/lIP/OPKh5lWdKLM+/336dcysHp0A5D
	 2Wyncv0zlyvcmmw+a5SD040tU1Kk3rCjOVX44i/kt/NEBfyFBh64aO8li4ndZ0l1ccw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EDB431F01562;
	Sat, 12 Dec 2026 13:42:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082956;
	bh=lZDXWHOpqm+tH3s3tg9Wl7CnQdmMt47kqAQ243eqmVM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HIgtNzDFFQbdqL6I8xXnO268OFZDDE08e4uMcYV7nZUIpaEYdiqV8mIdArxlXPPe2
	 IGPqbeHIx8ynb5IOJUhqC4RiYAzPFVs8ZRvZqTFvP1TIZsb5EnoIOr/Ubp1hJcsUJx
	 pnN/mqoLC6PdAiCTcAlfPmfHNJYkzv45Slqx0FC33gVL+rVcNaXDdCFbxG87fKnESI
	 ItVL7YNB6qOF/pZlhKlFeMhl7Ocjz2pxAgRdYQytlugqk4r2cpDBZyhCNJ6Bvhn1//
	 vnfMM1fIcaqGaZ6wPkQInKBfXr7vTXSmhpLmsA5a/UJDpZi/ahA0+XvhhTF8nMeIi7
	 ybUX7wsTymcCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3250052EB5;
	Sat, 12 Dec 2026 13:42:32 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 22:42:14 +0900
Subject: [PATCH v35 05/16] ALSA: virtio: Recover PCM state after a failed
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
Message-Id: <20261212-fix-virtio-snd-recovery-final-v35-5-01f61ec0cdbd@gmail.com>
References: <20261212-fix-virtio-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com>
In-Reply-To: <20261212-fix-virtio-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com>
To: linux-sound@vger.kernel.org, 
 Anton Yakovlev <anton.yakovlev@opensynergy.com>, 
 Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
Cc: tiwai@suse.com, perex@perex.cz, mst@redhat.com, 
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
 linux-doc@vger.kernel.org, Takashi Iwai <tiwai@suse.de>, 
 Joonho Lee <mynameisjune111@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797082948; l=12045;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=+mrEk/G3C4zz3fcWDgz7dwt8FkiIEDnPtnUww4w08EY=;
 b=wJHsJQvHfFG5agG1G5SKt2nNAtOudMMLSCRIRgSPRHPHVAW34aqcd/AeHqqEtp9g62lARYGry
 Ai4KalwWCynA59D8zpH1APCFtol0v/H5WDCLQC0EVCG1bluOo+PCQDV
X-Developer-Key: i=mynameisjune111@gmail.com; a=ed25519;
 pk=wqkZdvfcC8g8fDi6f0Y58LlaXIo+ubf6Y/9Lr9yhshc=
X-Endpoint-Received: by B4 Relay for mynameisjune111@gmail.com/default with
 auth_id=1508
X-Original-From: Joonho Lee <mynameisjune111@gmail.com>
Reply-To: mynameisjune111@gmail.com
Content-Transfer-Encoding: 7bit

From: Joonho Lee <mynameisjune111@gmail.com>

Capture trigger queues I/O messages before PCM_START. If the START
message cannot be allocated or sent, transfers may remain queued, and
ALSA does not invoke the action undo callback for the failed trigger.

Mark the stream stopped and disable transfers for every failed START
path. Arm runtime->stop_operating so sync_stop releases pending I/O and
prevents prepare, hw_params, or START retries until release succeeds.

Latch a transfer XRUN in both playback and capture, and schedule the
existing period worker so a running or draining core stream sees the
pointer error. When playback START fails during drain, the driver marks
pending messages for release. The ALSA core still determines the DRAIN
return value and linked-start rollback.

The stopped flag is shared with ACK callbacks that can run without the
ALSA stream lock. Protect every stopped access with vss->lock. Read the
pending message count under the same lock in open and hw_params. In
sync_stop, decide whether RELEASE is needed and mark the stream stopped
in one locked transition; leave it stopped when release or draining
fails.

Always cancel elapsed-period work in sync_stop, even when no RELEASE is
needed.

Record the RELEASE obligation after successful PREPARE and clear it as
soon as RELEASE succeeds. If the subsequent RX wait fails, retry that
wait without submitting RELEASE again.

Fixes: da76e9f3e43a ("ALSA: virtio: PCM substream operators")
Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 include/sound/pcm.h           |   2 +-
 sound/core/pcm_native.c       |   9 ++--
 sound/virtio/virtio_pcm.h     |   6 ++-
 sound/virtio/virtio_pcm_ops.c | 111 ++++++++++++++++++++++++++++++++----------
 4 files changed, 93 insertions(+), 35 deletions(-)

diff --git a/include/sound/pcm.h b/include/sound/pcm.h
index 1f212c3e1..3f6e89ad3 100644
--- a/include/sound/pcm.h
+++ b/include/sound/pcm.h
@@ -436,7 +436,7 @@ struct snd_pcm_runtime {
 	wait_queue_head_t tsleep;	/* transfer sleep */
 	struct snd_refcount refcnt;	/* refcount for draining, etc */
 	struct snd_fasync *fasync;
-	bool stop_operating;		/* sync_stop will be called */
+	unsigned int stop_operating;		/* sync_stop will be called */
 	struct mutex buffer_mutex;	/* protect for buffer changes */
 	atomic_t buffer_accessing;	/* >0: in r/w operation, <0: blocked */
 
diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index d91fad819..11325e9a1 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -642,8 +642,7 @@ static inline void snd_pcm_timer_notify(struct snd_pcm_substream *substream,
 
 void snd_pcm_sync_stop(struct snd_pcm_substream *substream, bool sync_irq)
 {
-	if (substream->runtime && substream->runtime->stop_operating) {
-		substream->runtime->stop_operating = false;
+	if (substream->runtime && xchg(&substream->runtime->stop_operating, 0)) {
 		if (substream->ops && substream->ops->sync_stop)
 			substream->ops->sync_stop(substream);
 		else if (sync_irq && substream->pcm->card->sync_irq > 0)
@@ -1577,7 +1576,7 @@ static void snd_pcm_undo_start(struct snd_pcm_substream *substream,
 {
 	if (substream->runtime->trigger_master == substream) {
 		substream->ops->trigger(substream, SNDRV_PCM_TRIGGER_STOP);
-		substream->runtime->stop_operating = true;
+		snd_pcm_request_sync_stop(substream);
 	}
 }
 
@@ -1642,7 +1641,7 @@ static int snd_pcm_do_stop(struct snd_pcm_substream *substream,
 	if (substream->runtime->trigger_master == substream &&
 	    snd_pcm_running(substream)) {
 		substream->ops->trigger(substream, SNDRV_PCM_TRIGGER_STOP);
-		substream->runtime->stop_operating = true;
+		snd_pcm_request_sync_stop(substream);
 	}
 	return 0; /* unconditionally stop all substreams */
 }
@@ -1828,7 +1827,7 @@ static int snd_pcm_do_suspend(struct snd_pcm_substream *substream,
 	if (! snd_pcm_running(substream))
 		return 0;
 	substream->ops->trigger(substream, SNDRV_PCM_TRIGGER_SUSPEND);
-	runtime->stop_operating = true;
+	snd_pcm_request_sync_stop(substream);
 	return 0; /* suspend unconditionally */
 }
 
diff --git a/sound/virtio/virtio_pcm.h b/sound/virtio/virtio_pcm.h
index a45d1ef6b..be0004a3b 100644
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
index 83dd7ca78..3891cc543 100644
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


