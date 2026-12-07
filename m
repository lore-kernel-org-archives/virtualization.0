Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796610882;
	b=AHJnYjTr0jOlYS1gC9ByYkjNrD1lVYb4Pjou9S3MepasmIM+F+4/3MqHbAXi5xt5SBtp
	 8lyDteyOg9qZnescTOSfygw/E/Vl2iRmQDwOY0LC4aJv3nd6a9NxovFlr5Gerts9zLn1V
	 1RfVkXSKMTjK/lvOu6IpQhBC48id66/JYQ6anWrIo4rbcOPet13OABR+OtpfmMuCyOguD
	 YJgqrmkfvKZUREW3UYrV9t5KZpRyT5HbfHRRdBxKU4VZxGzzI2UNCwpxa8kEjcaKvtUSl
	 O2IMm1VE3INKLuIPALUsSy4ny6VKbAsf/R85KC9AsfVWNKzAaxTG9RTzLqlFoRXlcwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610882;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k0ZxHmC5VWlFJ8qulfhMlEREZJz9P4PcrkTILm6fgzo=;
	b=xcGnFifg5DyGd+zY8mpIHxT8jMvYZ1Yq5Z7O7RsbMz3sU0RwkWYL5W69dlj9nS9IljLp
	 zbsI522G9frl+Aog1ZNrMuPPbK/7wp+Em4tD0nv0zYTczupm2Mf7O3CbZtlNBa0KcD9FK
	 xCa+McWu7aMMDOlApHs8YTsV57fzrj1vlrNWBHOxQ+VsgMlCcm4iB65uf9vzI4YXUGaJe
	 v/abBzbdETABhRLuThT3sRsDoQMQtdwUmPCg+VYFHkw12d0btRDiFpaPLmzn+16Y4WDCj
	 ThVNsjRlTqoJZcvFUo+o1n7NI0jH43O1N9E2bZltqLbyKoW12mPbS6ylogU1cLGvUMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m0s7BWxC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE59606A321;
	Mon,  7 Dec 2026 02:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m0s7BWxC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796610882;
	b=RYXO2mc2wzNTFlh28c4cPPcNWqGfq91/DnnQCAHJU8Katzg5JMsoCzhjaqZEQQ6Egk9L
	 Uh3mNGNUdTFT5c8CYBhz/v1vg+cPxLZudBJ17pSAAWcV/NVGnBCmq8SNCncs63YBvKSd5
	 ON7akNOdKZKNbExflLos+cbOcR4Tc3dLiRIONszCFCKBwDpb4PSCK60I8oeqQROT1ZJO0
	 LECYKto2kSjcPRdy00noTERBuQ8ouMWonxI0Jlk8IJp+tH4dUkFA5XuL4GR2BbhM98szV
	 EcDM0F0OeYLvJCs2WPvqws6tVOhxn8WVlrqzsSz/3knMz2MqWvLbiDPUTv/n9Lt1ZQA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796610882;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k0ZxHmC5VWlFJ8qulfhMlEREZJz9P4PcrkTILm6fgzo=;
	b=P11e+n47OtsGTDPLTEYiDQfF5aJge+fgGYSG2ttoCU0eaxfofCKUeGC6g/qXGUCUWSV0
	 BKpedTZLgC2bBK0CkwbSoWk71NVpIjvfz370Ztz6t8FkrqiQQAvQgWgWH6Lk2VRoW2x9P
	 iE+Gw0oxSiRLPgXzVIEtp2lm+RWujJmbekXKhpED1H79fJO00IQ2K58Lzf4xLlRcyImqm
	 qYDJc7mmGljYqMgSKG1FAUqSz81KFrF4I/1033h1nDxzb+DNvDBax8aeQlESanf/F9u4F
	 qzR99Mruz6qiGdysuk09rP2Yt7Jl3H8N02EJFBLB8l8frtaf7RapPwaVKAndpUV88Ig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C23A21F00A13;
	Mon,  7 Dec 2026 02:34:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796610882;
	bh=k0ZxHmC5VWlFJ8qulfhMlEREZJz9P4PcrkTILm6fgzo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=m0s7BWxCiUTmtCXaIfQHOzxkqfVEyhVj1c3EkTmHfaQnluzQYNxqUA+jLUryJ1El+
	 i/7lisJs61NOu6wnbbqc/3ksmr9wYa1jae34ClCrK1j0jjzrImFoqu5FfdSJuYzU9+
	 oksbZpxncQy1QIUwdrqp3LxMyLGsVUAYbEpedcwTBSB6BuIURuHSwyo5APcfTWZLF5
	 wZ2nxYhgouLFlE5uhKfBb1YMgxJtTpV6BMeSp/ZMxJ1RpMNThv18Smj4WUAjBQtbk7
	 ZqS67pEu3lYgydXYzfYKw/VdzegbUusf1CPF9H9nD26D6mvkmRTD7O4rddk0iP5VGo
	 diiwZhJU3sjBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6EEFB50A8A;
	Mon,  7 Dec 2026 02:34:38 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 11:34:14 +0900
Subject: [PATCH v34 14/16] ALSA: pcm: add an explicit application pointer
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
Message-Id: <20261207-fix-virtio-snd-recovery-final-v34-14-819b5b30b259@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796610872; l=2613;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=5v4ojBNMexpfD6Css+S7gnxOUjxOe1YETfEM/XGprQE=;
 b=Be07LTrpYN0eLdcP2BnTk0uovr+ID5Rk3atSR/uE53j4Ua4Lq576VC167gLUcYUkwEV3lyJzf
 L6XymQyDp8gDY/AzKvYsi15Gez4Me1R4wn9kOECaF3xHfyh8Azf24qg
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

Assisted-by: LLM
Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 include/sound/pcm-indirect.h | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/include/sound/pcm-indirect.h b/include/sound/pcm-indirect.h
index 98e06ea73b2bb..ed73bf8ef4237 100644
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


