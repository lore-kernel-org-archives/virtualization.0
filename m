Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797815615;
	b=XScc12XZ1V840CLi8pvxu9aZYMsHAwulri9DuK+hA+a1R5wzq87jyhAGEepUNxFCusiv
	 xAgiEndsyDwY30qitPqp58UR8vNpSEeZa0rctIssmLXknSRHEb85AXKKZog28D3gAbKPA
	 eRv5IW3bPMv3kMq7hpXll18B6f9QWMQ8fJNC1T48k6xPF83XIVOl0ANtduu+KMfxNMSEq
	 x5Fig28klaByKRyVZAIxajclnqBdKrWDA4StYPY+yEzunMMxk9L96B6pEZuc9V6asHcol
	 tk8kKslI39r7WtyXuvc8jFqnnwXHBXGKwCJ93xd+1o/P14nRfj+qIo2diqonYbk8qIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815615;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=e2sQFT68dTIaXTDt9+zzFpNQHoGmbDZDqklf7q34VHg=;
	b=EMcFf7/qTDLzC0fod/mX0S4p1d6IMPtLCo2QJhMSiagLswK4G7T9lBtbDVia3O3pqjR1
	 6bD53q5KUgLD6cwDLyLEefAnfz0O6Clj6J9QOCCK7gu39ezGV9Sue22NbXMZdZblp82aq
	 VTUTrO2gFGKiNNQEI/GpbU9mkO20gNZe4ZF+Tvlaa5CntmBwNuOKhVZwJVQGNnHmAedhO
	 BK7bd3CigJjWNI3jUH8DtBKBKVDQ0MTveJTbuQRKUodESVvtLxyg64JpUWkV+bkcrpQIx
	 v0TvYRG/w+kj2sbfyjt33UbEL7bW4OvB/PrmbrHJX1bZ+OXjqcxD7ID9NkvjrU7VrKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPxDDvJ1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474C1606A68C;
	Mon, 21 Dec 2026 01:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPxDDvJ1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797815615;
	b=Ons/yfhMCSLyVhdYltuh1yXsBsGO8q2Gh8S0wccOLQfzV5VqAgOlPNX1Uk211E4lIF9V
	 iLXEETa+4nvnkVLaMA65jzC8b7GY7bbI0ktiUZjrKfSDDqM7w7Cz5lnSPt1BlC1dNvEML
	 UqUXcnW1Ef0eVSyEuPRZIQOMFcqsw4B0BxBYCOH6ZldT9uTEb+7QuXdKzcL4sfBl4NcpX
	 K+hphH4dcAbNKV1U/oRX+hV9q+geeqYeyi9a73JoWoj33U9arXgCOCjBbniUxvXYlwKTb
	 90ABoVilLERu8lJ1w5WyHIubQEyB3aA1k7bnbNY0z6BnUQSU3Cml5vlvZOjLlGkZzWA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797815615;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=e2sQFT68dTIaXTDt9+zzFpNQHoGmbDZDqklf7q34VHg=;
	b=SjihSGQ6n9/Y8xswJeOVPChx0iPSR4NZDAHvuRU337aGdYl+vD3GSO9BHYtkvdCm8OhK
	 Q2lSeqZIRHvcsxJBOciSR5RF7cDhROvAvi2xWkwBoxgozbqCCx+8Tvln0bzBJQqSBGa6t
	 qTo5G3JgxNp3/HyxJb9g5Xc4iNp96pfhImyBiceYwoHZuGdRqlGRdetfMWSFEQFOhQFTo
	 9bNmdSpC7LPBjh/HDAksOnTK0DuJ/uAjR91sQWrtWqs+R5mSKdGAf8SZL1UJxeX/7rUEU
	 WK0kZzYM2x8ceOkWZUg4pZe+BmwaEtWJu/Uo0B+9zKWcNAP0yJTRjTiBsb4CIHSPUCQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A0B7C1F000DC;
	Mon, 21 Dec 2026 01:13:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797815615;
	bh=e2sQFT68dTIaXTDt9+zzFpNQHoGmbDZDqklf7q34VHg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aPxDDvJ1lPyINOzVrmXs13Tg1a33vxjnlRY1eAUh+SWgVwbVyYTDd/F4oL2a0I54g
	 zpJOc2uGvMq8NYqj0lKC37FiwgNaFYWelLvD+2LZShf/lAMq/IyGC/6JIvC/PZe/M/
	 f0T8hK5Pxe7BsEJ1QFx5BpljKMdgI4RUChFWIglC0Phm9iGqAlqcmiQbnMCwsOI808
	 TGxesiJ+Yd49+ItrGQoN4Nz+lesmTniQ7waiF6fxklxDwHqSJWep6ty8dDlFbzYOuE
	 x4JWhXqqL7fXPtSrVp6qvOH1f4zmaFKIeruvAOTRc/3OSIUQTN4cbPqhm4UjwVI+/v
	 zTD+GmNYtZjVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2D1BB55E8B;
	Mon, 21 Dec 2026 01:13:33 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 10:13:22 +0900
Subject: [PATCH v36 01/16] ALSA: pcm: snapshot software parameters under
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
Message-Id: <20261221-fix-virtio-snd-recovery-final-v36-1-7d78a4654466@gmail.com>
References: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
In-Reply-To: <20261221-fix-virtio-snd-recovery-final-v36-0-7d78a4654466@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
 perex@perex.cz, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, 
 xuanzhuo@linux.alibaba.com, anton.yakovlev@opensynergy.com, 
 linux-doc@vger.kernel.org, linux-sound@vger.kernel.org, 
 virtualization@lists.linux.dev, Joonho Lee <mynameisjune111@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797815610; l=5010;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=kClw12w18fVh/64lffuR/5dz8e0N7Bj07PoZ7ngqwpI=;
 b=DO07/tkR7u0HaZ9V6itwThnwLn8ezhYpgsScp7yc80dcVsnD8dy45WgaVhHeixofYpTp3Q+AJ
 VxiAxx3cczZAaP+PSAGAuk5H0rsWNdAH3bIiXY+V6mZ5c54dAIdV6ys
X-Developer-Key: i=mynameisjune111@gmail.com; a=ed25519;
 pk=wqkZdvfcC8g8fDi6f0Y58LlaXIo+ubf6Y/9Lr9yhshc=
X-Endpoint-Received: by B4 Relay for mynameisjune111@gmail.com/default with
 auth_id=1508
X-Original-From: Joonho Lee <mynameisjune111@gmail.com>
Reply-To: mynameisjune111@gmail.com
Content-Transfer-Encoding: 7bit

From: Joonho Lee <mynameisjune111@gmail.com>

Reading the proc entry can mix fields from two software parameter
updates. Take the snapshot under the stream lock and format it after
unlocking. Mark the threshold stores used by lockless capture policy
readers, including the OSS path.

OpenAI Codex assisted with the implementation and commit message.

Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 sound/core/oss/pcm_oss.c |  2 +-
 sound/core/pcm.c         | 34 +++++++++++++++++++++++++---------
 sound/core/pcm_native.c  |  5 +++--
 3 files changed, 29 insertions(+), 12 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 5588d21d60922db08d8c05310864040893faaa22..b31cac4ec4776083f8c0c0dc2b9fa86b147ddc49 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -3009,7 +3009,7 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	       runtime->oss.mmap_bytes);
 #endif
 	/* In mmap mode we never stop */
-	runtime->stop_threshold = runtime->boundary;
+	WRITE_ONCE(runtime->stop_threshold, runtime->boundary);
 
  unlock:
 	mutex_unlock(&runtime->oss.params_lock);
diff --git a/sound/core/pcm.c b/sound/core/pcm.c
index da285358eb6550b45dc73d17242b59b2b4dc353b..41fc947508c84ba0b729caf94b663c7a46267276 100644
--- a/sound/core/pcm.c
+++ b/sound/core/pcm.c
@@ -407,6 +407,8 @@ static void snd_pcm_substream_proc_sw_params_read(struct snd_info_entry *entry,
 {
 	struct snd_pcm_substream *substream = entry->private_data;
 	struct snd_pcm_runtime *runtime;
+	struct snd_pcm_sw_params params;
+	bool open;
 
 	guard(mutex)(&substream->pcm->open_mutex);
 	runtime = substream->runtime;
@@ -414,18 +416,32 @@ static void snd_pcm_substream_proc_sw_params_read(struct snd_info_entry *entry,
 		snd_iprintf(buffer, "closed\n");
 		return;
 	}
-	if (runtime->state == SNDRV_PCM_STATE_OPEN) {
+	scoped_guard(pcm_stream_lock_irq, substream) {
+		open = runtime->state == SNDRV_PCM_STATE_OPEN;
+		if (!open) {
+			params.tstamp_mode = runtime->tstamp_mode;
+			params.period_step = runtime->period_step;
+			params.avail_min = READ_ONCE(runtime->control->avail_min);
+			params.start_threshold = runtime->start_threshold;
+			params.stop_threshold = runtime->stop_threshold;
+			params.silence_threshold = runtime->silence_threshold;
+			params.silence_size = runtime->silence_size;
+			params.boundary = runtime->boundary;
+		}
+	}
+	if (open) {
 		snd_iprintf(buffer, "no setup\n");
 		return;
 	}
-	snd_iprintf(buffer, "tstamp_mode: %s\n", snd_pcm_tstamp_mode_name(runtime->tstamp_mode));
-	snd_iprintf(buffer, "period_step: %u\n", runtime->period_step);
-	snd_iprintf(buffer, "avail_min: %lu\n", runtime->control->avail_min);
-	snd_iprintf(buffer, "start_threshold: %lu\n", runtime->start_threshold);
-	snd_iprintf(buffer, "stop_threshold: %lu\n", runtime->stop_threshold);
-	snd_iprintf(buffer, "silence_threshold: %lu\n", runtime->silence_threshold);
-	snd_iprintf(buffer, "silence_size: %lu\n", runtime->silence_size);
-	snd_iprintf(buffer, "boundary: %lu\n", runtime->boundary);
+	snd_iprintf(buffer, "tstamp_mode: %s\n", snd_pcm_tstamp_mode_name(params.tstamp_mode));
+	snd_iprintf(buffer, "period_step: %u\n", params.period_step);
+	snd_iprintf(buffer, "avail_min: %lu\n", params.avail_min);
+	snd_iprintf(buffer, "start_threshold: %lu\n", params.start_threshold);
+	snd_iprintf(buffer, "stop_threshold: %lu\n",
+		    params.stop_threshold);
+	snd_iprintf(buffer, "silence_threshold: %lu\n", params.silence_threshold);
+	snd_iprintf(buffer, "silence_size: %lu\n", params.silence_size);
+	snd_iprintf(buffer, "boundary: %lu\n", params.boundary);
 }
 
 static void snd_pcm_substream_proc_status_read(struct snd_info_entry *entry,
diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 4f7af9e2d839e22eeb10699e542aad8099653cde..e84207e7d788da61fb940c5b8ff12b556c2f0273 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -884,7 +884,7 @@ static int snd_pcm_hw_params(struct snd_pcm_substream *substream,
 	runtime->period_step = 1;
 	runtime->control->avail_min = runtime->period_size;
 	runtime->start_threshold = 1;
-	runtime->stop_threshold = runtime->buffer_size;
+	WRITE_ONCE(runtime->stop_threshold, runtime->buffer_size);
 	runtime->silence_threshold = 0;
 	runtime->silence_size = 0;
 	runtime->boundary = runtime->buffer_size;
@@ -1076,7 +1076,8 @@ static int snd_pcm_sw_params(struct snd_pcm_substream *substream,
 		runtime->period_step = params->period_step;
 		runtime->control->avail_min = params->avail_min;
 		runtime->start_threshold = params->start_threshold;
-		runtime->stop_threshold = params->stop_threshold;
+		/* Drivers may sample the stop policy from completion context. */
+		WRITE_ONCE(runtime->stop_threshold, params->stop_threshold);
 		runtime->silence_threshold = params->silence_threshold;
 		runtime->silence_size = params->silence_size;
 		params->boundary = runtime->boundary;

-- 
Git-157)


