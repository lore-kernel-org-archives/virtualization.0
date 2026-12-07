Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796610877;
	b=ZgPCG7i5H+uenHOmFELAAluREB04eOowpEo3+eiULTp1fOtYimSVzEu00LHOkyyeiT4C
	 x0c82TcOdKlLM02YLN8EK6JSspC319hm6dUop8kuUiwv7rmZNqVYaurwipAGyi58jdb6t
	 IvTECQrSAiF2ZbhIa6D8AXINxr0vHJg8hzVGD0KsfASkgaTEflAjqTNZKjFW+HE8UeUKj
	 l96pQwaCMeZTmNmZ6+EDCvQy+Db/gZLQathg4GfjY8/QDN+RZ+Sq68Ma6r4EndSERQJ1L
	 b8yIhKSNHF1SAiePVbDhv4vGGIbkpVkZafTO8OaN065pUZmwgD6pKhnE3hd0H6BLsfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610877;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=071m/YHi93ldCj5PXfJiV+CzoSeiNGhUUxDou445ep0=;
	b=ARrNsVbHL42KsJu1/fOm2H6greEejr4esm11fbKXREcJDpWLLp6gZhZk6lsFNpA+JuUY
	 5R7NxM+cfbu9seNO4d9/1uzcZjRWBjk1hbyWAUeOdhZPOl0lJdCx/ySNJc2jRjgZIvJgp
	 lxKc+GNPrGaFdb5H0P1AvQmyD2C5+AM2Pd4AnaqtUSrvErfoqSfq7A2xlVI2fntSOZAFS
	 2+K+Ba5Gzqph8IVXk5Fnk6J8hpVl0LW8wg07Exs/itzVPJj2B4LePgUBDAs/GrnRxZJx8
	 sIqso+RpEXaJ+zjOjM4KVGMyFK8NgFDQJa0YSkfaCceyL1/noSD61PS4o6VNJTbskAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5ZUwVyz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD563606A334;
	Mon,  7 Dec 2026 02:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5ZUwVyz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796610877;
	b=gq/MjhYOIGtFa+PxbwNUgyjCSBXqySsegg5WUDbi4ARK2daNibM4lQ6E4CSeE3as8/7b
	 QQaksPg22M4U6jgk0dPoiEZfGysYY2ENY5oLiBiijYpxxaUte06i62li0VnqvueppBhqk
	 0i7R5XVjdLUdHgXeQpBjXkRlfupIwMcdPDzDHZ6zfXqMPb8PFD5/tZsEpv4fJio6Npt3/
	 8jLeNkqPK6Mo038++ErfEnu9xse68wRhuqIB2By6GruZq7iMxr4QOyhZ9tpzWWWnZsoO3
	 FAL4MXAIaQwTaBj5EEVAdO5YQKMVE3sh2KccBV6ET9Cw36ALDbN3bMtbv7TAqbZmwIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796610877;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=071m/YHi93ldCj5PXfJiV+CzoSeiNGhUUxDou445ep0=;
	b=UYbEUscBP6rKnNBozrO1+BZ1J6YYZSYCXlTZRKbVLPk9oCYYXbP8gasSFdEmzkzV9b85
	 lEhFzs6Uj+zLANTzmkClLq1I7ewBYmrHb0ODpSJEfhub8O+ioMNV9+ckYrnPQv1Pl69R3
	 nGH1hNli9S1tSbz40n/BjzhshThe5uwRc4L/t2K8JXiNEue3ARfOsIZc8hvG+mumPZ6My
	 jKQdxzUFrfse7/L7wJyuQcI/hPiIT7CLwZ0KW1sFibNnsm14YOjq0uH59KSJBVO5X42u5
	 OCNXWbNmqanZK5F0WxJC6kaG5yOF6YFrt8HHYrnyscz6Gz55xpfhb2I4LkUQ/zaDynQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D42AB1F0093B;
	Mon,  7 Dec 2026 02:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796610877;
	bh=071m/YHi93ldCj5PXfJiV+CzoSeiNGhUUxDou445ep0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=c5ZUwVyzCb3KzuIxGCjiMttwyxRlJC4Brzfofrgt9WVIF5tKLUbGreC2yyjmWCcY9
	 tweqlC00zmnpUzWSibhbboSt+t1EFpd/PX1Na+XUhTOonDt7j/bqqETg9SqI/mgUZD
	 WglFQAyfHKljVpFykd2NOJPzR8W1JSyo73XU4Oey+DsLXcSljtF3HYgnEk4R6Anp71
	 JbSkVOXP2/0msUnq7JKOErIwdruSDFAIT6s200c6aICsnjwW64eqo9Z2zv+5KdV4Kh
	 Hlr/Pyzv89mprwYbwjLuM4JJNfhfYW8Md9nvLd3moEHI4NCHZyDh6IQn/EsxMK7GHU
	 H6JBTiw61jCQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 60AD850A54;
	Mon,  7 Dec 2026 02:34:36 +0000 (UTC)
From: Joonho Lee via B4 Relay <devnull+mynameisjune111.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 11:34:01 +0900
Subject: [PATCH v34 01/16] ALSA: pcm: mark stop-threshold accesses for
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
Message-Id: <20261207-fix-virtio-snd-recovery-final-v34-1-819b5b30b259@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796610870; l=3321;
 i=mynameisjune111@gmail.com; s=default; h=from:subject:message-id;
 bh=sUdo1jDCw41vprflgQb9njB2bwsAwT/wl4TEqvrz/LU=;
 b=F1bmJJmJ0DJ9GqKSdQwNNSYJhy6t+jshp5Jj7ieTaV9hqcEHfkrVg9fyNLgii70QuxK2EGlGz
 749EU3m3S2WCTGNAmaiSzjx6jtXDuqmuCikFJ9/jStNFbxA5uYQzN16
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
status read with READ_ONCE. This pairs the assignments with the driver's
staged-capture policy sampling.

These annotations do not provide a transaction for the entire sw_params
update. The driver serializes its cached policy and accounting with its
own substream lock.

Assisted-by: LLM
Signed-off-by: Joonho Lee <mynameisjune111@gmail.com>
---
 sound/core/oss/pcm_oss.c | 2 +-
 sound/core/pcm.c         | 3 ++-
 sound/core/pcm_native.c  | 5 +++--
 3 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index fc1f7e1c0a564..24a1b8eac2903 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -2954,7 +2954,7 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	       runtime->oss.mmap_bytes);
 #endif
 	/* In mmap mode we never stop */
-	runtime->stop_threshold = runtime->boundary;
+	WRITE_ONCE(runtime->stop_threshold, runtime->boundary);
 
 	return 0;
 }
diff --git a/sound/core/pcm.c b/sound/core/pcm.c
index da285358eb655..b1722a75dbb97 100644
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
index 011a30a3cec6f..c4d922b636333 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -872,7 +872,7 @@ static int snd_pcm_hw_params(struct snd_pcm_substream *substream,
 	runtime->period_step = 1;
 	runtime->control->avail_min = runtime->period_size;
 	runtime->start_threshold = 1;
-	runtime->stop_threshold = runtime->buffer_size;
+	WRITE_ONCE(runtime->stop_threshold, runtime->buffer_size);
 	runtime->silence_threshold = 0;
 	runtime->silence_size = 0;
 	runtime->boundary = runtime->buffer_size;
@@ -1064,7 +1064,8 @@ static int snd_pcm_sw_params(struct snd_pcm_substream *substream,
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


