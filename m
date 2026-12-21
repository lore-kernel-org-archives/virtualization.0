Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797815615;
	b=0hqmPOOKdSTmmTzTxBhy98TuCc190PnD+JZh/QaIL0DauujN0nlv8m4szTClRMjASKD3
	 E71hcJFADY3et27JDeRJNs8dwL4l6cimDBgNoJnI+CwyxzOQlIbpQ8A4LfzBxAkSGIqo4
	 X8SI3IV4mO2iGGoxAl8HzUyiofYymM+qASJybdX11r46cHUjpc17DUY3ruimkHVf9jiZu
	 lOtS6Eocay8m4inHmmdc7ZCwkpyJxXbrhAulJbqBX2ADhDIZ2DW41R2eZBRlIOfLPyRKi
	 g4oBN8cU6WRZDCDF8DqP26GSlPPjV+xbpA3hua1xlz46iTDgP3Y6YBxGxaYGilbj5UA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815615;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qO47s39N3mdmrwQay+tx72J7jr45PkWBTdHB1vF0h5s=;
	b=RlC0MIF7EMsWyDRRG8EdfpngqeWzWG15hK179V2/0STRmk2wS3LFaxnP3i/Rjg2/fxpm
	 UFCNO7VVrMHx+G1VZ5cjy4z2zbN0206JucIjwjsnlhGyMuu+AWJds6ityRU6752h1WJ1g
	 gV9bDrI0pU7t/+zSNKobBJw1o6bbx7ljIbQnRntUw0k5M9Y6Cg4+bIUwyEaqg0ZcQrgZ/
	 CjI2+6o0HhA1pE31xbrC0caEDSbUbSZHxaM4Kwnu0BxCgNEcSaDcXoUW2iKxUe1LMstsV
	 UkU1uGK4QRhNGTKFMs+pCKLScSRfzDQpNkwrhlR++WIXvZO5piaxKDk6h457e+aOdJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0qSWL8j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11AD6606A685;
	Mon, 21 Dec 2026 01:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0qSWL8j
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797815614;
	b=ErYaMSwFTuwbSLUYrsh0MYu4VVA6f0l5Dailh0xJ3FZyzctEQvGwAdI6Zk8GIL6rKNcQ
	 kYAaNw+9h8GgENrfjw2ywJ7KPW2tK6hIy7Z9SXNFQ3zipw9djbzhUnwQqS9GK+nQ6v2pn
	 kIgVQ6yJTl4vGX/dchntiNKDZw4WCe8+SPsFLXHr8VJqxmRc5SNYQfgEDXnAl/zr9AvNN
	 K+4Hem+RD1N7ITuQWvIQlgE2JDtWgRXrRJj1AgsF1i22m5eX5QbkGg/0KlgNreQPjdbbn
	 vr0Pj/GJkiVFNIRvox2xAwZmBZL9CSz4wxp0FylaEw870rtgrhhN+PeHefyyETFCtWQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797815614;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qO47s39N3mdmrwQay+tx72J7jr45PkWBTdHB1vF0h5s=;
	b=S+FWLF9PbuDLFtE+8G34tB7EnjIpxJxtmR+QrPXcixBC7sPvywHQbotPc0VxCLOGKp6L
	 z6fcA92irCECIjGaBWHzFGylJt5+BTIGaRKNz3gA2WRC1PSQ+cM7AVbNMAyUKmv3OuSUI
	 8VapYSFyzysgC2SY/ufJswfq2WGtBs9wP/D5ZHPzYTnW4hPK6a8PYGRYcG8t4TODs1yUQ
	 RKONdTTp1UDgRFdvVk7qS7x2bM24HZuD6cnMarVTKpu6gNp9um5yeVXD4SDQ6QevSom9U
	 eBAd1suvP9PKnjbvwsQDkjapS91zS0p0YxU2JxAgpkCIKaNMS4MYVhBKPOJ3QCaj6iQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DC8811F000DA;
	Mon, 21 Dec 2026 01:13:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797815614;
	bh=qO47s39N3mdmrwQay+tx72J7jr45PkWBTdHB1vF0h5s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=k0qSWL8jfojJhdE85gWTxurWrRX18JHArzfRQpkNov8zyGI5fxc+PeVSDNZHn31XC
	 iBzdlHegQKfxHbia7jghUAglWV/BpDKtzjmZVRM3vPX179h5/2zOfkVScjZvPyTM1w
	 3tQ0+eS/QYy/hlYDufnP6oF/TFjZsaGl80cPLlCgu0kQwstEJOcpcm1O/nrkxWpbJG
	 7aKJOEZmG4f3RkGvwJ+/GZQD0poo9H6QSM1PZtYiM8IdNGYkekVvVjhWlwPmUyXLnn
	 MIc8xcOT/T8VVKxeLkgu5//ABhwv5VvmHtygJoebwHECwvddKpkOmv+va8OuTuaKEy
	 mZgKJwGDdN4ug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 66B2055E96;
	Mon, 21 Dec 2026 01:13:33 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 10:13:23 +0900
Subject: [PATCH v36 02/16] ALSA: pcm: preserve pending sync_stop requests
 during cleanup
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
Message-Id: <20261221-fix-virtio-snd-recovery-final-v36-2-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
 perex@perex.cz, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, 
 xuanzhuo@linux.alibaba.com, anton.yakovlev@opensynergy.com, 
 linux-doc@vger.kernel.org, linux-sound@vger.kernel.org, 
 virtualization@lists.linux.dev, Joonho Lee <mynameisjune111@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797815610; l=4610;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=o+M8A4TGzhH/FK+XbGICmE1Hn+RdAY4mpJ8DNKvIrq8=;
 b=nIHQJow0lv6YbXkORHSPPGO6TXUWAMGyj+ZEVfcfWBnDhwZ1mCb9gA1M23hvj6QNRLKSfDKZX
 8D68yDQqnu+CuGLqPGCkzU9eImDAVJalyHGfs1iIaSSN2X69E8b1AKw
X-Developer-Key: i=mynameisjune111@gmail.com; a=ed25519;
 pk=wqkZdvfcC8g8fDi6f0Y58LlaXIo+ubf6Y/9Lr9yhshc=
X-Endpoint-Received: by B4 Relay for mynameisjune111@gmail.com/default with
 auth_id=1508
X-Original-From: Joonho Lee <mynameisjune111@gmail.com>
Reply-To: mynameisjune111@gmail.com
Content-Transfer-Encoding: 7bit

From: Joonho Lee <mynameisjune111@gmail.com>

A stop request can arrive while the previous stop is being consumed.
Exchange the pending flag with zero and provide
snd_pcm_request_sync_stop() for producers. Expose the buffer access
gate to drivers. Avoid a second XRUN transition when the ACK callback
has already reported one.

OpenAI Codex assisted with the implementation and commit message.

Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 include/sound/pcm.h     | 20 +++++++++++++++++++-
 sound/core/pcm_lib.c    |  2 +-
 sound/core/pcm_native.c |  9 ++++-----
 3 files changed, 24 insertions(+), 7 deletions(-)

diff --git a/include/sound/pcm.h b/include/sound/pcm.h
index 92ff263e7479343b0c06d347392e2918de59f569..9f6dd73bc0669788077c6bd4b4c82194938d79e7 100644
--- a/include/sound/pcm.h
+++ b/include/sound/pcm.h
@@ -417,7 +417,7 @@ struct snd_pcm_runtime {
 	wait_queue_head_t tsleep;	/* transfer sleep */
 	struct snd_refcount refcnt;	/* refcount for draining, etc */
 	struct snd_fasync *fasync;
-	bool stop_operating;		/* sync_stop will be called */
+	unsigned int stop_operating;		/* sync_stop will be called */
 	struct mutex buffer_mutex;	/* protect for buffer changes */
 	atomic_t buffer_accessing;	/* >0: in r/w operation, <0: blocked */
 
@@ -705,6 +705,24 @@ DEFINE_LOCK_GUARD_1(pcm_stream_lock_irqsave, struct snd_pcm_substream,
 /*
  * helpers for restricting hw_params / hw_refine changes
  */
+/* True while an exclusive PCM buffer operation has closed I/O admission. */
+static inline bool snd_pcm_buffer_access_blocked(struct snd_pcm_runtime *runtime)
+{
+	return atomic_read(&runtime->buffer_accessing) < 0;
+}
+
+/**
+ * snd_pcm_request_sync_stop - request synchronization before the next setup
+ * @substream: PCM substream with a live runtime
+ *
+ * Requests coalesce until snd_pcm_sync_stop() consumes the pending bit.
+ * A request made after that exchange remains pending for the next call.
+ */
+static inline void snd_pcm_request_sync_stop(struct snd_pcm_substream *substream)
+{
+	WRITE_ONCE(substream->runtime->stop_operating, 1);
+}
+
 static inline int snd_pcm_buffer_access_get(struct snd_pcm_runtime *runtime)
 {
 	if (!atomic_inc_unless_negative(&runtime->buffer_accessing))
diff --git a/sound/core/pcm_lib.c b/sound/core/pcm_lib.c
index 65562a86133fca8198f271e20261ec84b099d68f..6ffa350668cd82a9c739a6fa0ab66fe6bdb31b56 100644
--- a/sound/core/pcm_lib.c
+++ b/sound/core/pcm_lib.c
@@ -2265,7 +2265,7 @@ int pcm_lib_apply_appl_ptr(struct snd_pcm_substream *substream,
 		ret = substream->ops->ack(substream);
 		if (ret < 0) {
 			runtime->control->appl_ptr = old_appl_ptr;
-			if (ret == -EPIPE)
+			if (ret == -EPIPE && runtime->state != SNDRV_PCM_STATE_XRUN)
 				__snd_pcm_xrun(substream);
 			return ret;
 		}
diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index e84207e7d788da61fb940c5b8ff12b556c2f0273..c29f3f4fad202633f3b09e1fc0d2be1a6bbf00b5 100644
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
 

-- 
Git-157)


