Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797082952;
	b=g+8ZRkCqdT9r60TIi6JdF0XGzd+dTZ3MKbonx4/mMRyJsye04eWpjZR9WMDcV0U5G+cT
	 rVlHG1lD+d9zGLA9qcXWVTTZbLJgm+E7HkK0VQCSsGx2WtHR0t7HeAtZrdhLRVb8QBSCD
	 I01AIuXhP4h6ozzUcHfi8dAAuNRjDMcxR8BJciXQzQIA7MoOnpCGBKpf62qP9VL0BuIxR
	 5VFf974P+ytjC1rvcSUq60P49GyrSQDB2I1kRtro0N7+3xFGvRG339qX+qx1cm1uBjF+R
	 oMEz5WCP2am6sDB84zweknYkoIWwIvfUYAfDIoJIfqVPuPvruksnU2BT8zvLoOxfxrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082952;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vkt1IVxyc9DV9eLJ1faJPE+7sp9DY5cSXVtAuCljkdE=;
	b=h/BM8O6e/dFeqx5tSch1x48wcNjNKGXBDneJ4M0UIZy69DkbP3TZU4QG8S46VPAM0erY
	 Xed0KAvYLGj6yzgqyDnCuFpF107nT6ZosB2aTfL0CUx0Z2M6j700DSA7ztyCMtzDzM8Ir
	 vR/Bl4+ibkDg7NzsJ4mu4DTlU74jJuedyc8bIWTr228AAwgUroHdJRb66GmEbHjUqe+LN
	 yn6gZ9Mw3IDephVSVfL/C6nNA0SPZGOLOYBNqoNzMqDe8xz+94W9KKdhECGR2Kr7F/kEi
	 X/698wll1iTv1vimNTawWkKyz+8ff3qRifX2pqOzS/foifH/TUjIgG11Y4qUOtSNnZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtMyhPgk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEA3606A325;
	Sat, 12 Dec 2026 13:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtMyhPgk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797082952;
	b=WUkk/3C80C17u4FoHGSBFbYk+jtQGL13Mdk3d4yAQBZvVLNf1p0I0CQEKRQSiG22X8Hq
	 VqDW5b5xMnZWrM12iQ8oX0uzpnjkAM4jmw18nxYNrgCvLciPOEaXY1YdI97sC5q3RMmqp
	 kkLnHpovME0hBl0S2Tf0kGqt/b18ILQUeprVZ4b95pWZegjwZw+D8l9F3y4dFJd1sLyVb
	 JATo2b1TQfd8YAw7RSwzgz0F7gPpM+uH0BUBXVu3zwJmPLQdaUbQ118/MZPaZXWkAu61h
	 DY/Bgydq6B1zuku/FYDEVO7O/Z1VPLt8GdD9WUlgeMNhug+1StZXo8Sx1WGJTu+JsRw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797082952;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vkt1IVxyc9DV9eLJ1faJPE+7sp9DY5cSXVtAuCljkdE=;
	b=2BWKQqqdJl+tJREuxJVhVSAlYGkbxZm5fmuHbMSFfZEkiv3h+o1wq8n63PdKcohCe7XU
	 GOmpHQaIkktVgsy+CpFQpcacM2hZ2vprbWUn0HLN4yxCQcOIq4RKDf2u0jVixwOEqgP5L
	 gA9Phie1ZthKHve7aF0CSkBN0Vo19HG145+MWDAOrscg8OXdTEofmjx8mcW/oVwgEnLXR
	 xf3IpQDnF3G7/CLZHviDLaryjF/YhHfSL6u+4HVfflGe/02X5fRgcHXApt4Abr7t763tg
	 mNQtxiLZmnPzEX91OOkrRj4dVlGuzy0pojTHwPb0BXwuj0F/pjDAn7JFaWRRv1yacDA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D69251F00936;
	Sat, 12 Dec 2026 13:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082952;
	bh=Vkt1IVxyc9DV9eLJ1faJPE+7sp9DY5cSXVtAuCljkdE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WtMyhPgkacRy6WsA5QPeORm5msjuP1qQPCaCFDIUkST+8RmYHdyhCoJJFiv/h97NZ
	 Kf7+kYKAalyGYg4Nx1CesWIYI1/QZDKDXELjNaPHaN1ixCEgp2D7Lk9uAdZ+5dadXc
	 l00GrWyj+pN5V0RVeKqBqwZJfWwfHatfuPj+0uZevSt0qlKu2T5nGsNWjj6WHc+Tol
	 lhZh2NFgvn+iSyT4iyKd5NDe18nHclWN9i6vxi5IsJmWfkgdBtP1yux5JA4A7LYCdi
	 kPVEZ16OYLrD+DQtA0WUlG72AFO/gN7/pZXg3OuAp9uVn7FCsR79vXihriD8hdvH8D
	 u0JU+M+pB/VFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 683F452EA8;
	Sat, 12 Dec 2026 13:42:31 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 22:42:10 +0900
Subject: [PATCH v35 01/16] ALSA: pcm: mark stop-threshold accesses for
 capture policy sampling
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
Message-Id: <20261212-fix-virtio-snd-recovery-final-v35-1-01f61ec0cdbd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797082948; l=3320;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=ROL0PxjCeVZJvH91pjqVNt0Y7BiRSO7cGeXGvabAiZg=;
 b=RojGlqw7rjzW2XQt3tz6pUH7ATVqgXTk+CUG23GeCm5uUzWRWugZfMHkiloRdirjoViWSqTL+
 VlqlZ08t22nBRi0DiBJnY9R5WTW2Q3Jf/B+cLSJRI/c3SKpx36+etKs
X-Developer-Key: i=mynameisjune111@gmail.com; a=ed25519;
 pk=wqkZdvfcC8g8fDi6f0Y58LlaXIo+ubf6Y/9Lr9yhshc=
X-Endpoint-Received: by B4 Relay for mynameisjune111@gmail.com/default with
 auth_id=1508
X-Original-From: Joonho Lee <mynameisjune111@gmail.com>
Reply-To: mynameisjune111@gmail.com
Content-Transfer-Encoding: 7bit

From: Joonho Lee <mynameisjune111@gmail.com>

The staged virtio-snd capture path needs to sample stop_threshold from
completion context to distinguish free-running capture from bounded
capture. Software parameters can update this field while capture runs.

Mark the runtime stop-threshold assignments with WRITE_ONCE and the proc
sw_params read with READ_ONCE. This pairs the assignments with the driver's
staged-capture policy sampling.

These annotations do not provide a transaction for the entire sw_params
update. The driver serializes its cached policy and accounting with its
own substream lock.

Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 sound/core/oss/pcm_oss.c | 2 +-
 sound/core/pcm.c         | 3 ++-
 sound/core/pcm_native.c  | 5 +++--
 3 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 5588d21d6..b31cac4ec 100644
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
index da285358e..b1722a75d 100644
--- a/sound/core/pcm.c
+++ b/sound/core/pcm.c
@@ -422,7 +422,8 @@ static void snd_pcm_substream_proc_sw_params_read(struct snd_info_entry *entry,
 	snd_iprintf(buffer, "period_step: %u\n", runtime->period_step);
 	snd_iprintf(buffer, "avail_min: %lu\n", runtime->control->avail_min);
 	snd_iprintf(buffer, "start_threshold: %lu\n", runtime->start_threshold);
-	snd_iprintf(buffer, "stop_threshold: %lu\n", runtime->stop_threshold);
+	snd_iprintf(buffer, "stop_threshold: %lu\n",
+		    READ_ONCE(runtime->stop_threshold));
 	snd_iprintf(buffer, "silence_threshold: %lu\n", runtime->silence_threshold);
 	snd_iprintf(buffer, "silence_size: %lu\n", runtime->silence_size);
 	snd_iprintf(buffer, "boundary: %lu\n", runtime->boundary);
diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 4f7af9e2d..e84207e7d 100644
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


