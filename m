Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797082953;
	b=hKj4UBAUKQLC8FybcKibImtg0AP3pSw0ekwMwVWliVzNpaHQPqi+EL2RdzoBpw+UXzZB
	 a3LzG3/P3qdw2Pi/Fr0o7bEdeW+Ui9al24wo4gC6k7xywTzgAPmlS16GfOfLY2+ppL5pM
	 yX9N7w2nMFDw/oPNyjR1HXmqqaooB+4ZjlxgaHw2HKCqlr4p/dC2gQVqVpgbHHA0rH0lL
	 0UT7g8eiuibJzxvv7nza0X6S8XomFNOyOmGrbT7o0EmsVaEuUXAWkop4LG56uZAlsL4TJ
	 9j2MYY70+zk0WC18QIzXajWiuSkIPIjrvmBoYG1Pi6qm4Ut9EoyR1nyHzbKdOXlikeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082953;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z76JPV0Qu3tC5FlCq5+V6Q05LxlGal4mX46eaAGJHYo=;
	b=PpHdwwmzkvPJ9/n3pbHnuXr3dDjVMA90470jZjrGcOXfc/wS0tqUfM++58FQYVmFaBQJ
	 p9/cr2A3Fi9Eic914J7mRda0AYFgEFoM1UlPEN4pBFnf971JdkXA058tZWKWmhUgSDxSD
	 c9Fc1KQjDNvaPf/J+XT9yysXqF8BdoRfw7nqlYX6vRpG4WSu7HuEC6sio1A9WuszQUdth
	 mYwNiEZeh60QBF78g+7RZDOsoQMKnkjOyFJeQ3WFWwTCxnIq9vkXsMdm0qdO11Zz85iKL
	 vop0azQ3LQehW7442rQjjs6rRH94PlCn+Ffy9Yg7QmXHnIaoNE42RIOprgnxSVzu2QA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ubj95JhZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76FFB606A33F;
	Sat, 12 Dec 2026 13:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ubj95JhZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797082953;
	b=VC6P/Xy+n+6FDNgXou39rXRp3nRlnb/uESv488aVP8vaK5eKPRBrJ66UWB78OZAY1pNH
	 oJergMJ8Wsz9nPSx02U/Z9sD8g+oMjx5scttGSuf09BbFfqQNkkZVK5tnAY2bZw8t1gtI
	 aLrxT3C77Whl70qyry47fBTWU0kVKahhHLtQWSTXWOx4vyswIeVUfcWjaP1hMAS8dYqgz
	 vrX+mVSmlCILIru1XcXYDeKVw4MLqr9bJfBfUvajSbhIUfKlDJgh8oumuuWWYfKWHmRwC
	 WB3Aa0OePxB4Hlsaei0AGeTiuHst/aIxgvP27e/LT1lvKeFixj3d9424CeV9bzPU2yg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797082953;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z76JPV0Qu3tC5FlCq5+V6Q05LxlGal4mX46eaAGJHYo=;
	b=BSUuHKYXHnp8u54dodeut+7YM629995qS5D7rewpw+9mgMdqiTeeBRp0XQpGOj9T5QOq
	 dnXaogSJ1OdKh2ehr9Os+OE2fR3uPzlYyXR44y3MDs4cQwXlqF5cBIHKnlJ9OCnlwkVgY
	 r2HmWB8JLe2hsamQNlX82jEhXHaik3e5HLakhPZnxQ44W3zQGSyeInODMQmXdQIbdug5B
	 5KKNA84r57UKi9YUsjYOV15IyhQIgLR2xkPSHKJDTei7xfqX6YA065/UAo3vhRvJDzCQ3
	 8e85Ns4IviyhDSLUhHPfB6gPPUt5+lWU7lcrkwNM7h8bXY644fVfAFVDl+AqCZdML0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 125531F01564;
	Sat, 12 Dec 2026 13:42:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082953;
	bh=z76JPV0Qu3tC5FlCq5+V6Q05LxlGal4mX46eaAGJHYo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ubj95JhZENf1O/uVLLAjxXCq8MnQfR/sQIqN33BdewhKNwB/bP7ll+TTjFCfmZqET
	 CmwG96ulhVh53aXZjApeRSO9GmyTkBE3oIvf47hew1dDTob3LEJdgOeY28vS6x4IPJ
	 hGu1oUMOvwRmMmHbhowuEV363TQOVTMZnb4bA8zEPoOelLOb0gLRAQeIdxIEaa+oN4
	 nS2AxQYmmsynU+eMgLPjMTlV6fNwew07TBwtnM2ONoGv+6aLyO2XGwg5qlT6Q5s7Vq
	 xUuli2Vw/Tysblce6OKnVTtm/gn6VhcKuOT08B9blFGG7Q1lC4qFNV0J8qs0MS7Nwi
	 7ZJ3nT2SOf3Jw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 97BE852EA9;
	Sat, 12 Dec 2026 13:42:31 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 22:42:11 +0900
Subject: [PATCH v35 02/16] ALSA: pcm: report partial progress under the
 stream lock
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
Message-Id: <20261212-fix-virtio-snd-recovery-final-v35-2-01f61ec0cdbd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797082948; l=5087;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=FGQwgt3+ww6AmFwpU1YKMXluDwU2cUzM7QiQSU2Xots=;
 b=qUwcMYKgdOwAOAta7TWbmj11I+CF2TLQoTPw4+odb8FU8dlGkajrMP6B9Z+/GLVggub6zjl3Z
 ZfpTIZ3voacCqLB48hMZA8vgkSj9AZ4ZaXqIH+H/edXIJfWk8vZ0ELz
X-Developer-Key: i=mynameisjune111@gmail.com; a=ed25519;
 pk=wqkZdvfcC8g8fDi6f0Y58LlaXIo+ubf6Y/9Lr9yhshc=
X-Endpoint-Received: by B4 Relay for mynameisjune111@gmail.com/default with
 auth_id=1508
X-Original-From: Joonho Lee <mynameisjune111@gmail.com>
Reply-To: mynameisjune111@gmail.com
Content-Transfer-Encoding: 7bit

From: Joonho Lee <mynameisjune111@gmail.com>

Allow a driver to publish subperiod progress under the PCM stream lock
without generating a period timer notification. Use the ordinary pointer
update, XRUN and wakeup path. Capture DRAINING can publish its final
tail while playback and other inactive states retain their existing
behavior.

Handle capture DRAINING separately in the state update: a full buffer is
still readable capture data, while progress beyond the buffer capacity
is an overrun. Playback continues to finish draining when its buffer is
empty.

Refresh capture availability after the unlocked copy and application
pointer commit while DRAINING. A final tail can arrive during the copy;
subtracting only the copied frames from the earlier snapshot can
otherwise finish draining with unread samples left in the ring.

Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 include/sound/pcm.h  | 12 ++++++++++++
 sound/core/pcm_lib.c | 42 +++++++++++++++++++++++++++++++++++++++---
 2 files changed, 51 insertions(+), 3 deletions(-)

diff --git a/include/sound/pcm.h b/include/sound/pcm.h
index 92ff263e7..bb54646b7 100644
--- a/include/sound/pcm.h
+++ b/include/sound/pcm.h
@@ -705,6 +705,17 @@ DEFINE_LOCK_GUARD_1(pcm_stream_lock_irqsave, struct snd_pcm_substream,
 /*
  * helpers for restricting hw_params / hw_refine changes
  */
+/* True while an exclusive PCM buffer operation has closed I/O admission. */
+static inline bool snd_pcm_buffer_access_blocked(struct snd_pcm_runtime *runtime)
+{
+	return atomic_read(&runtime->buffer_accessing) < 0;
+}
+
+static inline void snd_pcm_request_sync_stop(struct snd_pcm_substream *substream)
+{
+	WRITE_ONCE(substream->runtime->stop_operating, 1);
+}
+
 static inline int snd_pcm_buffer_access_get(struct snd_pcm_runtime *runtime)
 {
 	if (!atomic_inc_unless_negative(&runtime->buffer_accessing))
@@ -1209,6 +1220,7 @@ static inline void snd_pcm_set_sync(struct snd_pcm_substream *substream)
 int snd_pcm_lib_ioctl(struct snd_pcm_substream *substream,
 		      unsigned int cmd, void *arg);                      
 void snd_pcm_period_elapsed_under_stream_lock(struct snd_pcm_substream *substream);
+void snd_pcm_progress_under_stream_lock(struct snd_pcm_substream *substream);
 void snd_pcm_period_elapsed(struct snd_pcm_substream *substream);
 snd_pcm_sframes_t __snd_pcm_lib_xfer(struct snd_pcm_substream *substream,
 				     void *buf, bool interleaved,
diff --git a/sound/core/pcm_lib.c b/sound/core/pcm_lib.c
index 65562a861..1626dcc55 100644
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
@@ -1920,6 +1926,32 @@ void snd_pcm_period_elapsed_under_stream_lock(struct snd_pcm_substream *substrea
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
+ */
+void snd_pcm_progress_under_stream_lock(struct snd_pcm_substream *substream)
+{
+	if (PCM_RUNTIME_CHECK(substream))
+		return;
+	if (snd_pcm_buffer_access_blocked(substream->runtime))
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
@@ -2403,7 +2435,11 @@ snd_pcm_sframes_t __snd_pcm_lib_xfer(struct snd_pcm_substream *substream,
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


