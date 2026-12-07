Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796610880;
	b=ewO+boMHgxNWMtX/ovFpuIBxWe6Rap8KYPgou8t8TrYowcxsacYxXnITPaflYfEhhSs0
	 +GEYfwY616uvNoAT/Y/DWEbQn99Cdsc5ut2q0a1N2qpwXjL+EPOH5ScIiHS0GJagHQ7iW
	 EjgLetzt2IBPFNh8bDl0Bo1Wx6OLgSRXbsWg/gDqEJZ3Q798CQ3AfEOfyKcxa5WJmpKtS
	 RcrKpS9cD2fsXLyPsAeRKf/8KEVgfbc3ZgVEpnH3hNrWeEfEpKc8ftHFT0yb9XH59+Pkj
	 MTIYGZBcSvu9Ywc1LNoPhyPUKesMy3rrjzcp8lLeY6WhxiTifMmWWM5V8DANEyGKQ1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610880;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jN9czKaFhJcx4soYX7QwwxM0DnPSeywc9eQMzz89xBs=;
	b=21kDbd1ad0zZXiYMchrSs4TOHzIoHfa0d/IutY6ZIjK61Ynf+QkyHgVrDUt1+M/XXCyN
	 SFZ8S9AjOwkZwO0YFyoNkO0KxgQcQ9vnxORYF+hf6WBUzaySLpahbHc+nB+FZw++PPSC5
	 cyJ1XpZZYp1omKY8TuDDHDMLSaP+L92KTLIofnwKXBdAy8Mq3eNB7daOpAdjpOCuaLe0q
	 MaMyH2lms9LLQN89qGiMnyZpXnFhYqXLqzZJ5szOBUS/1F9scBQDDlY81qIJliq1NovA0
	 LYWoHAZ6BDsSakuLj1Zw+LHuxBR7VluHGdWbEyXkwqxJnttdegGV0sBjNC7d0fOe7+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OiC+TO8/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7AC4606A69F;
	Mon,  7 Dec 2026 02:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OiC+TO8/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796610880;
	b=PpPx6d3Ttt2KqsjlelSO29mPREdu//2HR2gUNdjUmloJop3kA2PIpw0EMVGEkmRmQVqn
	 pzkq/MgnP8Li/Q92pjsPNonWR1/P2hUydRDTDyvWsdjzB4YyyQ/j1vCsQn371jx8kh3LG
	 Pjm2stJMnADtQQL27NxUMVGtUumZkE24SLqYSw/mNsp7QWcsnpRyU3zKgv0ITL4XpRhN6
	 Pkr6tF7+bLGHyuXzaCKn0eKwv6RzvIN9/2GfES1q7kvOjyXAJogdqTe6UhFRLTBzjyiZ1
	 V9u35RVaDwlYJHIySj9qdh4eGuBGKFzKeZpFJCvtql8uJjCV/ONO8vQynle6OsXCO8w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796610880;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jN9czKaFhJcx4soYX7QwwxM0DnPSeywc9eQMzz89xBs=;
	b=0E+VvoOIqPvVW2RMrN2dmWDs8m6wvmw3HriWyOr7vGKqImZjFlPukbU1fjjzOW4MQwZX
	 iw/9P8zl7fmJy8llhRWUxM9lXG3jxrMH42m0Vcqshh2xPMIxXrLgbVWfLuCYomxB15mTC
	 zSojNow/uxISAq26zJjd5b6I2vg0Bx1cQeEa3O9Yz8vBRnoHo/SwoML/QosF6BeuaG2L8
	 EKvn3nnPairgyMmEJdFI+tbNLYGIT7IMD/hAHRTaxzT0fhvJXMjYz7bYIJi2fXgmy+PSX
	 auEc9XrVeleoDA+Z987Qck0JhHvBeb8h+BNwD2BiW3PdMRmp8hPKHhWLLTa/hEPMy1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 45ACE1F00A18;
	Mon,  7 Dec 2026 02:34:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796610880;
	bh=jN9czKaFhJcx4soYX7QwwxM0DnPSeywc9eQMzz89xBs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OiC+TO8/J7mCkjS7Us77liKn9VfweSHirhFDaqhjutGgOitRzoljHR3+5ttSqB5o/
	 QdRW9pfDEqp7UUvaIe44Y7P69ygviktu+N12JAzuKKtD2QWoA3q6BLTgWHAEvGE3E+
	 AB4RuCWuOn6x2LI8MwA+KCbqToUdIyEehspXmpZm0iRHk/Pt2tWXyWAj8NHDZdpX0p
	 DGpIyYf04MQribuGEPiDn6oWm6D4iQ7T+NuoVTN1vdxjGXtUDTu0dFuzhA3eAYsBRD
	 +/XQhsXyILewn7tHDhgLxuxe50zpRHJ7AVCZC30l8nH90sNudpvBco2xcdtPBF0Ray
	 N1cVDGC2C/qnA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A1ECA50A78;
	Mon,  7 Dec 2026 02:34:37 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 11:34:09 +0900
Subject: [PATCH v34 09/16] ALSA: virtio: wait through signals for PCM
 teardown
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
Message-Id: <20261207-fix-virtio-snd-recovery-final-v34-9-819b5b30b259@gmail.com>
References: <20261207-fix-virtio-snd-recovery-final-v34-0-819b5b30b259@gmail.com>
In-Reply-To: <20261207-fix-virtio-snd-recovery-final-v34-0-819b5b30b259@gmail.com>
To: linux-sound@vger.kernel.org, 
 Anton Yakovlev <anton.yakovlev@opensynergy.com>, 
 Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
Cc: tiwai@suse.com, perex@perex.cz, mst@redhat.com, 
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
 linux-doc@vger.kernel.org, Takashi Iwai <tiwai@suse.de>, 
 Joonho Lee <mynameisjune111@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796610871; l=4589;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=JQUk5KSjyjyaKtf9DZAj0lKWmLZ20p79f4IhblDp8t8=;
 b=fsQEjLRTnWypIqL8IBQclycpWcb7LEzyJAKb1rmcRAWoaN87V/CQdxr8du0jMer5RZNhxGTI9
 BBXAVF6+8S2CKZtsG4XwretyId40p3zkH2kReIGa/Lo1oljqnXZbY48
X-Developer-Key: i=mynameisjune111@gmail.com; a=ed25519;
 pk=wqkZdvfcC8g8fDi6f0Y58LlaXIo+ubf6Y/9Lr9yhshc=
X-Endpoint-Received: by B4 Relay for mynameisjune111@gmail.com/default with
 auth_id=1508
X-Original-From: Joonho Lee <mynameisjune111@gmail.com>
Reply-To: mynameisjune111@gmail.com
Content-Transfer-Encoding: 7bit

From: Joonho Lee <mynameisjune111@gmail.com>

A signal can end the interruptible wait while a STOP or RELEASE request
is still pending. A later teardown may then submit another RELEASE
before the first request completes.

Keep both waits non-interruptible and use the existing message timeout.
Other control requests remain interruptible. Device reset still cancels
the pending request and wakes the waiter.

Keep timeout and wait results in the types returned by the kernel wait
APIs.

Fixes: 9d45e514da88 ("ALSA: virtio: handling control messages")
Assisted-by: LLM
Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 sound/virtio/virtio_ctl_msg.c | 19 ++++++++++++++++---
 sound/virtio/virtio_ctl_msg.h |  3 +++
 sound/virtio/virtio_pcm_ops.c | 10 +++++-----
 3 files changed, 24 insertions(+), 8 deletions(-)

diff --git a/sound/virtio/virtio_ctl_msg.c b/sound/virtio/virtio_ctl_msg.c
index 07df43f923f55..7de20c3da9c2e 100644
--- a/sound/virtio/virtio_ctl_msg.c
+++ b/sound/virtio/virtio_ctl_msg.c
@@ -265,7 +265,7 @@ int virtsnd_ctl_msg_send(struct virtio_snd *snd, struct virtio_snd_msg *msg,
 {
 	struct virtio_device *vdev = snd->vdev;
 	struct virtio_snd_queue *queue = virtsnd_control_queue(snd);
-	unsigned int js = msecs_to_jiffies(virtsnd_msg_timeout_ms);
+	unsigned long js = msecs_to_jiffies(virtsnd_msg_timeout_ms);
 	struct virtio_snd_hdr *request = virtsnd_ctl_msg_request(msg);
 	struct virtio_snd_hdr *response = virtsnd_ctl_msg_response(msg);
 	unsigned int nouts = 0;
@@ -273,7 +273,7 @@ int virtsnd_ctl_msg_send(struct virtio_snd *snd, struct virtio_snd_msg *msg,
 	struct scatterlist *psgs[4];
 	bool notify = false;
 	unsigned long flags;
-	int rc;
+	long rc;
 
 	virtsnd_ctl_msg_ref(msg);
 	/* This reference stays with the queue until completion or teardown. */
@@ -314,7 +314,20 @@ int virtsnd_ctl_msg_send(struct virtio_snd *snd, struct virtio_snd_msg *msg,
 		 */
 		virtsnd_ctl_msg_unref(msg);
 	} else if (!nowait) {
-		rc = wait_for_completion_interruptible_timeout(&msg->notify, js);
+		/*
+		 * Teardown must observe completion even with a pending signal.
+		 * Otherwise a subsequent open can retry RELEASE while the device
+		 * is still processing the previous teardown request.
+		 */
+		switch (le32_to_cpu(request->code)) {
+		case VIRTIO_SND_R_PCM_STOP:
+		case VIRTIO_SND_R_PCM_RELEASE:
+			rc = wait_for_completion_timeout(&msg->notify, js);
+			break;
+		default:
+			rc = wait_for_completion_interruptible_timeout(&msg->notify, js);
+			break;
+		}
 		if (!rc) {
 			dev_err(&vdev->dev,
 				"control message (0x%08x) timeout\n",
diff --git a/sound/virtio/virtio_ctl_msg.h b/sound/virtio/virtio_ctl_msg.h
index f867b9b9233d4..d84f0740fcb00 100644
--- a/sound/virtio/virtio_ctl_msg.h
+++ b/sound/virtio/virtio_ctl_msg.h
@@ -47,6 +47,9 @@ int virtsnd_ctl_msg_send(struct virtio_snd *snd, struct virtio_snd_msg *msg,
  * The msg_timeout_ms module parameter defines the message completion timeout.
  * If the message is not completed within this time, the function will return an
  * error.
+ * PCM STOP and RELEASE wait through pending signals within this timeout.
+ * Other requests remain interruptible. Device reset cancels and wakes either
+ * kind of waiter.
  *
  * Context: Any context that permits to sleep.
  * Return: 0 on success, -errno on failure.
diff --git a/sound/virtio/virtio_pcm_ops.c b/sound/virtio/virtio_pcm_ops.c
index 0bc7768340c20..26b17febf818a 100644
--- a/sound/virtio/virtio_pcm_ops.c
+++ b/sound/virtio/virtio_pcm_ops.c
@@ -20,11 +20,11 @@
  *   (RELEASE command in the ops->sync_stop()) and the ops->hw_free() has been
  *   called.
  *
- *   When the substream stops, the ops->sync_stop() waits until the device has
- *   completed all pending messages. This wait can be interrupted either by a
- *   signal or due to a timeout. In this case, the device can still access
- *   messages even after calling ops->hw_free(). It can also issue an interrupt,
- *   and the interrupt handler will also try to access message structures.
+ *   When the substream stops, ops->sync_stop() stops and releases the device
+ *   as required, then waits for pending messages. A failed control request or
+ *   timed-out flush can leave the device able to access messages after
+ *   ops->hw_free(). It can also issue an interrupt, and the interrupt handler
+ *   will also try to access message structures.
  *   The messages retain references to the PCM buffer pages until they are
  *   freed, so late DMA does not target pages released by ALSA.
  *

-- 
Git-157)


