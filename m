Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797815615;
	b=OFQzMvflue6A25QwT0LGpFRgG7ILuqhKz0No5eeSpMaWr8M3Le237UxCc6+heAPdm3oo
	 HufQY037MHOw1BkmMYjXxlpa8W0akwDlHqEj8+8h45Zll+ON7mGKDX8PX4wBTasqwLfF3
	 80QkCWFY8nT1vQSm0BULCqO0g0oXGfscor82itvz+Q4eiV066gr0kuqVlF9UidX9Oflyx
	 Nuv9DWN3TqEZuL0/QqzJdixi0wW5dixHcrWR6l4F63LfqsjeX1qf0Gbmn8AmTfd5P5GYG
	 YwDoWLNV9PgHRLwTC6fsTPDc9xxAac1Pg/qnhmFAkwm2XkqAerLYcGbdUPsil9uxoxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815615;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CfPSMex0xoaqo8fDW+8p2HBRtBFQdDp/y75X2eE0Obo=;
	b=Pm2tCPBGd61yB2O56Zi9YTtTd6mjWMvAQeNNX6fMBCevszoC4hJmUqXf/tUeRxkbe1WQ
	 dCqsCYgPazNOOb0KhnicpD+LY9y7aFcmBYJXGMjkTF4HMTS9QuXD7Cl4b3RdK3HtLu/UN
	 uiNGPDKjLJ2b2OanwHrzN3Iwzti2wOolPlCd/bQBbeOd9KOl6ah+Ecn7PrrFs9DrreJkK
	 mCr6TEAviVKWKieNkSjG7e/03IE/DncQK0x9FSXqzg6se7pVj/TJbWPWOVt9ogbDbwq6H
	 eKyzMGT/VADb/7Y4RxdAQCYgIh5mMN3o2cTyTTQOobWnXisbPQz8Li9U7Cone4P3CvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gr33b+nN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F57606A684;
	Mon, 21 Dec 2026 01:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gr33b+nN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797815614;
	b=qZ4CPQiWbsMDWuDihqfCSpVo80X+3vbm1Jn4/SlVnIfgUu8TQuB0NCUgJCUH3sNSFZLS
	 RwNu5ir3frygrBHdww6gpyiHiTo3mbCg+asQrXkNGIcnRZXu+3Hpydki1fUfyCczmk+nT
	 3vEUOthlU+Mhb8IHVMgpf1fD+tFw1cT0xM20ZENVOpTCs5US+lng4GyRMZXlRBPXijAqG
	 niwxkUuK8IjBLOvcFmVfUL+9eBPIXtpNXlCKyNZjfG6QYwPFBWW/JH189tD9TrTskdHY9
	 2xer/CUgBv6w2qwS8d2guCTv84mmqYRv0kUHpJHDEHB947jeREo2/y8bN1ghdSqvR2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797815614;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CfPSMex0xoaqo8fDW+8p2HBRtBFQdDp/y75X2eE0Obo=;
	b=leQlBQWguPOgX1UiRZVfIQuk8XbDz0EzNXl1qQ9odSJsMGUazpIZ3AmeWn3c3iwtk8n8
	 VKsAJlC/LJf4nLx1XZBRv6fC5n/4Czf1ptLhMWGN3rc17CKY5lp2RyY3iyiG+Zi/QnS9C
	 9mE/tYJw6wccGNjvJLQGRM3Q0DU6s+zWAX3bf7RVRqtIb0KDIQDpRErU/MIFgaqOL8uQy
	 vryHDzj2ZTemQ2XYIlESxW/0pVjPw/4pIkPcxVF8/QRHBeNZ1cAMhKA5veztiKnem4BGY
	 5LgLkEXg1wc++Orbuef95WZnuorvu2GbGU+FWPLkL2iOleJDIzd8Rf7+w51kNaR2F1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 275311F000DD;
	Mon, 21 Dec 2026 01:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797815614;
	bh=CfPSMex0xoaqo8fDW+8p2HBRtBFQdDp/y75X2eE0Obo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gr33b+nNaovMpWtVlIdXdZy0rL4w0VvVZjKsfMYIVdhN2FTw750M8zw5adOtU9mH3
	 qm6t+tnx0IPb+SF/x7YjgWVhyHe1MO5r/5c4wS96uR/x/h677r1cIvNKT2T3CtnTTI
	 OwryhPXG7Vng6uHnPk2HjNBPBfUzRJyuol8T9KXtd6H4vgT0GEteMqDu+/Mn84A6ZW
	 R/g2qK76UJdEgvivCPSdSU/KaVV7aOdzmqB1QmhYukFvIzu/2j1UbRD8UJDNQb4xvW
	 ZAzlzvcvyoXeHZlnAZlhJnvROYwx0zv9xt58JphoZEZIbCzKnoZECeEEtaQvOvY5to
	 9Lkq/NTu6IQNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A23AF55E9A;
	Mon, 21 Dec 2026 01:13:33 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 10:13:24 +0900
Subject: [PATCH v36 03/16] ALSA: pcm: report partial progress without
 ticking the timer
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
Message-Id: <20261221-fix-virtio-snd-recovery-final-v36-3-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
 perex@perex.cz, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, 
 xuanzhuo@linux.alibaba.com, anton.yakovlev@opensynergy.com, 
 linux-doc@vger.kernel.org, linux-sound@vger.kernel.org, 
 virtualization@lists.linux.dev, Joonho Lee <mynameisjune111@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797815610; l=4534;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=nBCM+Y84NCdE+FKA560tIoP3MIpzWQxWfOq5AsZWLwY=;
 b=6dqjCMe6j5l/gd6qe895yRMWrhpkyDFkA+UcK1Zu3mVuYZOta5AuUIfmZ7sKaYQVKTGHOsftf
 oHD8Di/NK6YAAejDDq7aEHxbtN8hoESS4Ub3FwBUa1QwsYCnQhdMZIJ
X-Developer-Key: i=mynameisjune111@gmail.com; a=ed25519;
 pk=wqkZdvfcC8g8fDi6f0Y58LlaXIo+ubf6Y/9Lr9yhshc=
X-Endpoint-Received: by B4 Relay for mynameisjune111@gmail.com/default with
 auth_id=1508
X-Original-From: Joonho Lee <mynameisjune111@gmail.com>
Reply-To: mynameisjune111@gmail.com
Content-Transfer-Encoding: 7bit

From: Joonho Lee <mynameisjune111@gmail.com>

A capture stream may have a final short transfer to report after STOP.
Allow the driver to update the pointer and wake readers without
counting another period. Keep a full capture tail readable, refresh the
available count after a read and avoid inferring extra wraps from
elapsed time in capture DRAINING.

OpenAI Codex assisted with the implementation and commit message.

Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 include/sound/pcm.h  |  1 +
 sound/core/pcm_lib.c | 45 +++++++++++++++++++++++++++++++++++++++++----
 2 files changed, 42 insertions(+), 4 deletions(-)

diff --git a/include/sound/pcm.h b/include/sound/pcm.h
index 9f6dd73bc0669788077c6bd4b4c82194938d79e7..95a6241081393fefea4826a493fe24274463f8ef 100644
--- a/include/sound/pcm.h
+++ b/include/sound/pcm.h
@@ -1227,6 +1227,7 @@ static inline void snd_pcm_set_sync(struct snd_pcm_substream *substream)
 int snd_pcm_lib_ioctl(struct snd_pcm_substream *substream,
 		      unsigned int cmd, void *arg);                      
 void snd_pcm_period_elapsed_under_stream_lock(struct snd_pcm_substream *substream);
+void snd_pcm_progress_under_stream_lock(struct snd_pcm_substream *substream);
 void snd_pcm_period_elapsed(struct snd_pcm_substream *substream);
 snd_pcm_sframes_t __snd_pcm_lib_xfer(struct snd_pcm_substream *substream,
 				     void *buf, bool interleaved,
diff --git a/sound/core/pcm_lib.c b/sound/core/pcm_lib.c
index 6ffa350668cd82a9c739a6fa0ab66fe6bdb31b56..831a675511eed8d6a629b5b3465047c8d0d2e0e5 100644
--- a/sound/core/pcm_lib.c
+++ b/sound/core/pcm_lib.c
@@ -215,8 +215,14 @@ int snd_pcm_update_state(struct snd_pcm_substream *substream,
 	if (avail > runtime->avail_max)
 		runtime->avail_max = avail;
 	if (runtime->state == SNDRV_PCM_STATE_DRAINING) {
-		if (avail >= runtime->buffer_size) {
-			snd_pcm_drain_done(substream);
+		if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK) {
+			if (avail >= runtime->buffer_size) {
+				snd_pcm_drain_done(substream);
+				return -EPIPE;
+			}
+		} else if (avail > runtime->buffer_size) {
+			/* A full capture buffer remains readable while draining. */
+			__snd_pcm_xrun(substream);
 			return -EPIPE;
 		}
 	} else {
@@ -375,7 +381,9 @@ static int snd_pcm_update_hw_ptr0(struct snd_pcm_substream *substream,
 	if (delta < 0)
 		delta += runtime->boundary;
 
-	if (runtime->no_period_wakeup) {
+	if (runtime->no_period_wakeup &&
+	    !(substream->stream == SNDRV_PCM_STREAM_CAPTURE &&
+	      runtime->state == SNDRV_PCM_STATE_DRAINING)) {
 		snd_pcm_sframes_t xrun_threshold;
 		/*
 		 * Without regular period interrupts, we have to check
@@ -1920,6 +1928,31 @@ void snd_pcm_period_elapsed_under_stream_lock(struct snd_pcm_substream *substrea
 }
 EXPORT_SYMBOL(snd_pcm_period_elapsed_under_stream_lock);
 
+/**
+ * snd_pcm_progress_under_stream_lock - Report progress without a period IRQ
+ * @substream: PCM substream
+ *
+ * Context: PCM stream lock held, with no driver pointer or trigger locks held.
+ * Updates the pointer and wakes readers for partial-period transfers. Capture
+ * streams may report their final tail while DRAINING. Unlike a period
+ * notification, this does not imply an elapsed period or tick the PCM timer.
+ * The same pointer, trigger and timestamp callbacks may be invoked.
+ * Drivers must serialize buffer replacement against this notification.
+ */
+void snd_pcm_progress_under_stream_lock(struct snd_pcm_substream *substream)
+{
+	if (PCM_RUNTIME_CHECK(substream))
+		return;
+	if (!snd_pcm_running(substream) &&
+	    !(substream->stream == SNDRV_PCM_STREAM_CAPTURE &&
+	      substream->runtime->state == SNDRV_PCM_STATE_DRAINING))
+		return;
+	snd_pcm_update_hw_ptr(substream);
+	snd_kill_fasync(substream->runtime->fasync, SIGIO, POLL_IN);
+}
+EXPORT_SYMBOL_GPL(snd_pcm_progress_under_stream_lock);
+
+
 /**
  * snd_pcm_period_elapsed() - update the status of runtime for the next period by acquiring lock of
  *			      PCM substream.
@@ -2403,7 +2436,11 @@ snd_pcm_sframes_t __snd_pcm_lib_xfer(struct snd_pcm_substream *substream,
 		offset += frames;
 		size -= frames;
 		xfer += frames;
-		avail -= frames;
+		if (!is_playback &&
+		    runtime->state == SNDRV_PCM_STATE_DRAINING)
+			avail = snd_pcm_avail(substream);
+		else
+			avail -= frames;
 		if (is_playback &&
 		    runtime->state == SNDRV_PCM_STATE_PREPARED &&
 		    snd_pcm_playback_hw_avail(runtime) >= (snd_pcm_sframes_t)runtime->start_threshold) {

-- 
Git-157)


