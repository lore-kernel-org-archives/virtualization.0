Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797815616;
	b=S1Ri1Oktcsxda9o4yL7tCryLD/TCAztHtwOg34+OCvUMWbDhxxyLuNuNl/9XH5SetA2k
	 Pzn1oR7FejxoDsnPswynNcFnsaDFMY6pUBn1ZOcwK++G02IUFlnNLRCMv4kDtzDON2P2I
	 SR6MA6VxXniOyltK5hrxR/d48k+FmDid6gasy0CAmOYR7SDtHYUCbmUGkV40Sg885R0yl
	 yPISl7/VPK/aNeOnOpfQ4+56NFh+tCsr8lXk8Yc/ukW1svMNgEMRiaqHfCOcW6SwPxXTq
	 vv5T1KkaWCs8i5BYnZiuF2+kT4gJ0B9WieLjvO3TtNPZs5mcOPjhmag90ujMsNtq4Bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815616;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZKwyiNscBfuus7H8f4DvRKoM79a/MK7PM/cpz3QWQDw=;
	b=GJYmjwdjJKiogFQEvpu+mgfHq88qRt3NSZIaTOo6wiZkY/++0REL+SwI5wTX05OBUVYK
	 8AoH4txTl3y46g2tf+6XflCgU71tJFZAYAqcrO9Q9qOF6Vx2b91PVp6/Zws6H8h3WStYM
	 6x9MadUEF09/3Hvcju7hObZ5L8qpZevkRFs7KLG504V+0byV9x5DUyBbkzdg4CyWAfcDf
	 BkfWKs/ZZkboX0wX8MN9no0SJ4yKIeL709yzavWPZ6xeGiWkeV5v0AvOy4O7ZhpkZADog
	 VWFNuKHBDnvBnucvQ/GxEsWcz3uD7+G8Nw8b05UKw8/pV8lCmJioXlN/U903NnTsjjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5oqmQ6y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3488E606A333;
	Mon, 21 Dec 2026 01:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5oqmQ6y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797815616;
	b=tkD7TnpmxaVtECw6J8E4OTyPOlAfeq3UZEXcLfd5CCoil9zcmZchFWQvIideD6aHl1+n
	 DuFljtHahMmA1Fql2YTC29eI6yy8z0RXvQ5wcApbPqsINnOdfQ/uUXNLg6UEiygHwGixq
	 PvSjKbufsWm4WVcWvF++/p7ADEImzTTkQ2AJdKxrotIq/hw3h5kbZU+eLym6Fn7mwF5Or
	 D6fjjab4B69kN/kaXUwhyR6EU/gEDNVbS7jMAb9doaIDB3wMlR7KWiMNOL/QDzkiLxYid
	 z9aS+D400SZmxPzYi4AqjYdfDwr04m+SrjTdvOL1K2T3JcvQohtz3OZA2qCAsOkALhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797815616;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZKwyiNscBfuus7H8f4DvRKoM79a/MK7PM/cpz3QWQDw=;
	b=D4Kr/egMaFQqdWYogysDrHKJa2+pFnglG/H/a9v5x9ZjwwNrErFfcv7gc1AYLRhtljHs
	 OLcDIwxOFZqpBttHnQE8mn1KhXhzCuHND/QTi9XjiFyyGB+wKkKYIWo5QvsWyOHEVwlr+
	 KBpg7lex4cJK4x7TRJ319lvO+Wy3T2WcGi7t5clLyuEc3FlW6Jn5BjHsln6dyK2sOUlLJ
	 RGVHXQh31NLGuSMoiEvu9gyYz4Fx92RdcVpmMZ35EnWZnh9PB0E5VFghBhMjG3FdAYTd7
	 MGaECqhBSNj2ImxoMv5m6MpUdjIPvwWxq8TGS4S+Xe+2r9tMjh6fIbfanvAWp0YbSdQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5CAB01F000E4;
	Mon, 21 Dec 2026 01:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797815616;
	bh=ZKwyiNscBfuus7H8f4DvRKoM79a/MK7PM/cpz3QWQDw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L5oqmQ6yKrM+VuOI92pKYH3MxWqw/b6ERMhV+2vDnrbQBr6OCX2lXRw0VL+N4dn4j
	 lZ8JWDZk6yxFdMFcPK2yMgCFgyDEp6IDheklYMeBEwQwFJJyjxVzOI7iDWNDlf+8L2
	 ILrYrPhRXt3ufTpFH+juIU100gE8SC9cq7BH7UjbzvRaYUuLB52vLqJ0iODTRVtvsc
	 bf6JRdWstKXWXVWgNiUaSQRTGx87ebs8ourKJPeiehHCP/Gd/BnJINnmz6NzLt6RSu
	 tjVg/XCEgCXh6UIhSHNrnNO4VX5/IxJiTOMeGEUmwN63duzFYF288lYnNjxiNrum8s
	 h+gfrjwArgsKg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DD30855E9E;
	Mon, 21 Dec 2026 01:13:33 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 10:13:25 +0900
Subject: [PATCH v36 04/16] ALSA: pcm: let IOCTL1_RESET finish the pointer
 rebase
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
Message-Id: <20261221-fix-virtio-snd-recovery-final-v36-4-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
 perex@perex.cz, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, 
 xuanzhuo@linux.alibaba.com, anton.yakovlev@opensynergy.com, 
 linux-doc@vger.kernel.org, linux-sound@vger.kernel.org, 
 virtualization@lists.linux.dev, Joonho Lee <mynameisjune111@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797815610; l=7315;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=ZJtz7E+QFKrd4jfPCUu1AwakLXxC7Uy/5HUY/UTwcCQ=;
 b=dQLWerZThfj3zn/m4zESV6HfSVfhAN+/0QmS29ODeO53HPIp4Zex5wWet28KPj2plQi2PoZ4x
 h4QW4lOt63vBgsJsZBl08ejf86G1dL05VNxTdXcIKp39D7dQLqLVXRe
X-Developer-Key: i=mynameisjune111@gmail.com; a=ed25519;
 pk=wqkZdvfcC8g8fDi6f0Y58LlaXIo+ubf6Y/9Lr9yhshc=
X-Endpoint-Received: by B4 Relay for mynameisjune111@gmail.com/default with
 auth_id=1508
X-Original-From: Joonho Lee <mynameisjune111@gmail.com>
Reply-To: mynameisjune111@gmail.com
Content-Transfer-Encoding: 7bit

From: Joonho Lee <mynameisjune111@gmail.com>

An interrupt between resetting the hardware position and moving
appl_ptr can leave the driver and core using different origins. Let the
driver complete both updates under the stream lock and return
SNDRV_PCM_RESET_DONE through the existing ioctl. Preserve the normal
post-action path for zero returns. An earlier linked member keeps a
completed reset if a later member fails.

OpenAI Codex assisted with the implementation and commit message.

Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 include/sound/pcm.h     |  5 +++++
 sound/core/pcm_lib.c    | 31 ++++++++++++++++++++++-----
 sound/core/pcm_native.c | 56 ++++++++++++++++++++++++++++++++++++++++---------
 3 files changed, 77 insertions(+), 15 deletions(-)

diff --git a/include/sound/pcm.h b/include/sound/pcm.h
index 95a6241081393fefea4826a493fe24274463f8ef..68324a7dbbd5d0b350d92943ff79a2a16f6615a0 100644
--- a/include/sound/pcm.h
+++ b/include/sound/pcm.h
@@ -417,6 +417,7 @@ struct snd_pcm_runtime {
 	wait_queue_head_t tsleep;	/* transfer sleep */
 	struct snd_refcount refcnt;	/* refcount for draining, etc */
 	struct snd_fasync *fasync;
+	bool reset_appl_ptr_done;
 	unsigned int stop_operating;		/* sync_stop will be called */
 	struct mutex buffer_mutex;	/* protect for buffer changes */
 	atomic_t buffer_accessing;	/* >0: in r/w operation, <0: blocked */
@@ -1224,6 +1225,10 @@ static inline void snd_pcm_set_sync(struct snd_pcm_substream *substream)
 {
 	substream->runtime->std_sync_id = true;
 }
+/* IOCTL1_RESET completed both the hardware and application pointer rebase. */
+#define SNDRV_PCM_RESET_DONE 1
+void snd_pcm_reset_finish(struct snd_pcm_substream *substream);
+int snd_pcm_lib_reset(struct snd_pcm_substream *substream);
 int snd_pcm_lib_ioctl(struct snd_pcm_substream *substream,
 		      unsigned int cmd, void *arg);                      
 void snd_pcm_period_elapsed_under_stream_lock(struct snd_pcm_substream *substream);
diff --git a/sound/core/pcm_lib.c b/sound/core/pcm_lib.c
index 831a675511eed8d6a629b5b3465047c8d0d2e0e5..d07a27386fe4f4ea899ea4c3308bed4884d9dc39 100644
--- a/sound/core/pcm_lib.c
+++ b/sound/core/pcm_lib.c
@@ -1770,14 +1770,27 @@ int snd_pcm_hw_params_bits(const struct snd_pcm_hw_params *p)
 }
 EXPORT_SYMBOL(snd_pcm_hw_params_bits);
 
-static int snd_pcm_lib_ioctl_reset(struct snd_pcm_substream *substream,
-				   void *arg)
+/**
+ * snd_pcm_lib_reset - Reset the pointer while holding the PCM stream lock
+ * @substream: PCM substream
+ *
+ * Update a running stream through the ordinary pointer path. Other states
+ * start at zero. Pointer errors keep the existing RESET return semantics;
+ * a zero return does not imply recovery from XRUN. For linked streams,
+ * XRUN handling may drop and reacquire the PCM stream lock.
+ * This helper does not update appl_ptr.
+ *
+ * Context: Hold the PCM stream lock with local IRQs disabled for atomic
+ * streams. Do not hold locks needed by linked streams or by callbacks
+ * for pointer, timestamp, silence, ACK or STOP processing.
+ *
+ * Return: zero.
+ */
+int snd_pcm_lib_reset(struct snd_pcm_substream *substream)
 {
 	struct snd_pcm_runtime *runtime = substream->runtime;
 
-	guard(pcm_stream_lock_irqsave)(substream);
-	if (snd_pcm_running(substream) &&
-	    snd_pcm_update_hw_ptr(substream) >= 0)
+	if (snd_pcm_running(substream) && snd_pcm_update_hw_ptr(substream) >= 0)
 		runtime->status->hw_ptr %= runtime->buffer_size;
 	else {
 		runtime->status->hw_ptr = 0;
@@ -1785,6 +1798,14 @@ static int snd_pcm_lib_ioctl_reset(struct snd_pcm_substream *substream,
 	}
 	return 0;
 }
+EXPORT_SYMBOL(snd_pcm_lib_reset);
+
+static int snd_pcm_lib_ioctl_reset(struct snd_pcm_substream *substream,
+				   void *arg)
+{
+	guard(pcm_stream_lock_irqsave)(substream);
+	return snd_pcm_lib_reset(substream);
+}
 
 static int snd_pcm_lib_ioctl_channel_info(struct snd_pcm_substream *substream,
 					  void *arg)
diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index c29f3f4fad202633f3b09e1fc0d2be1a6bbf00b5..1236408e7c131077e1f4e8b9e812afa6914eb4bb 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -2016,28 +2016,63 @@ static int snd_pcm_pre_reset(struct snd_pcm_substream *substream,
 	}
 }
 
-static int snd_pcm_do_reset(struct snd_pcm_substream *substream,
-			    snd_pcm_state_t state)
+static void snd_pcm_rebase_reset(struct snd_pcm_runtime *runtime)
 {
-	struct snd_pcm_runtime *runtime = substream->runtime;
-	int err = snd_pcm_ops_ioctl(substream, SNDRV_PCM_IOCTL1_RESET, NULL);
-	if (err < 0)
-		return err;
-	guard(pcm_stream_lock_irq)(substream);
 	runtime->hw_ptr_base = 0;
 	runtime->hw_ptr_interrupt = runtime->status->hw_ptr -
 		runtime->status->hw_ptr % runtime->period_size;
 	runtime->silence_start = runtime->status->hw_ptr;
 	runtime->silence_filled = 0;
+}
+
+/**
+ * snd_pcm_reset_finish - finish a driver-managed RESET
+ * @substream: PCM substream with the stream lock held
+ *
+ * Call after synchronizing the driver's private pointers and return
+ * SNDRV_PCM_RESET_DONE from IOCTL1_RESET. A later linked member may fail
+ * without rolling this member back.
+ */
+void snd_pcm_reset_finish(struct snd_pcm_substream *substream)
+{
+	struct snd_pcm_runtime *runtime = substream->runtime;
+
+	snd_pcm_rebase_reset(runtime);
+	runtime->control->appl_ptr = runtime->status->hw_ptr;
+}
+EXPORT_SYMBOL_GPL(snd_pcm_reset_finish);
+
+static int snd_pcm_reset_substream(struct snd_pcm_substream *substream)
+{
+	struct snd_pcm_runtime *runtime = substream->runtime;
+	int err;
+
+	err = snd_pcm_ops_ioctl(substream, SNDRV_PCM_IOCTL1_RESET, NULL);
+	if (err < 0)
+		return err;
+	runtime->reset_appl_ptr_done = err == SNDRV_PCM_RESET_DONE;
+	if (!runtime->reset_appl_ptr_done) {
+		guard(pcm_stream_lock_irq)(substream);
+
+		snd_pcm_rebase_reset(runtime);
+	}
 	return 0;
 }
 
+static int snd_pcm_do_reset(struct snd_pcm_substream *substream,
+			    snd_pcm_state_t state)
+{
+	return snd_pcm_reset_substream(substream);
+}
+
 static void snd_pcm_post_reset(struct snd_pcm_substream *substream,
 			       snd_pcm_state_t state)
 {
 	struct snd_pcm_runtime *runtime = substream->runtime;
+
 	guard(pcm_stream_lock_irq)(substream);
-	runtime->control->appl_ptr = runtime->status->hw_ptr;
+	if (!runtime->reset_appl_ptr_done)
+		runtime->control->appl_ptr = runtime->status->hw_ptr;
 	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK &&
 	    runtime->silence_size > 0)
 		snd_pcm_playback_silence(substream, ULONG_MAX);
@@ -2085,14 +2120,15 @@ static int snd_pcm_do_prepare(struct snd_pcm_substream *substream,
 	if (err < 0)
 		return err;
 	pcm_qos_req_update(substream, period_to_usecs(substream->runtime));
-	return snd_pcm_do_reset(substream, state);
+	return snd_pcm_reset_substream(substream);
 }
 
 static void snd_pcm_post_prepare(struct snd_pcm_substream *substream,
 				 snd_pcm_state_t state)
 {
 	struct snd_pcm_runtime *runtime = substream->runtime;
-	runtime->control->appl_ptr = runtime->status->hw_ptr;
+	if (!runtime->reset_appl_ptr_done)
+		runtime->control->appl_ptr = runtime->status->hw_ptr;
 	snd_pcm_set_state(substream, SNDRV_PCM_STATE_PREPARED);
 }
 

-- 
Git-157)


