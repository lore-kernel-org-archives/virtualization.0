Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797082954;
	b=XLQ+98Zjnd94w+1DKXrScTm/83cyy4gNmqdxP4y65H1eksNXnrVgs3WRs83d7NVz/B4K
	 b21FcNTp1nQfDMiE+cBoK8xim/StFul7//U40lBNz8O5R/9kvP5FpzPHI60PpcuPOQDr+
	 nQgt2EjgzN8RX+jgGxJ0OMLhUjwVkW5AooAHyaztIEKwQYvmk8wPTYaNoGuvihsu/egnu
	 7Lk0SR0qcgR6xm8g8IjEKaLebPyuhaIV2tB/ZQpC4n16WMqhQtg5vL9ijTgT6dP4/pBNU
	 pDSIsogEXcbNWMx82V4gEexzFZTYQaA7dnNk3J4yS2jbXPaIh58SRT4X9Hwxo9pif1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082954;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1D03oEefHjNfuGc7mXqyQ7kWh317ZcplZ/OtO9/uKks=;
	b=4A1XzuuaJdBaU/A5IhgKgtwwgyrxkGhnEfoJ2FQq4hXOvzpDNQ7AYWQnwviMN9IzS1Sp
	 z6kqtGFODsdiCBlhD9+Ii1kF2T83QO9Cy5ggd+qyngHY7fK3YDo2ZB0aN4vwbCefBm0y1
	 IAHcyr1tvv6AKXO7eVBhYQr7AEmtQ5RkINiPvYQoo+GiOEXrkLp6jwqUgQMrG3eh/Nkok
	 zc/e6JZko92byassczhg2s5Jb62KSRk7hNwAAGv8jid9KgIzniD30mNWeUBrL10tc1TZz
	 EE0ZLSk+6hSYzVokENWJ4vGtZ6TWZy702vpAQq2QfjiIxO8QlBRjsC1V+5WfEuR3cEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HdDgZhK9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6B7606A692;
	Sat, 12 Dec 2026 13:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HdDgZhK9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797082953;
	b=26I1oUsoBWqSngENaHdOVnHA6ByK5TRwyEgHbRcLvbWnlUpgntR0g66q+KTFQBzT6a0H
	 ztBe7ImD0Fn7w9ZstYViwJd3gkkXc9CWVVeG9JFa0UWr2/mSzOUmInnk548DjBTBwQWC+
	 xxZol9ggb7YBvkh5oCUWPGS72XYm0ahmgOZshziaphKvYjWi84G7Gtcf3OgyYkhU29Jh5
	 YMXuoLJT9lex/+uta7aXgrRlNHO0SSY1Z+pzzI1+c0VifxUK2YpO6StHnwSm/0wVMC9xS
	 7yzspKsGGvJjcWszQT1HhGrQSYPqKBls4ve8+w+qDa7fDLNp3I5niqMiiKcZYzLNfzw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797082953;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1D03oEefHjNfuGc7mXqyQ7kWh317ZcplZ/OtO9/uKks=;
	b=NPh017SMIKQ95mRODHJ0XVZIEaFHxdikOwMVaEnSiOQLJvmXYzvz7DPavrv4yS9L+WvE
	 sMkV9uZAt9AtGRc48pMwyEBRGuXtkDq01/2CAB/4woRRZSTcde3F54yK3Zimci3N0PxNT
	 fyFxcftlMDL5i45Yd/w00Zl1XGRUXAQOdclssrvR7w3V28eVHM/FQLlqNDYJqpOKf/gIK
	 ADbCpb6GVFSNOPTasEZ5dYyIPcW/SpYy+dDXUQmW9g782/QAJgv16nud+O9PuVBFZE9LC
	 RXvO5qWX4bWFv5y4rwzFnUgD/2nO4SQjxfJlwCmL3Bmi8K3aN1jHP/VjBBfAvtTfPsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 45A221F01565;
	Sat, 12 Dec 2026 13:42:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082953;
	bh=1D03oEefHjNfuGc7mXqyQ7kWh317ZcplZ/OtO9/uKks=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HdDgZhK9c6gR2F05RFmaEEznWxpa4nWK1oonrLmmtLGVd2j4Y2fXd0PI8Wdnqk7ey
	 F5j18x+fFkd8jECsqQZRnKx6ZtZNI7+oQn8tWwk10cMOSjMJBLw2SdOaL7HEKClCqx
	 yzuKe4pSTPplN2j+I28S7IxloS0CU8wMtcHKeCCLPLEQ/43f2rXJP+3Cr+AXTgIIAy
	 rgWxKtAonhYRA5mAafpyweQTHbl5etLYI4sKF+a48izzln2BZ3II2WOuEeqGeV8cP1
	 d0FbUAaR3GMqp6SUStk1E1Y1CusNUKx9Gdg4W3gpm0IhZX6U+3ThUke5CBKkjATCHV
	 j/afSQlv9RuXw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C65FE52EAD;
	Sat, 12 Dec 2026 13:42:31 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 22:42:12 +0900
Subject: [PATCH v35 03/16] ALSA: pcm: add an optional reset operation under
 the stream lock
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
Message-Id: <20261212-fix-virtio-snd-recovery-final-v35-3-01f61ec0cdbd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797082948; l=8488;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=tNZzhLOF75O4Qm3WZrw7X+5Xdzs0n0H7dohbQ98TOmQ=;
 b=FzJxcgZ27moU809Tx2wt15ec1I4RH8x8CNq9mnMMlSLFnf514OqohwShdDPi7whTNd+JTkTU9
 1QfkpNGHqeBBy8MNhM277smiYGLsY5wJX4RD3Z6NsP7zIY73NmFkUZC
X-Developer-Key: i=mynameisjune111@gmail.com; a=ed25519;
 pk=wqkZdvfcC8g8fDi6f0Y58LlaXIo+ubf6Y/9Lr9yhshc=
X-Endpoint-Received: by B4 Relay for mynameisjune111@gmail.com/default with
 auth_id=1508
X-Original-From: Joonho Lee <mynameisjune111@gmail.com>
Reply-To: mynameisjune111@gmail.com
Content-Transfer-Encoding: 7bit

From: Joonho Lee <mynameisjune111@gmail.com>

A driver may need to synchronize private capture accounting with the
common RESET pointer observation and the core's position rebase.

Add an optional reset operation called under the member's stream lock.
Expose snd_pcm_lib_reset() so the callback can retain common pointer and
time handling. On zero return the core completes that member's rebase
before unlocking it. Drivers without the callback retain the ioctl path.
The operation is also used after a successful prepare.

Zero permits the position rebase; it does not promise XRUN recovery. A
negative return skips the core rebase, so a callback returning an error
must leave coherent pointer state even after partial work.

Linked RESET and prepare stop at the first error without rollback.
Earlier callback members may already have completed. Legacy members keep
the existing post_action policy. Applications must recover the group
after partial failure before relying on shared positions.

This adds an internal kernel operation and no userspace ioctl or layout.
Out-of-tree modules using snd_pcm_ops need to be rebuilt.

Rebase appl_ptr once under the stream lock in the reset path.
Keep explicit RESET playback silence processing and
leave prepare-time filling to the normal START path, preserving samples
written and rewound after prepare.

Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 include/sound/pcm.h     | 20 ++++++++++++++++++
 sound/core/pcm_lib.c    | 30 ++++++++++++++++++++++-----
 sound/core/pcm_native.c | 54 ++++++++++++++++++++++++++++++++++++++++---------
 3 files changed, 90 insertions(+), 14 deletions(-)

diff --git a/include/sound/pcm.h b/include/sound/pcm.h
index bb54646b7..1f212c3e1 100644
--- a/include/sound/pcm.h
+++ b/include/sound/pcm.h
@@ -77,6 +77,25 @@ struct snd_pcm_ops {
 			     unsigned long offset);
 	int (*mmap)(struct snd_pcm_substream *substream, struct vm_area_struct *vma);
 	int (*ack)(struct snd_pcm_substream *substream);
+	/*
+	 * Optional RESET operation, also used after a successful prepare.
+	 * Called with this substream's PCM lock held; atomic streams must not
+	 * sleep. Do not reacquire the PCM lock through snd_pcm_lib_ioctl().
+	 * snd_pcm_lib_reset() provides the common pointer update under this
+	 * lock. The core completes the position and appl_ptr rebase before
+	 * unlocking a successful member.
+	 *
+	 * Return zero to let the core complete the position rebase. As with
+	 * the legacy RESET ioctl, zero does not guarantee recovery from XRUN;
+	 * callers must still handle the stream state and subsequent I/O errors.
+	 * On a negative return the core does not finish the rebase, so the
+	 * callback must leave coherent pointer state even after partial work.
+	 *
+	 * Linked RESET/prepare stops at the first error without rollback. Earlier callback members
+	 * retain their completed reset; legacy members retain the existing
+	 * post_action policy. An error does not guarantee unchanged state.
+	 */
+	int (*reset)(struct snd_pcm_substream *substream);
 };
 
 /*
@@ -1217,6 +1236,7 @@ static inline void snd_pcm_set_sync(struct snd_pcm_substream *substream)
 {
 	substream->runtime->std_sync_id = true;
 }
+int snd_pcm_lib_reset(struct snd_pcm_substream *substream);
 int snd_pcm_lib_ioctl(struct snd_pcm_substream *substream,
 		      unsigned int cmd, void *arg);                      
 void snd_pcm_period_elapsed_under_stream_lock(struct snd_pcm_substream *substream);
diff --git a/sound/core/pcm_lib.c b/sound/core/pcm_lib.c
index 1626dcc55..ef7649b02 100644
--- a/sound/core/pcm_lib.c
+++ b/sound/core/pcm_lib.c
@@ -1768,14 +1768,26 @@ int snd_pcm_hw_params_bits(const struct snd_pcm_hw_params *p)
 }
 EXPORT_SYMBOL(snd_pcm_hw_params_bits);
 
-static int snd_pcm_lib_ioctl_reset(struct snd_pcm_substream *substream,
-				   void *arg)
+/**
+ * snd_pcm_lib_reset - Reset the pointer while holding the PCM stream lock
+ * @substream: PCM substream
+ *
+ * Context: PCM stream lock held. The caller must not hold driver locks
+ * acquired by the pointer or XRUN callbacks.
+ *
+ * Update a running stream through the ordinary pointer path. Other states
+ * start at zero. Pointer errors keep the existing RESET return semantics;
+ * a zero return does not imply recovery from XRUN. For linked streams,
+ * XRUN handling may drop and reacquire the PCM stream lock.
+ * This helper does not update appl_ptr.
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
@@ -1783,6 +1795,14 @@ static int snd_pcm_lib_ioctl_reset(struct snd_pcm_substream *substream,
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
index e84207e7d..d91fad819 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -2017,26 +2017,60 @@ static int snd_pcm_pre_reset(struct snd_pcm_substream *substream,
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
+static int snd_pcm_reset_substream(struct snd_pcm_substream *substream,
+				   bool for_prepare)
+{
+	struct snd_pcm_runtime *runtime = substream->runtime;
+	int err;
+
+	if (substream->ops->reset) {
+		/*
+		 * Complete this member before releasing its PCM lock. A later
+		 * linked member may fail; RESET has no group rollback operation.
+		 */
+		guard(pcm_stream_lock_irq)(substream);
+
+		err = substream->ops->reset(substream);
+		if (err < 0)
+			return err;
+		snd_pcm_rebase_reset(runtime);
+		runtime->control->appl_ptr = runtime->status->hw_ptr;
+		if (!for_prepare && substream->stream == SNDRV_PCM_STREAM_PLAYBACK &&
+		    runtime->silence_size > 0)
+			snd_pcm_playback_silence(substream, ULONG_MAX);
+		return 0;
+	}
+
+	err = snd_pcm_ops_ioctl(substream, SNDRV_PCM_IOCTL1_RESET, NULL);
+	if (err < 0)
+		return err;
+	guard(pcm_stream_lock_irq)(substream);
+	snd_pcm_rebase_reset(runtime);
 	return 0;
 }
 
+static int snd_pcm_do_reset(struct snd_pcm_substream *substream,
+			    snd_pcm_state_t state)
+{
+	return snd_pcm_reset_substream(substream, false);
+}
+
 static void snd_pcm_post_reset(struct snd_pcm_substream *substream,
 			       snd_pcm_state_t state)
 {
 	struct snd_pcm_runtime *runtime = substream->runtime;
+
+	if (substream->ops->reset)
+		return;
 	guard(pcm_stream_lock_irq)(substream);
 	runtime->control->appl_ptr = runtime->status->hw_ptr;
 	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK &&
@@ -2086,14 +2120,16 @@ static int snd_pcm_do_prepare(struct snd_pcm_substream *substream,
 	if (err < 0)
 		return err;
 	pcm_qos_req_update(substream, period_to_usecs(substream->runtime));
-	return snd_pcm_do_reset(substream, state);
+	return snd_pcm_reset_substream(substream, true);
 }
 
 static void snd_pcm_post_prepare(struct snd_pcm_substream *substream,
 				 snd_pcm_state_t state)
 {
 	struct snd_pcm_runtime *runtime = substream->runtime;
-	runtime->control->appl_ptr = runtime->status->hw_ptr;
+	/* The reset callback path already completed this rebase under the lock. */
+	if (!substream->ops->reset)
+		runtime->control->appl_ptr = runtime->status->hw_ptr;
 	snd_pcm_set_state(substream, SNDRV_PCM_STATE_PREPARED);
 }
 

-- 
Git-157)


