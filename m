Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796610877;
	b=3qRpiBOt5iKn9jHTw2ocL2bicJJ5l0jiG0hmz6NpM2l9rQWAMadJT8cyxmbI2nYfwiHr
	 +z7tr8WK2zZQAUyzDQ8q4ulb6MUsjaXlg7roSB4pqPo9EI+1+eaq1ScKav5FeF1fanv8Y
	 TzPMqw00Z7/uumJcmHX7mb1L2D8gRU6lLspCk2QhWrAkXTu2RhTzWIL3cTWlanF+iD2t/
	 e06xSzP2qOQfmOi2dnfas8yfPOD2gXtxkcWDeJuxcdx8IfaxcuswHgZpQQ386L8t18axh
	 maYKlEb3eyrB4FKWZFrD4qL4lm5B34nZf1W129s619bzI2ImEGYez1+IykiCaxO80ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610877;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fQUQnhOEHfdqeXZPDU06KJiRDvJkMKciU6pGh/gK3+Q=;
	b=2QWvqzRYAJ+rvEkQWdkrjxwZ9d33lnLK4cYPiDxrNIfD7WP7koqPV3BCziTCdDhjc4E1
	 2vupa+ditnOIX+UBK7i+cHXTt8vcDREmECCoiX/twti50vCpP9XXLYCqX7An44tr56f6T
	 Hw0vPNH59JH398qjqH0P0/k2yfAQU3NyIA5HNDsmuGQcbZP4ivWBMvjepB9JaaFdgnhlN
	 D0btaIhouUIS2bdbHc6lpSsBL3hyN2v2mAZy7bbaUqc+b6pqb1LmM7Yi31G5CNXGKPoXB
	 8uspMjoCDJ4NgquZjlIzdaueyX75LLfcCX8BK5kLq/2aJmk9NWpeJrT9YNqwWsy9oEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcJp+773;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF312606A335;
	Mon,  7 Dec 2026 02:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcJp+773
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796610877;
	b=3L2FTxGuWQbhyrYeg8HCWcjCmro81D8VcTzDezr2utiRCaeQE8rvuVebjJg6wv/GUiUg
	 +NGhfvQIc0cLhccDaxMNII5DMMIwrHQ5BL87vUwxFi6YQkQ++eKYyCF1W7EzW+KaUyd7g
	 9QSnYAwcVTyD5HlXTuwFnfLnX0X+j1wXZ/6/z/xTPR3vTsLcLzcD9qZH+PJcOPuTBTwSa
	 KEt/eRAIWc4bGg0m2SqkvqV5ES18o0u8XYkHmsDy09lCF5lf6VCHHn7Z7J7plCbDqNHAD
	 1+ZeEzFN44g4498J25ae2X5nT9F40VHjldHcDGpkiGDR02bVYTaxxDzpYExWF51hk+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796610877;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fQUQnhOEHfdqeXZPDU06KJiRDvJkMKciU6pGh/gK3+Q=;
	b=18pXBKWnHSby8U6xE17d4O7BLH1vW2yxUuC0EOgd4VDMyuJ5qaHqDfYXGKsLArY+kxT3
	 IHK+DVbiD+0WlAtDAuvDm/Z8oE7Ew7Yw//ATTCQMBtb6yQli15vYus+3uxc4j7yWluLYW
	 VFAwlDVPgYkfVcgFWvy2IflZCINZH5i5n7JNu5JkkjLLsWCbJwpALSFFVlyoERYhf81rC
	 SAKfSH2qKB0N0UkR64rnaaaHZD0qBsL9bboGQV8TlvcLy3H1u1YWZMsJu3ZTkJNViBX/R
	 oz9tesZRHrzI0HVPeX4u34cNtr4s6MC9oZe64e2l+a7YIpzyC2lO0IdqBG7cOmjr0jQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 066491F00A07;
	Mon,  7 Dec 2026 02:34:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796610877;
	bh=fQUQnhOEHfdqeXZPDU06KJiRDvJkMKciU6pGh/gK3+Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KcJp+773whyrTt7RwKfyuAqUHs6VBkPkbTmhaAIWpw3CBXN+Q6F3gF9ORC/fEh7Px
	 orczWmo9ZTVncKSzyV7IAvrkjM5sTNeMwhx+wAv6dUwUq00oRvOkaFJ0bhvskCtJnH
	 Me5agndBQOFUTOtJUqmFetObUglSRQqJbF0TfPpSOaAgTYaMPz5GQM92f6J40OSVZb
	 hVnHrUQwiNiuHgs62hNe6fKGoeHviUFYSi8EXkwTBVRiThp2xL7G6sH9kW+CWKzUpI
	 SVjIsxk9lNY1xOVDzZb3GYa9c7sSDcnnG6g8ut5k3Qd1N5mFFYSYClMTbI68b47Wbd
	 ylPcxDh1cGEAA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 87BF950A5E;
	Mon,  7 Dec 2026 02:34:36 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 11:34:02 +0900
Subject: [PATCH v34 02/16] ALSA: pcm: report partial progress under the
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
Message-Id: <20261207-fix-virtio-snd-recovery-final-v34-2-819b5b30b259@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796610870; l=4350;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=JAzzU6UMMPkZRF5hCKyWehg4feDhLCZPIf6JKsKVcMk=;
 b=D9fWz0QBUKx3PEZSF5y8S0BfKZfihcK/7rJ6rtSNhCKk9m1DabQ8JceE+GMhxdsRh+30jHG2F
 Fk+18gH+zNmBIVbgZfwBxYkjkIN+MSS/uhwRsNVRRn3Q7IZneRgfPEv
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

Assisted-by: LLM
Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 include/sound/pcm.h  |  1 +
 sound/core/pcm_lib.c | 40 +++++++++++++++++++++++++++++++++++++---
 2 files changed, 38 insertions(+), 3 deletions(-)

diff --git a/include/sound/pcm.h b/include/sound/pcm.h
index 92ff263e74793..81d94522a4ef9 100644
--- a/include/sound/pcm.h
+++ b/include/sound/pcm.h
@@ -1209,6 +1209,7 @@ static inline void snd_pcm_set_sync(struct snd_pcm_substream *substream)
 int snd_pcm_lib_ioctl(struct snd_pcm_substream *substream,
 		      unsigned int cmd, void *arg);                      
 void snd_pcm_period_elapsed_under_stream_lock(struct snd_pcm_substream *substream);
+void snd_pcm_progress_under_stream_lock(struct snd_pcm_substream *substream);
 void snd_pcm_period_elapsed(struct snd_pcm_substream *substream);
 snd_pcm_sframes_t __snd_pcm_lib_xfer(struct snd_pcm_substream *substream,
 				     void *buf, bool interleaved,
diff --git a/sound/core/pcm_lib.c b/sound/core/pcm_lib.c
index 3d2db8a575a37..72259cd4b48fc 100644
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
@@ -1918,6 +1924,30 @@ void snd_pcm_period_elapsed_under_stream_lock(struct snd_pcm_substream *substrea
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
@@ -2401,7 +2431,11 @@ snd_pcm_sframes_t __snd_pcm_lib_xfer(struct snd_pcm_substream *substream,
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


