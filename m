Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796610881;
	b=ikBhZ0Kn9po9AGoe4eZAiCO/l5MH6iixWdusWoYtusqHgI9w15E1+fILvcShf0bfLCKI
	 nVIk1Iyh9q1g3cf62O9Vzuwkc5sIfrRVBKUHDLe1ksAacbmzkN/Et0Tb8rEL9tfd0e8Mm
	 vC0XNn3ToNTM8Yt9eFSgossmTYgXBaYPDrdgmstlAiiVxL1Rk/ouP68CulN8KTnB5Yp38
	 Fu6q3e0JkVsXmJVRm36DquV35VLoQDDpv9a5ANMVGJJZs97glN2avH9zC1WHz+Y575LR0
	 6hO4N1FFWPDq+9/bYHC4nK28K4b8H+PzYh4E8nt4Jyg6ujv19K9TiCRV7XZh9bpbtsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610881;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UsOrkTpIYODRRykHmjYk/zxyfTMEq4bJnQf36WF4zn0=;
	b=aRQMg40tCpwn9xkK/wU8mfCBYWte18+eyPofS8OiP+DMybD4ViOGUorT4dimJTaIOfiU
	 wDRHYTQscKsnfw6R3Ge7cMheqNA+hs46JKhmnveKNvkyGIjEJVt1FM2VuZeP6VflvX5EK
	 jWodbXsZYpByPVZ0i5S8Xbz1rD3G4u+vqsC3qRwKtIB5UMH6F/1i6Y1KsuLV8VIPODkcO
	 YiNIMXR07mJK3GvruBbZ7xUlclCJdMQRikPc34p5AEXs5sbKiku1n5UbDNY5riDXeOWE5
	 kKPHcmP5G53wXQHfuegPm48xMA+b1GQKS8gboiuD55jLr6f05cBxZTsbmAXpzGExZ3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTz0orB6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D745606A6B2;
	Mon,  7 Dec 2026 02:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTz0orB6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796610881;
	b=CmtMMa5xYh2DQSEFcupNSdilTgG96z3UQfUuE10bk60RG/pml6GBjD/LpP7cwlqnDmUJ
	 aqTBf8OLOLgaq3tTzPdTDOTDvNKPdx2PNH1N0If1B/uUOkXl7MwbvFl5yYoMzi66S2ybA
	 cg6MmHRh8WuhxNGlVJum7yLxnPU1grrTzijbA+PvKvHrCDSa2y/ItnscHPEg556FErFSU
	 eDh8HTnikynMsh6Ob4W8TTJ7cR2jfKDDPTv8eCOQD6XbDziO3RVAHwzJXy5Rt8a2QmNr3
	 st8epO1u8hIbOBCuWuHfQFQJMWzfe4rCUhkbA2S6HZizcPFTAitKJoty3skjUy+bZhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796610881;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UsOrkTpIYODRRykHmjYk/zxyfTMEq4bJnQf36WF4zn0=;
	b=hxEPHQ2mWAXlYSRJQGLD5gt3FYuiE91FVg6B3fbemJRl6KUOgL3nx/VdlmtLJuozj8V7
	 DxgcQEeUzb1+QiWifZG9xQ3czkk8PiMG5LFwiqwVcD5V+X9gxFlF8x851rxP3qOiva7q4
	 eRQnO0oOp7eSat6vT+P+ZTKztHKCFW8zXrEVfc1cMRVpNoAnavMKpprEplRUIsxDkMfFy
	 NzvfVzngzON9DhzXE12H+nKZDb/GZ4hikoFyRK0xvOxnVLBnyUCn+5X2B8AF9Yu3er546
	 uTFOAw54Ueov7prpmbe4/Z9uTog87Sk66lbJK3VQith03L/Jr2viAxMKHircua54ZJA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 610CD1F00A1F;
	Mon,  7 Dec 2026 02:34:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796610881;
	bh=UsOrkTpIYODRRykHmjYk/zxyfTMEq4bJnQf36WF4zn0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FTz0orB6zCd/DSxx+sESC1ode2BRUW6GznGV5IZLsqF30cq5bdbyzQ5zTt+NgX5rj
	 brl1ouO77bYvL07geVY3TUHYqUmSLWUUo6bXEFYCFVlU9/RYklmIRK4ZVLI4a4CmcB
	 yZZZlAZb1ahLUfZFf+cwHTCQyWH5MzYKvmqpea2FBo+OkFS9WGD5+T7zoa+bUcLvuh
	 LgL3Qy/rsHMqN9FyHj5dGRbI1k0OTOsvotMjb+lxwgnoQJW8NyL7vIri4itO/wi6ui
	 cFt6S72ApFzVIka1vhu7Tyx57zco5T7ZZ7G2W5YrHF3yJVhvoRYAkFkzLk9UkqUpGL
	 ZhpHBH07xms2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EE52350A7F;
	Mon,  7 Dec 2026 02:34:37 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 11:34:11 +0900
Subject: [PATCH v34 11/16] ALSA: virtio: prioritize capture period work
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
Message-Id: <20261207-fix-virtio-snd-recovery-final-v34-11-819b5b30b259@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796610871; l=1003;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=vDEpPIxjM4RWsvmk787l28DTxqTWin8PvodjdICmbbI=;
 b=lNg3VxAQ+jCVciStPDLeW8Tu51V5EuvQ4e9koYTlMR+1WzMr3imMyu/Gvaxj2XTIkQ95AeVtV
 7bvho2i2BSCB8/JneFuqiF5eEqBgAQhqws4bD77eX49BXYQ40nJJjz/
X-Developer-Key: i=mynameisjune111@gmail.com; a=ed25519;
 pk=wqkZdvfcC8g8fDi6f0Y58LlaXIo+ubf6Y/9Lr9yhshc=
X-Endpoint-Received: by B4 Relay for mynameisjune111@gmail.com/default with
 auth_id=1508
X-Original-From: Joonho Lee <mynameisjune111@gmail.com>
Reply-To: mynameisjune111@gmail.com
Content-Transfer-Encoding: 7bit

From: Joonho Lee <mynameisjune111@gmail.com>

Use system_highpri_wq for capture progress notifications. Capture now
always uses request-owned storage. Playback keeps the ordinary
workqueue. This preserves the priority proposal separately from recovery
and accounting. It provides no hard real-time guarantee and cannot
prevent reader overruns.

Assisted-by: LLM
Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 sound/virtio/virtio_pcm.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/virtio/virtio_pcm.h b/sound/virtio/virtio_pcm.h
index 4f3b16ffe9ce7..1d561ffe88778 100644
--- a/sound/virtio/virtio_pcm.h
+++ b/sound/virtio/virtio_pcm.h
@@ -172,6 +172,9 @@ virtsnd_pcm_defer_paused_xrun(struct virtio_pcm_substream *vss)
 static inline bool
 virtsnd_pcm_schedule_period_elapsed(struct virtio_pcm_substream *vss)
 {
+	if (vss->direction == SNDRV_PCM_STREAM_CAPTURE)
+		return queue_work(system_highpri_wq, &vss->elapsed_period);
+
 	return schedule_work(&vss->elapsed_period);
 }
 

-- 
Git-157)


