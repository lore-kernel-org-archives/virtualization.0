Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797815615;
	b=q6AfGn1qYX9A3sk5OIXHI9QoXckKM0/i9kY4wLT2F4rnBU7Mg/iPWKSpAenUI3gKUvGC
	 X2ndIQI0YBM/bWzhCQgRp50u9RYq9aA00ATCYmrjckJyrw6AVNlTMRzxukbbkiB3ykbeL
	 mJz/gyk6XrFHwhJx+i/jtzpy9Shb/gCnh/ngN1d6elbjD9JqPwW+jZq3rCB15UQDFhlNg
	 GpUcJmZD689jRtC84gfq1BfP6Q2/6tN84MMy7ZQ3LsQ/JSuwpL/bi1t2LhnwOFD71a4eg
	 8YT3BU4LqJxQI2pjgM8G1v8AUpgYbDMHHhijMR1zs5UrnDhKxl+50ZnznBzMrtIt3wA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815615;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vqzMTsyfoQBBNtrRh7WVX213VLROl0DmNzOEBJcTEEw=;
	b=s521IFgsMMAAPldlptXYI4CI6PaACKAjx+bFeuXWhntPTdRWykmEMGHUZ3I3NDp9sy8P
	 zrYjuXnEE6ZPfyLQjD3Rxv09e3UTZ0GCRio6iW0bAIthHbY0g3M7oLQgNvGe2iv8H0hVr
	 /aLnPn6FhRDnXU16ZWMqYMbQhFIWG/v0OEVK8ZY16NPZqc+v3Ks/hbt35e9hhmLnzwl90
	 Kn0Dk9ch8178a13RnyBfe2qNPo9hUsYx3+0mvucROBSGpDnQuqyem8vN4cbcR7XZeXLNE
	 50TklRqNOS8gUmFzA5En9swEAyTYLsjZWAb0xvuaAE/YCNKatfQ6zyVFL6aOKw8+0Iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIdspgGh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A96606A69F;
	Mon, 21 Dec 2026 01:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIdspgGh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797815615;
	b=FWOZYplNqI9WPc+OJJwY64EA0TjocP7080f5BUp1BUPbth9QU/YYjIbuxdFPI3rWwKOJ
	 rcT5441G3okGP9+r/8yRiuR0JYuTmYzZ3FeflvJ698G+hir7AOoP5CyYfoKtxQDli8u5c
	 xw35kjDQlnIaxg6jF5q0E4SvtoW5I28qipfooKKMfsnIlDEOOkBoLtizk2zvJ1PYfnZHD
	 GG6XS7QPpnKqqXN0omv9f6DlmtcFmKFNptc6CPipbCjM5NL4Lx3q9IXwe73Hv9Mn98wcQ
	 NIlytFsgAr9a2bqNk+yAr/Qi7t+nXRaqQDT4JGRfe3xgIp8eEKf49JKUV71XZg1eVeg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797815615;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vqzMTsyfoQBBNtrRh7WVX213VLROl0DmNzOEBJcTEEw=;
	b=w0TPDYSdAsLAUpiZ+BkbWxDkf/Gtdt53VupmfP6y7qJb/NavmHAS0rN2cRNj31zmhIsN
	 3Bzahp1pDV+8YAqEkHrjskA8IJ8Pnsd5HBc0x+4FVUwz1uM2Q2T4BUttlRuLHoD8d/ppu
	 OSW7Lnbi55zLo5oxIsrYzZy6Ql8Ts+ostwCHUtFXVNmQnCYmOfwmL8mZq4VznT9RKb0lN
	 X56/jDJyiSXwLbw6K5mfroHWJvLD+pRiJws85+aMK/9CSiTYAS4FLusNpBLQ1/Bh+4yZJ
	 iNfoqJPyIcWXaIJ2U8liTmvmKOUugPAoVBizjU9QH9cPJLa+RTljPDA2Kq85YhAMvKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C32851F000D9;
	Mon, 21 Dec 2026 01:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797815615;
	bh=vqzMTsyfoQBBNtrRh7WVX213VLROl0DmNzOEBJcTEEw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hIdspgGhQ/7Hl7QNisOxYSL9wUWc14NrGOCE2HqICZYN8dadTndpzN14hPnBvGGAR
	 pfZItAFI7CrlZJIkDfrJEuWEo/aDw/E8dPamUI9IQjKDZU7D70vPyWWS0ZUCkrXOZa
	 izoQXOM4IkcLNXUdnXNcc/9zP0lahHvyURnxf+gG3fmQWHNqhdXTOymvc8pr5sdO7j
	 EVwql0K31I0ykfTHJwNNvTvOH2SyNdi4RTkgGiXFCUShpgjiFUPX0Fl3fGcLrexCux
	 aWY2j52T3YL4c8AALFOKm0giOENo6FXhZI4gDf6FGwbclQTVDkQAr+I/Q6BElyIYMr
	 /Fv3m9y93bZhw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 22A7655EA2;
	Mon, 21 Dec 2026 01:13:34 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 10:13:26 +0900
Subject: [PATCH v36 05/16] ALSA: pcm: handle a rejected playback START
 during drain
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
Message-Id: <20261221-fix-virtio-snd-recovery-final-v36-5-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
 perex@perex.cz, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, 
 xuanzhuo@linux.alibaba.com, anton.yakovlev@opensynergy.com, 
 linux-doc@vger.kernel.org, linux-sound@vger.kernel.org, 
 virtualization@lists.linux.dev, Joonho Lee <mynameisjune111@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797815610; l=4079;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=MrNtSRWmATJFJscpb4TZQ6Nn22LqNp972rKeq65cOKo=;
 b=Slc//ogEkqcD4nUxmzJHWkoCp9cpbPAPs9UPo9LFUl38OduvgyDUgpRwnGt7jlhj7JZzQKvn4
 oisad5zezmVC2X4xdWOJrQzS9KituXdIVxEYcyS3CWLauNZ0oB5OMz6
X-Developer-Key: i=mynameisjune111@gmail.com; a=ed25519;
 pk=wqkZdvfcC8g8fDi6f0Y58LlaXIo+ubf6Y/9Lr9yhshc=
X-Endpoint-Received: by B4 Relay for mynameisjune111@gmail.com/default with
 auth_id=1508
X-Original-From: Joonho Lee <mynameisjune111@gmail.com>
Reply-To: mynameisjune111@gmail.com
Content-Transfer-Encoding: 7bit

From: Joonho Lee <mynameisjune111@gmail.com>

A prepared stream with buffered samples needs START before drain.
Propagate a failed START and undo earlier software transitions in the
group. Stop members started by this drain and restore previously
running members where possible. A hardware drain already submitted
cannot be withdrawn.

OpenAI Codex assisted with the implementation and commit message.

Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 include/sound/pcm.h     |  1 +
 sound/core/pcm_native.c | 39 +++++++++++++++++++++++++++++++++++----
 2 files changed, 36 insertions(+), 4 deletions(-)

diff --git a/include/sound/pcm.h b/include/sound/pcm.h
index 68324a7dbbd5d0b350d92943ff79a2a16f6615a0..65ed8e6d39dd527ab1b37e390986737aaeeef461 100644
--- a/include/sound/pcm.h
+++ b/include/sound/pcm.h
@@ -363,6 +363,7 @@ struct snd_pcm_runtime {
 	snd_pcm_state_t state;		/* stream state */
 	snd_pcm_state_t suspended_state; /* suspended stream state */
 	struct snd_pcm_substream *trigger_master;
+	snd_pcm_state_t drain_initial_state;
 	struct timespec64 trigger_tstamp;	/* trigger timestamp */
 	bool trigger_tstamp_latched;     /* trigger timestamp latched in low-level driver/hardware */
 	int overrange;
diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 1236408e7c131077e1f4e8b9e812afa6914eb4bb..bf3fbbff6f01df1f6f4adf1e5c89df319c2c645e 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -2205,10 +2205,32 @@ static int snd_pcm_pre_drain_init(struct snd_pcm_substream *substream,
 	case SNDRV_PCM_STATE_SUSPENDED:
 		return -EBADFD;
 	}
+	runtime->drain_initial_state = runtime->state;
 	runtime->trigger_master = substream;
 	return 0;
 }
 
+static void snd_pcm_undo_drain_init(struct snd_pcm_substream *substream,
+				    snd_pcm_state_t state)
+{
+	struct snd_pcm_runtime *runtime = substream->runtime;
+
+	if (substream->stream != SNDRV_PCM_STREAM_PLAYBACK ||
+	    runtime->state != SNDRV_PCM_STATE_DRAINING)
+		return;
+
+	/* A submitted hardware drain cannot be withdrawn. */
+	if (runtime->drain_initial_state == SNDRV_PCM_STATE_RUNNING &&
+	    !(runtime->hw.info & SNDRV_PCM_INFO_DRAIN_TRIGGER)) {
+		__snd_pcm_set_state(runtime, SNDRV_PCM_STATE_RUNNING);
+		return;
+	}
+	if (runtime->drain_initial_state == SNDRV_PCM_STATE_PREPARED) {
+		snd_pcm_do_stop(substream, SNDRV_PCM_STATE_SETUP);
+		snd_pcm_post_stop(substream, SNDRV_PCM_STATE_SETUP);
+	}
+}
+
 static int snd_pcm_do_drain_init(struct snd_pcm_substream *substream,
 				 snd_pcm_state_t state)
 {
@@ -2218,7 +2240,10 @@ static int snd_pcm_do_drain_init(struct snd_pcm_substream *substream,
 		case SNDRV_PCM_STATE_PREPARED:
 			/* start playback stream if possible */
 			if (! snd_pcm_playback_empty(substream)) {
-				snd_pcm_do_start(substream, SNDRV_PCM_STATE_DRAINING);
+				int err = snd_pcm_do_start(substream, SNDRV_PCM_STATE_DRAINING);
+
+				if (err < 0)
+					return err;
 				snd_pcm_post_start(substream, SNDRV_PCM_STATE_DRAINING);
 			} else {
 				__snd_pcm_set_state(runtime, SNDRV_PCM_STATE_SETUP);
@@ -2247,9 +2272,14 @@ static int snd_pcm_do_drain_init(struct snd_pcm_substream *substream,
 
 	if (runtime->state == SNDRV_PCM_STATE_DRAINING &&
 	    runtime->trigger_master == substream &&
-	    (runtime->hw.info & SNDRV_PCM_INFO_DRAIN_TRIGGER))
-		return substream->ops->trigger(substream,
-					       SNDRV_PCM_TRIGGER_DRAIN);
+	    (runtime->hw.info & SNDRV_PCM_INFO_DRAIN_TRIGGER)) {
+		int err = substream->ops->trigger(substream, SNDRV_PCM_TRIGGER_DRAIN);
+
+		/* Group rollback only visits members preceding this one. */
+		if (err < 0)
+			snd_pcm_undo_drain_init(substream, state);
+		return err;
+	}
 
 	return 0;
 }
@@ -2262,6 +2292,7 @@ static void snd_pcm_post_drain_init(struct snd_pcm_substream *substream,
 static const struct action_ops snd_pcm_action_drain_init = {
 	.pre_action = snd_pcm_pre_drain_init,
 	.do_action = snd_pcm_do_drain_init,
+	.undo_action = snd_pcm_undo_drain_init,
 	.post_action = snd_pcm_post_drain_init
 };
 

-- 
Git-157)


