Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797082966;
	b=2hlu/2RInGh4VE9sIwjJTdNQNZHLuNUMLm6Qp+JcOHfO1G1Zp9Erwyr5T3QXJv/w1YZd
	 NpY4s8c4eKjM/NQoCATM9DXPa/sgKFB/vXmujfd8V3G40CWJCbfhtQSsSkHY9Run/2H/2
	 noS010veIYqiIufNyqoqdj+pLukfsm4yXo39H/gjLt5yRBqRf6Wx3Vk2P4ST8Tz3jmMQ1
	 o1zAf3jamf3123I14AE14OUgPcu7WBM8ayPq+EYChUNB57T6Kny14rzYRLuEENLkCEtyU
	 wyHgUsozalskmkjlkDzX8jXucaprMIPY+MKIJj8d3mYlvx8jnThxKLmpoiCA+IhhzSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082966;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9JkvYT4YBSQYjuCnOw7A9E++ACfoDN5qxVwldose88M=;
	b=MIS5KEG7Nmg9QhCEHb8yoD7TbwANz+YJdlTvvwVj2AlIZ6UhiyfJfIIXY9nP+toF0oVQ
	 XD/YA6iEPNVDqmciK+MG3259cJ9JEbItQs9Zx4kBpYx5wqwxJfM8KTV/kfvfzWt0qT/Aq
	 2xiHGib1IjGefv7/+9ed9q08No3+BqgcdCM0SmmhnZsYiA1Nlh5o/n4pTN0rK4q9NjXxj
	 rQ98e4WbyJqDIlZAF6iCoIhW29JlVLjJ6cuQrkFkVHvVnob1uYGIBMSyt/JlYWiYUJgLc
	 GcD93zqAVX8NyHjk5Ddwv7ICSoqUAuI58T3Es7Zf9/dq5DvZ5MFjQfwld2n7qZcrfDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNQYkRxV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1115C60A2619;
	Sat, 12 Dec 2026 13:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNQYkRxV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797082965;
	b=TVmldudtsKtX2SttnjadmCqed+awBvxZXKdu+CXEYBkT9A2SZrQMhq2QcBaQEiAgiCNB
	 nTCe3fHpND4lhRhxmBM20vy3/+Udzg1oWCVejhe8rh6J4wyg1uvguxFEPrSmeqHQLsI/a
	 nXWgl3gbM+62mYII0D09/z+kW2+8zCQmb4OHs0vd1/Tt73vBP0xn9WpJ/MSWf6tilqzjt
	 QGBZDEtfsSEyw9IcyF0H8CFE0PzGdw1QEA0KZh2h3SYhXNuxptS4pZk2k+1fbC3OlgvU7
	 AHul9DYoMlTFOpXV3KhA9YpM8jw9mfKTiZkPWsmm2wS7v+yp4lAI9AlWl0AjbsVFtAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797082965;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9JkvYT4YBSQYjuCnOw7A9E++ACfoDN5qxVwldose88M=;
	b=Ksoz24ExVXrZXo/cMjHCL8XGgRYgeZl4Ew4A40EPSWMNN83yZJpDtf7l1cbaauDkhtjW
	 vOi1petKHZW8nl9dBfSebEBTeMtfX/IPaDKDa7rBNRoRcyPEW0ZNfX3jGqSlZ0IJlVa8Q
	 g3goAMvvDEyjEhriSXvJvmHogBAjMUNWlr2OCO+Y/OdrITC7XKNVkCcEfrTv538u7syYn
	 1hMk/Mr0hO2Io6k7ROc6BbnYenhE4rp7U3J1MTllo3iYPCdkC+zHoeg4bU0jZussvpnzP
	 xWuB1S8uGXsdMCPrwOP9wPPFPmwB14W6cASmYjX4uSKN3oM+pTJNLA9OU7Osob7M6cw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AA5B81F01566;
	Sat, 12 Dec 2026 13:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082965;
	bh=9JkvYT4YBSQYjuCnOw7A9E++ACfoDN5qxVwldose88M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lNQYkRxVNunjh5uGMR+rGhFL0EvIhHO+UYfXvP6WIZdbvzfTKgN1HKTkl9JkcpMQL
	 noVGCcb+0FQBuZxGiCDdb2AOrhvJEZMcTqAyIzV5zQwvxNF8l2cQibiXaLdGgtsZF+
	 3hzNAS/okzzXVqxCWmGDliZ0cu9jy38c3cSLlIJ+xxguvOrHObaZcx0bzQyAhW4ZKI
	 7x8kIpMAhaSMI9p59Ie/yxnSKUFu4qYIXKgjwt/9X4H1tqYQrH/yQC6MwoxkasxEpN
	 ThW5EYHwxRqs1tIJpCtrvEwxLc+PalvD3ZG0Bl+y5BxyUdfB5BZMjQSq01goWI3wjN
	 zLbqvocW4RPbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0969A52ED6;
	Sat, 12 Dec 2026 13:42:34 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 22:42:23 +0900
Subject: [PATCH v35 14/16] ALSA: pcm: add an explicit application pointer
 to indirect playback transfer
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
Message-Id: <20261212-fix-virtio-snd-recovery-final-v35-14-01f61ec0cdbd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797082948; l=2587;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=j7bSdcHLw5M2Ec7oX/aObdQhEYpgUWVRiNY6DW5yjHU=;
 b=LEFgi2SGB0EFqX0Kl2g7UTPGXraV2KAdnrT/hLRUl1jMXBetDXMiw21/U2pErdkweldQSUbf/
 OydHh9vlRmODks/C/CQBJGfdsxjS1jJNIJ9X6oLRBOAloAwADOFfrAT
X-Developer-Key: i=mynameisjune111@gmail.com; a=ed25519;
 pk=wqkZdvfcC8g8fDi6f0Y58LlaXIo+ubf6Y/9Lr9yhshc=
X-Endpoint-Received: by B4 Relay for mynameisjune111@gmail.com/default with
 auth_id=1508
X-Original-From: Joonho Lee <mynameisjune111@gmail.com>
Reply-To: mynameisjune111@gmail.com
Content-Transfer-Encoding: 7bit

From: Joonho Lee <mynameisjune111@gmail.com>

The indirect playback transfer helper samples runtime->control->appl_ptr
internally. A driver that needs to refill already committed data from a
pointer callback cannot pass the application-pointer snapshot used for
ACK validation.

Add snd_pcm_indirect_playback_transfer_appl_ptr() so callers can supply
that snapshot. Keep snd_pcm_indirect_playback_transfer() as a wrapper
that samples the runtime pointer as before, preserving existing callers.

The explicit-pointer form lets virtio refill accepted data without
accepting new application progress while the ALSA buffer-access gate is
closed.

Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 include/sound/pcm-indirect.h | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/include/sound/pcm-indirect.h b/include/sound/pcm-indirect.h
index 98e06ea73..ed73bf8ef 100644
--- a/include/sound/pcm-indirect.h
+++ b/include/sound/pcm-indirect.h
@@ -28,15 +28,17 @@ typedef void (*snd_pcm_indirect_copy_t)(struct snd_pcm_substream *substream,
 					struct snd_pcm_indirect *rec, size_t bytes);
 
 /*
- * helper function for playback ack callback
+ * Playback transfer using a caller-supplied application pointer snapshot.
+ * Passing rec->appl_ptr refills previously accepted data without accepting
+ * additional application progress.
  */
 static inline int
-snd_pcm_indirect_playback_transfer(struct snd_pcm_substream *substream,
-				   struct snd_pcm_indirect *rec,
-				   snd_pcm_indirect_copy_t copy)
+snd_pcm_indirect_playback_transfer_appl_ptr(struct snd_pcm_substream *substream,
+					    struct snd_pcm_indirect *rec,
+					    snd_pcm_indirect_copy_t copy,
+					    snd_pcm_uframes_t appl_ptr)
 {
 	struct snd_pcm_runtime *runtime = substream->runtime;
-	snd_pcm_uframes_t appl_ptr = runtime->control->appl_ptr;
 	snd_pcm_sframes_t diff = appl_ptr - rec->appl_ptr;
 	int qsize;
 
@@ -74,6 +76,18 @@ snd_pcm_indirect_playback_transfer(struct snd_pcm_substream *substream,
 	return 0;
 }
 
+/* Preserve the application pointer sampling of the ordinary ACK helper. */
+static inline int
+snd_pcm_indirect_playback_transfer(struct snd_pcm_substream *substream,
+				   struct snd_pcm_indirect *rec,
+				   snd_pcm_indirect_copy_t copy)
+{
+	snd_pcm_uframes_t appl_ptr = substream->runtime->control->appl_ptr;
+
+	return snd_pcm_indirect_playback_transfer_appl_ptr(substream, rec, copy,
+							  appl_ptr);
+}
+
 /*
  * helper function for playback pointer callback
  * ptr = current byte pointer

-- 
Git-157)


